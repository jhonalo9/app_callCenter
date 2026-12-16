<?php

namespace App\Controllers\Admin;

use App\Libraries\AccountService;
use App\Libraries\CpanelService;
use CodeIgniter\Exceptions\PageNotFoundException;
use CodeIgniter\HTTP\RedirectResponse;
use Config\Database;

class CpanelController extends BaseAdminController
{
    public function create(int $accountId): string|RedirectResponse
    {
        $account = (new AccountService())->findById($accountId);
        if ($account === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $sites  = $this->accountSites($accountId);
        $error  = null;
        $values = [
            'label'      => (string) $account['display_name'],
            'host'       => '',
            'port'       => 2083,
            'username'   => '',
            'verify_ssl' => 1,
            'is_active'  => 1,
        ];
        $siteIds = [];

        if ($this->request->getMethod() === 'POST') {
            $values = $this->formValues();
            $token  = trim((string) $this->request->getPost('token'));
            $siteIds = array_map('intval', (array) ($this->request->getPost('site_ids') ?? []));

            $error = $this->validateValues($values, $token, true);

            if ($error === null) {
                try {
                    $service = new CpanelService();
                    $db      = Database::connect('viacomunicativa');
                    $now     = date('Y-m-d H:i:s');

                    $db->table('cpanel_connections')->insert([
                        'account_id'      => $accountId,
                        'label'           => $values['label'],
                        'host'            => $values['host'],
                        'port'            => $values['port'],
                        'username'        => $values['username'],
                        'token_encrypted' => $service->encryptToken($token),
                        'verify_ssl'      => $values['verify_ssl'],
                        'is_active'       => $values['is_active'],
                        'created_at'      => $now,
                        'updated_at'      => $now,
                    ]);

                    $connectionId = (int) $db->insertID();
                    $this->syncConnectionSites($connectionId, $accountId, $siteIds);

                    session()->setFlashdata('success', 'Conexión cPanel creada. Puedes probarla y sincronizarla.');

                    return redirect()->to('/admin/accounts/' . $accountId . '/edit');
                } catch (\Throwable $e) {
                    $error = $e->getMessage();
                }
            }
        } else {
            $siteIds = array_column($sites, 'id');
        }

        return $this->render('admin/cpanel/form', [
            'mode'       => 'create',
            'account'    => $account,
            'accountId'  => $accountId,
            'connection' => null,
            'values'     => $values,
            'sites'      => $sites,
            'siteIds'    => $siteIds,
            'error'      => $error,
        ], 'Nueva conexión cPanel');
    }

    public function edit(int $connectionId): string|RedirectResponse
    {
        $connection = $this->findConnection($connectionId);
        if ($connection === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $accountId = (int) $connection['account_id'];
        $account   = (new AccountService())->findById($accountId);
        if ($account === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $sites  = $this->accountSites($accountId);
        $error  = null;
        $values = [
            'label'      => (string) $connection['label'],
            'host'       => (string) $connection['host'],
            'port'       => (int) $connection['port'],
            'username'   => (string) $connection['username'],
            'verify_ssl' => (int) $connection['verify_ssl'],
            'is_active'  => (int) $connection['is_active'],
        ];
        $siteIds = $this->connectionSiteIds($connectionId);

        if ($this->request->getMethod() === 'POST') {
            $values  = $this->formValues();
            $token   = trim((string) $this->request->getPost('token'));
            $siteIds = array_map('intval', (array) ($this->request->getPost('site_ids') ?? []));
            $error   = $this->validateValues($values, $token, false);

            if ($error === null) {
                try {
                    $db  = Database::connect('viacomunicativa');
                    $now = date('Y-m-d H:i:s');
                    $update = [
                        'label'      => $values['label'],
                        'host'       => $values['host'],
                        'port'       => $values['port'],
                        'username'   => $values['username'],
                        'verify_ssl' => $values['verify_ssl'],
                        'is_active'  => $values['is_active'],
                        'updated_at' => $now,
                    ];

                    if ($token !== '') {
                        $update['token_encrypted'] = (new CpanelService())->encryptToken($token);
                    }

                    $db->table('cpanel_connections')->where('id', $connectionId)->update($update);
                    $this->syncConnectionSites($connectionId, $accountId, $siteIds);

                    session()->setFlashdata('success', 'Conexión cPanel actualizada.');

                    return redirect()->to('/admin/accounts/' . $accountId . '/edit');
                } catch (\Throwable $e) {
                    $error = $e->getMessage();
                }
            }
        }

        return $this->render('admin/cpanel/form', [
            'mode'       => 'edit',
            'account'    => $account,
            'accountId'  => $accountId,
            'connection' => $connection,
            'values'     => $values,
            'sites'      => $sites,
            'siteIds'    => $siteIds,
            'error'      => $error,
        ], 'Editar conexión cPanel');
    }

    public function test(int $connectionId): RedirectResponse
    {
        $connection = $this->findConnection($connectionId);
        if ($connection === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $accountId = (int) $connection['account_id'];
        $db        = Database::connect('viacomunicativa');
        $now       = date('Y-m-d H:i:s');

        try {
            (new CpanelService())->testConnection($connection);
            $db->table('cpanel_connections')->where('id', $connectionId)->update([
                'last_status'     => 'ok',
                'last_error'      => null,
                'last_checked_at' => $now,
                'updated_at'      => $now,
            ]);
            session()->setFlashdata('success', 'Conexión cPanel verificada correctamente.');
        } catch (\Throwable $e) {
            $message = mb_substr($e->getMessage(), 0, 500);
            $db->table('cpanel_connections')->where('id', $connectionId)->update([
                'last_status'     => 'error',
                'last_error'      => $message,
                'last_checked_at' => $now,
                'updated_at'      => $now,
            ]);
            session()->setFlashdata('error', 'No se pudo conectar con cPanel: ' . $message);
        }

        return redirect()->to('/admin/accounts/' . $accountId . '/edit');
    }

    public function sync(int $connectionId): RedirectResponse
    {
        $connection = $this->findConnection($connectionId);
        if ($connection === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $accountId = (int) $connection['account_id'];
        $db        = Database::connect('viacomunicativa');
        $now       = date('Y-m-d H:i:s');

        try {
            $snapshot = (new CpanelService())->syncConnection($connection);
            $hasData = ($snapshot['domains'] ?? []) !== []
                || ($snapshot['emails'] ?? []) !== []
                || ($snapshot['ssl'] ?? []) !== []
                || ($snapshot['quota'] ?? null) !== null;
            $errors = $snapshot['errors'] ?? [];
            $status = $errors === [] ? 'ok' : ($hasData ? 'partial' : 'error');
            $error  = $errors === [] ? null : mb_substr(implode(' | ', $errors), 0, 500);

            $db->table('cpanel_connections')->where('id', $connectionId)->update([
                'last_status'     => $status,
                'last_error'      => $error,
                'last_checked_at' => $now,
                'last_synced_at'  => $now,
                'snapshot_json'   => json_encode($snapshot, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
                'updated_at'      => $now,
            ]);

            if ($status === 'error') {
                session()->setFlashdata('error', 'No se pudo sincronizar cPanel: ' . (string) $error);
            } elseif ($status === 'partial') {
                session()->setFlashdata('success', 'Sincronización parcial: algunos módulos de cPanel no respondieron.');
            } else {
                session()->setFlashdata('success', 'Datos de cPanel sincronizados correctamente.');
            }
        } catch (\Throwable $e) {
            $message = mb_substr($e->getMessage(), 0, 500);
            $db->table('cpanel_connections')->where('id', $connectionId)->update([
                'last_status'     => 'error',
                'last_error'      => $message,
                'last_checked_at' => $now,
                'updated_at'      => $now,
            ]);
            session()->setFlashdata('error', 'No se pudo sincronizar cPanel: ' . $message);
        }

        return redirect()->to('/admin/accounts/' . $accountId . '/edit');
    }

    public function delete(int $connectionId): RedirectResponse
    {
        $connection = $this->findConnection($connectionId);
        if ($connection === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $accountId = (int) $connection['account_id'];
        Database::connect('viacomunicativa')->table('cpanel_connections')->where('id', $connectionId)->delete();
        session()->setFlashdata('success', 'Conexión cPanel eliminada.');

        return redirect()->to('/admin/accounts/' . $accountId . '/edit');
    }

    /**
     * @return array<string, mixed>
     */
    private function formValues(): array
    {
        $label = trim((string) $this->request->getPost('label'));
        $host  = trim((string) $this->request->getPost('host'));
        $host  = preg_replace('#^https?://#i', '', $host) ?? $host;
        $host  = rtrim(explode('/', $host)[0], '/');

        $port = (int) $this->request->getPost('port');
        if ($port <= 0) {
            $port = 2083;
        }

        return [
            'label'      => $label,
            'host'       => $host,
            'port'       => $port,
            'username'   => trim((string) $this->request->getPost('username')),
            'verify_ssl' => $this->request->getPost('verify_ssl') !== null ? 1 : 0,
            'is_active'  => $this->request->getPost('is_active') !== null ? 1 : 0,
        ];
    }

    /**
     * @param array<string, mixed> $values
     */
    private function validateValues(array $values, string $token, bool $tokenRequired): ?string
    {
        if (trim((string) $values['host']) === '') {
            return 'Debes indicar el host de cPanel.';
        }
        if ((int) $values['port'] < 1 || (int) $values['port'] > 65535) {
            return 'El puerto de cPanel no es válido.';
        }
        if (trim((string) $values['username']) === '') {
            return 'Debes indicar el usuario de cPanel.';
        }
        if ($tokenRequired && $token === '') {
            return 'Debes indicar el API Token de cPanel.';
        }
        if (trim((string) $values['label']) === '') {
            return 'Debes indicar un nombre para la conexión.';
        }

        return null;
    }

    /**
     * @return array<string, mixed>|null
     */
    private function findConnection(int $id): ?array
    {
        $row = Database::connect('viacomunicativa')->table('cpanel_connections')
            ->where('id', $id)
            ->get()
            ->getRowArray();

        return $row === null ? null : $row;
    }

    /**
     * @return list<array<string, mixed>>
     */
    private function accountSites(int $accountId): array
    {
        return Database::connect('viacomunicativa')->query(
            'SELECT s.id, s.domain_name, s.client_name
             FROM account_sites acs
             INNER JOIN sites s ON s.id = acs.site_id
             WHERE acs.account_id = ?
             ORDER BY s.domain_key',
            [$accountId]
        )->getResultArray();
    }

    /**
     * @return list<int>
     */
    private function connectionSiteIds(int $connectionId): array
    {
        $rows = Database::connect('viacomunicativa')->table('cpanel_connection_sites')
            ->select('site_id')
            ->where('connection_id', $connectionId)
            ->get()
            ->getResultArray();

        return array_values(array_map(static fn (array $row): int => (int) $row['site_id'], $rows));
    }

    /**
     * @param list<int> $siteIds
     */
    private function syncConnectionSites(int $connectionId, int $accountId, array $siteIds): void
    {
        $allowed = array_map(static fn (array $row): int => (int) $row['id'], $this->accountSites($accountId));
        $valid   = array_values(array_intersect(array_unique(array_map('intval', $siteIds)), $allowed));

        $db = Database::connect('viacomunicativa');
        $db->table('cpanel_connection_sites')->where('connection_id', $connectionId)->delete();

        foreach ($valid as $siteId) {
            $db->table('cpanel_connection_sites')->insert([
                'connection_id' => $connectionId,
                'site_id'       => $siteId,
                'created_at'    => date('Y-m-d H:i:s'),
            ]);
        }
    }
}
