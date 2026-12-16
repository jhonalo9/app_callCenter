<?php

namespace App\Controllers\Api;

use App\Controllers\BaseController;
use App\Libraries\AuthContext;
use App\Libraries\CpanelService;
use App\Libraries\WhmService;
use CodeIgniter\HTTP\ResponseInterface;
use Config\Database;

class CpanelController extends BaseController
{
    public function options(): ResponseInterface
    {
        return $this->response->setStatusCode(204);
    }

    public function changeEmailPassword(): ResponseInterface
    {
        $auth = AuthContext::get();
        if ($auth === null || $auth['account_id'] <= 0) {
            return $this->error(401, 'No autenticado.');
        }

        $data        = $this->getInputData();
        $domain      = trim((string) ($data['domain'] ?? ''));
        $email       = strtolower(trim((string) ($data['email'] ?? '')));
        $newPassword = (string) ($data['new_password'] ?? '');

        $domainKey = normalizeAccountDomain($domain);
        if ($domainKey === null) {
            return $this->error(400, 'Debes indicar un dominio válido.');
        }

        if ($email === '' || filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
            return $this->error(400, 'Debes indicar un correo válido.');
        }

        if (strlen($newPassword) < 8) {
            return $this->error(400, 'La nueva contraseña debe tener al menos 8 caracteres.');
        }

        $db = Database::connect('viacomunicativa');

        $site = $db->query(
            'SELECT s.id
             FROM sites s
             INNER JOIN account_sites acs ON acs.site_id = s.id
             WHERE s.domain_key = ? AND acs.account_id = ?
             LIMIT 1',
            [$domainKey, $auth['account_id']]
        )->getRowArray();

        if ($site === null) {
            return $this->error(404, 'Sitio no encontrado para esta cuenta.');
        }

        $connection = $db->query(
            'SELECT cc.id, cc.label, cc.host, cc.port, cc.username, cc.token_encrypted,
                    cc.credential_type, cc.whm_server_id, cc.verify_ssl, cc.snapshot_json
             FROM cpanel_connection_sites ccs
             INNER JOIN cpanel_connections cc ON cc.id = ccs.connection_id
             WHERE ccs.site_id = ? AND cc.account_id = ? AND cc.is_active = 1
             ORDER BY (cc.last_synced_at IS NULL) ASC, cc.last_synced_at DESC, cc.id DESC
             LIMIT 1',
            [(int) $site['id'], $auth['account_id']]
        )->getRowArray();

        if ($connection === null) {
            return $this->error(400, 'No hay una conexión cPanel activa para este sitio.');
        }

        $snapshot = json_decode((string) ($connection['snapshot_json'] ?? ''), true);
        $emails   = is_array($snapshot['emails'] ?? null) ? $snapshot['emails'] : [];
        $allowed  = false;

        foreach ($emails as $item) {
            if (is_array($item) && strtolower(trim((string) ($item['email'] ?? ''))) === $email) {
                $allowed = true;
                break;
            }
        }

        if (! $allowed) {
            return $this->error(400, 'El correo no está asociado a la conexión cPanel de este sitio. Sincroniza primero la conexión.');
        }

        try {
            (new CpanelService())->changeEmailPassword($connection, $email, $newPassword);
        } catch (\Throwable $e) {
            return $this->error(422, 'No se pudo cambiar la contraseña en cPanel: ' . $e->getMessage());
        }

        return $this->response->setJSON([
            'ok'      => true,
            'email'   => $email,
            'message' => 'Contraseña del correo actualizada correctamente.',
        ]);
    }

    public function changeAccountPassword(): ResponseInterface
    {
        $data            = $this->getInputData();
        $domain          = trim((string) ($data['domain'] ?? ''));
        $currentPassword = (string) ($data['current_password'] ?? '');
        $newPassword     = (string) ($data['new_password'] ?? '');

        if (strlen($newPassword) < 8) {
            return $this->error(400, 'La nueva contraseña debe tener al menos 8 caracteres.');
        }

        try {
            $connection = $this->requireWhmConnection($domain, $currentPassword);

            (new WhmService())->changeAccountPasswordForConnection($connection, $newPassword);
        } catch (\Throwable $e) {
            return $this->error(422, $e->getMessage());
        }

        return $this->response->setJSON([
            'ok'      => true,
            'message' => 'Contraseña de la cuenta cPanel actualizada correctamente.',
        ]);
    }

    public function suspendSite(): ResponseInterface
    {
        $data            = $this->getInputData();
        $domain          = trim((string) ($data['domain'] ?? ''));
        $currentPassword = (string) ($data['current_password'] ?? '');

        try {
            $connection = $this->requireWhmConnection($domain, $currentPassword);

            (new WhmService())->suspendForConnection($connection, 'Suspendido por el cliente desde la app');
        } catch (\Throwable $e) {
            return $this->error(422, $e->getMessage());
        }

        return $this->response->setJSON([
            'ok'      => true,
            'message' => 'Hosting suspendido correctamente.',
        ]);
    }

    public function unsuspendSite(): ResponseInterface
    {
        $data            = $this->getInputData();
        $domain          = trim((string) ($data['domain'] ?? ''));
        $currentPassword = (string) ($data['current_password'] ?? '');

        try {
            $connection = $this->requireWhmConnection($domain, $currentPassword);

            (new WhmService())->unsuspendForConnection($connection);
        } catch (\Throwable $e) {
            return $this->error(422, $e->getMessage());
        }

        return $this->response->setJSON([
            'ok'      => true,
            'message' => 'Hosting reactivado correctamente.',
        ]);
    }

    /**
     * @return array<string, mixed>
     */
    private function requireWhmConnection(string $domain, string $currentPassword): array
    {
        $auth = AuthContext::get();
        if ($auth === null || $auth['account_id'] <= 0) {
            throw new \RuntimeException('No autenticado.');
        }

        $db      = Database::connect('viacomunicativa');
        $account = $db->table('accounts')->where('id', $auth['account_id'])->get()->getRowArray();

        if ($account === null || ! (bool) $account['is_active']) {
            throw new \RuntimeException('Cuenta no disponible.');
        }

        if ($currentPassword === '' || ! password_verify($currentPassword, (string) $account['password_hash'])) {
            throw new \RuntimeException('La contraseña de la app no es correcta.');
        }

        $domainKey = normalizeAccountDomain($domain);
        if ($domainKey === null) {
            throw new \RuntimeException('Dominio inválido.');
        }

        $site = $db->query(
            'SELECT s.id
             FROM sites s
             INNER JOIN account_sites acs ON acs.site_id = s.id
             WHERE s.domain_key = ? AND acs.account_id = ?
             LIMIT 1',
            [$domainKey, $auth['account_id']]
        )->getRowArray();

        if ($site === null) {
            throw new \RuntimeException('Sitio no encontrado para esta cuenta.');
        }

        $connection = $db->query(
            'SELECT cc.*
             FROM cpanel_connection_sites ccs
             INNER JOIN cpanel_connections cc ON cc.id = ccs.connection_id
             WHERE ccs.site_id = ? AND cc.account_id = ? AND cc.is_active = 1 AND cc.credential_type = ?
             ORDER BY (cc.last_synced_at IS NULL) ASC, cc.last_synced_at DESC, cc.id DESC
             LIMIT 1',
            [(int) $site['id'], $auth['account_id'], 'whm']
        )->getRowArray();

        if ($connection === null) {
            throw new \RuntimeException('Esta acción solo está disponible para sitios administrados con WHM.');
        }

        return $connection;
    }

    /**
     * @return array<string, mixed>
     */
    private function getInputData(): array
    {
        try {
            $json = $this->request->getJSON(true);
        } catch (\Throwable $e) {
            $json = null;
        }

        if (is_array($json)) {
            return $json;
        }

        $post = $this->request->getPost();

        return is_array($post) ? $post : [];
    }

    private function error(int $status, string $message): ResponseInterface
    {
        return $this->response->setStatusCode($status)->setJSON([
            'ok'      => false,
            'message' => $message,
        ]);
    }
}
