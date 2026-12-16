<?php

namespace App\Controllers\Admin;

use App\Libraries\WhmService;
use CodeIgniter\Exceptions\PageNotFoundException;
use CodeIgniter\HTTP\RedirectResponse;
use Config\Database;

class WhmController extends BaseAdminController
{
    public function index(): string
    {
        $servers = Database::connect('viacomunicativa')->table('whm_servers')
            ->orderBy('id', 'DESC')
            ->get()
            ->getResultArray();

        foreach ($servers as &$server) {
            unset($server['token_encrypted']);
        }
        unset($server);

        return $this->render('admin/whm/index', [
            'servers' => $servers,
        ], 'Servidores WHM');
    }

    public function create(): string|RedirectResponse
    {
        $error  = null;
        $values = $this->defaultValues();

        if ($this->request->getMethod() === 'POST') {
            $values = $this->formValues();
            $token  = trim((string) $this->request->getPost('token'));
            $error  = $this->validateValues($values, $token, true);

            if ($error === null) {
                try {
                    $now = date('Y-m-d H:i:s');
                    Database::connect('viacomunicativa')->table('whm_servers')->insert([
                        'label'           => $values['label'],
                        'host'            => $values['host'],
                        'port'            => $values['port'],
                        'username'        => $values['username'],
                        'token_encrypted' => (new WhmService())->encryptToken($token),
                        'verify_ssl'      => $values['verify_ssl'],
                        'is_active'       => $values['is_active'],
                        'created_at'      => $now,
                        'updated_at'      => $now,
                    ]);
                    session()->setFlashdata('success', 'Servidor WHM creado. Puedes probar la conexión.');

                    return redirect()->to('/admin/whm');
                } catch (\Throwable $e) {
                    $error = $e->getMessage();
                }
            }
        }

        return $this->render('admin/whm/form', [
            'mode'   => 'create',
            'server' => null,
            'values' => $values,
            'error'  => $error,
        ], 'Nuevo servidor WHM');
    }

    public function edit(int $id): string|RedirectResponse
    {
        $server = $this->findServer($id);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $error  = null;
        $values = [
            'label'      => (string) $server['label'],
            'host'       => (string) $server['host'],
            'port'       => (int) $server['port'],
            'username'   => (string) $server['username'],
            'verify_ssl' => (int) $server['verify_ssl'],
            'is_active'  => (int) $server['is_active'],
        ];

        if ($this->request->getMethod() === 'POST') {
            $values = $this->formValues();
            $token  = trim((string) $this->request->getPost('token'));
            $error  = $this->validateValues($values, $token, false);

            if ($error === null) {
                try {
                    $update = [
                        'label'      => $values['label'],
                        'host'       => $values['host'],
                        'port'       => $values['port'],
                        'username'   => $values['username'],
                        'verify_ssl' => $values['verify_ssl'],
                        'is_active'  => $values['is_active'],
                        'updated_at' => date('Y-m-d H:i:s'),
                    ];
                    if ($token !== '') {
                        $update['token_encrypted'] = (new WhmService())->encryptToken($token);
                    }

                    Database::connect('viacomunicativa')->table('whm_servers')->where('id', $id)->update($update);
                    session()->setFlashdata('success', 'Servidor WHM actualizado.');

                    return redirect()->to('/admin/whm');
                } catch (\Throwable $e) {
                    $error = $e->getMessage();
                }
            }
        }

        return $this->render('admin/whm/form', [
            'mode'   => 'edit',
            'server' => $server,
            'values' => $values,
            'error'  => $error,
        ], 'Editar servidor WHM');
    }

    public function test(int $id): RedirectResponse
    {
        $server = $this->findServer($id);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $db  = Database::connect('viacomunicativa');
        $now = date('Y-m-d H:i:s');

        try {
            (new WhmService())->testConnection($server);
            $db->table('whm_servers')->where('id', $id)->update([
                'last_status'     => 'ok',
                'last_error'      => null,
                'last_checked_at' => $now,
                'updated_at'      => $now,
            ]);
            session()->setFlashdata('success', 'Conexión WHM verificada correctamente.');
        } catch (\Throwable $e) {
            $message = mb_substr($e->getMessage(), 0, 500);
            $db->table('whm_servers')->where('id', $id)->update([
                'last_status'     => 'error',
                'last_error'      => $message,
                'last_checked_at' => $now,
                'updated_at'      => $now,
            ]);
            session()->setFlashdata('error', 'No se pudo conectar con WHM: ' . $message);
        }

        return redirect()->to('/admin/whm');
    }

    public function delete(int $id): RedirectResponse
    {
        $server = $this->findServer($id);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        Database::connect('viacomunicativa')->table('whm_servers')->where('id', $id)->delete();
        session()->setFlashdata('success', 'Servidor WHM eliminado.');

        return redirect()->to('/admin/whm');
    }

    public function accounts(int $id): string
    {
        $server = $this->findServer($id);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $db     = Database::connect('viacomunicativa');
        $error  = null;
        $accounts = [];

        try {
            $service  = new WhmService();
            $accounts = $service->listAccounts($server);
        } catch (\Throwable $e) {
            $error = $e->getMessage();
        }

        $connections = $db->table('cpanel_connections')
            ->where('whm_server_id', $id)
            ->where('credential_type', 'whm')
            ->get()
            ->getResultArray();

        $connectionsByUser = [];
        $connectionIds     = [];
        foreach ($connections as $conn) {
            $connectionsByUser[(string) $conn['username']] = $conn;
            $connectionIds[] = (int) $conn['id'];
        }

        $sitesByConnection = [];
        if ($connectionIds !== []) {
            $placeholders = implode(',', array_fill(0, count($connectionIds), '?'));
            $links = $db->query(
                "SELECT ccs.connection_id, s.id AS site_id, s.domain_name
                 FROM cpanel_connection_sites ccs
                 INNER JOIN sites s ON s.id = ccs.site_id
                 WHERE ccs.connection_id IN ({$placeholders})",
                $connectionIds
            )->getResultArray();

            foreach ($links as $link) {
                $sitesByConnection[(int) $link['connection_id']][] = $link;
            }
        }

        $rows = [];
        foreach ($accounts as $account) {
            $domainKey = normalizeAccountDomain((string) ($account['domain'] ?? ''));
            $site = null;
            if ($domainKey !== null) {
                $site = $db->table('sites')
                    ->select('id, domain_name, client_name')
                    ->where('domain_key', $domainKey)
                    ->get()
                    ->getRowArray();
            }

            $appAccount = null;
            if ($site !== null) {
                $appAccount = $db->query(
                    'SELECT a.id, a.display_name, a.is_active
                     FROM account_sites acs
                     INNER JOIN accounts a ON a.id = acs.account_id
                     WHERE acs.site_id = ?
                     ORDER BY a.id
                     LIMIT 1',
                    [(int) $site['id']]
                )->getRowArray();
            }

            $connection = $connectionsByUser[(string) $account['user']] ?? null;

            $rows[] = $account + [
                'site'         => $site,
                'app_account'  => $appAccount,
                'connection'   => $connection,
                'linked_sites' => $connection ? ($sitesByConnection[(int) $connection['id']] ?? []) : [],
            ];
        }

        return $this->render('admin/whm/accounts', [
            'server'       => $server,
            'accounts'     => $rows,
            'error'        => $error,
            'createdPass'  => session()->getFlashdata('created_password'),
        ], 'Cuentas WHM · ' . $server['label']);
    }

    public function linkAccount(int $serverId, string $username): RedirectResponse
    {
        $server = $this->findServer($serverId);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        try {
            $service  = new WhmService();
            $accounts = $service->listAccounts($server);
            $account  = null;
            foreach ($accounts as $item) {
                if ((string) $item['user'] === $username) {
                    $account = $item;
                    break;
                }
            }

            if ($account === null) {
                throw new \RuntimeException('La cuenta no aparece en WHM.');
            }

            $db        = Database::connect('viacomunicativa');
            $domainKey = normalizeAccountDomain((string) ($account['domain'] ?? ''));
            $site      = null;
            if ($domainKey !== null) {
                $site = $db->table('sites')->where('domain_key', $domainKey)->get()->getRowArray();
            }

            if ($site === null) {
                throw new \RuntimeException('No existe un sitio en la app con el dominio ' . $account['domain'] . '.');
            }

            $appAccount = $db->query(
                'SELECT a.id FROM account_sites acs INNER JOIN accounts a ON a.id = acs.account_id WHERE acs.site_id = ? ORDER BY a.id LIMIT 1',
                [(int) $site['id']]
            )->getRowArray();

            if ($appAccount === null) {
                throw new \RuntimeException('El sitio existe, pero aún no tiene una cuenta de app asignada. Créala primero.');
            }

            $now        = date('Y-m-d H:i:s');
            $connection = $db->table('cpanel_connections')
                ->where('whm_server_id', $serverId)
                ->where('credential_type', 'whm')
                ->where('username', $username)
                ->get()
                ->getRowArray();

            if ($connection === null) {
                $db->table('cpanel_connections')->insert([
                    'account_id'       => (int) $appAccount['id'],
                    'label'            => 'WHM · ' . $username,
                    'host'             => (string) $server['host'],
                    'port'             => (int) $server['port'],
                    'username'         => $username,
                    'token_encrypted'  => null,
                    'credential_type'  => 'whm',
                    'whm_server_id'    => $serverId,
                    'verify_ssl'       => (int) $server['verify_ssl'],
                    'is_active'        => 1,
                    'created_at'       => $now,
                    'updated_at'       => $now,
                ]);
                $connectionId = (int) $db->insertID();
            } else {
                $connectionId = (int) $connection['id'];
                $db->table('cpanel_connections')->where('id', $connectionId)->update([
                    'account_id' => (int) $appAccount['id'],
                    'is_active'  => 1,
                    'updated_at' => $now,
                ]);
            }

            $exists = $db->table('cpanel_connection_sites')
                ->where('connection_id', $connectionId)
                ->where('site_id', (int) $site['id'])
                ->get()
                ->getRowArray();

            if ($exists === null) {
                $db->table('cpanel_connection_sites')->insert([
                    'connection_id' => $connectionId,
                    'site_id'       => (int) $site['id'],
                    'created_at'    => $now,
                ]);
            }

            session()->setFlashdata(
                'success',
                'Cuenta WHM vinculada. Ahora puedes probar y sincronizar desde la cuenta del cliente.'
            );
        } catch (\Throwable $e) {
            session()->setFlashdata('error', 'No se pudo vincular la cuenta: ' . $e->getMessage());
        }

        return redirect()->to('/admin/whm/' . $serverId . '/accounts');
    }

    public function autoLink(int $serverId): RedirectResponse
    {
        $server = $this->findServer($serverId);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        try {
            $service  = new WhmService();
            $accounts = $service->listAccounts($server);
            $db       = Database::connect('viacomunicativa');
            $now      = date('Y-m-d H:i:s');

            $linked          = 0;
            $withoutSite     = 0;
            $withoutAccount  = 0;

            foreach ($accounts as $account) {
                $username = (string) $account['user'];
                $domainKey = normalizeAccountDomain((string) ($account['domain'] ?? ''));
                if ($domainKey === null) {
                    continue;
                }

                $site = $db->table('sites')->where('domain_key', $domainKey)->get()->getRowArray();
                if ($site === null) {
                    $withoutSite++;
                    continue;
                }

                $appAccount = $db->query(
                    'SELECT a.id FROM account_sites acs INNER JOIN accounts a ON a.id = acs.account_id WHERE acs.site_id = ? ORDER BY a.id LIMIT 1',
                    [(int) $site['id']]
                )->getRowArray();
                if ($appAccount === null) {
                    $withoutAccount++;
                    continue;
                }

                $connection = $db->table('cpanel_connections')
                    ->where('whm_server_id', $serverId)
                    ->where('credential_type', 'whm')
                    ->where('username', $username)
                    ->get()
                    ->getRowArray();

                if ($connection === null) {
                    $db->table('cpanel_connections')->insert([
                        'account_id'      => (int) $appAccount['id'],
                        'label'           => 'WHM · ' . $username,
                        'host'            => (string) $server['host'],
                        'port'            => (int) $server['port'],
                        'username'        => $username,
                        'token_encrypted' => null,
                        'credential_type' => 'whm',
                        'whm_server_id'   => $serverId,
                        'verify_ssl'      => (int) $server['verify_ssl'],
                        'is_active'       => 1,
                        'created_at'      => $now,
                        'updated_at'      => $now,
                    ]);
                    $connectionId = (int) $db->insertID();
                } else {
                    $connectionId = (int) $connection['id'];
                    $db->table('cpanel_connections')->where('id', $connectionId)->update([
                        'account_id' => (int) $appAccount['id'],
                        'is_active'  => 1,
                        'updated_at' => $now,
                    ]);
                }

                $exists = $db->table('cpanel_connection_sites')
                    ->where('connection_id', $connectionId)
                    ->where('site_id', (int) $site['id'])
                    ->get()
                    ->getRowArray();

                if ($exists === null) {
                    $db->table('cpanel_connection_sites')->insert([
                        'connection_id' => $connectionId,
                        'site_id'       => (int) $site['id'],
                        'created_at'    => $now,
                    ]);
                }

                $linked++;
            }

            session()->setFlashdata(
                'success',
                "Vínculo automático terminado: {$linked} cuenta(s) vinculadas, {$withoutSite} sin sitio en la app, {$withoutAccount} sitios sin cuenta de app."
            );
        } catch (\Throwable $e) {
            session()->setFlashdata('error', 'No se pudo auto-vincular: ' . $e->getMessage());
        }

        return redirect()->to('/admin/whm/' . $serverId . '/accounts');
    }

    public function suspend(int $serverId, string $username): RedirectResponse
    {
        $server = $this->findServer($serverId);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        try {
            (new WhmService())->suspendAccount($server, $username);
            session()->setFlashdata('success', "Cuenta {$username} suspendida en WHM.");
        } catch (\Throwable $e) {
            session()->setFlashdata('error', 'No se pudo suspender: ' . $e->getMessage());
        }

        return redirect()->to('/admin/whm/' . $serverId . '/accounts');
    }

    public function unsuspend(int $serverId, string $username): RedirectResponse
    {
        $server = $this->findServer($serverId);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        try {
            (new WhmService())->unsuspendAccount($server, $username);
            session()->setFlashdata('success', "Cuenta {$username} reactivada en WHM.");
        } catch (\Throwable $e) {
            session()->setFlashdata('error', 'No se pudo reactivar: ' . $e->getMessage());
        }

        return redirect()->to('/admin/whm/' . $serverId . '/accounts');
    }

    public function changePassword(int $serverId, string $username): RedirectResponse
    {
        $server = $this->findServer($serverId);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $password = (string) ($this->request->getPost('password') ?? '');
        if (strlen($password) < 8) {
            session()->setFlashdata('error', 'La nueva contraseña debe tener al menos 8 caracteres.');

            return redirect()->to('/admin/whm/' . $serverId . '/accounts');
        }

        try {
            (new WhmService())->changeAccountPassword($server, $username, $password);
            session()->setFlashdata('success', "Contraseña de {$username} actualizada en WHM.");
        } catch (\Throwable $e) {
            session()->setFlashdata('error', 'No se pudo cambiar la contraseña: ' . $e->getMessage());
        }

        return redirect()->to('/admin/whm/' . $serverId . '/accounts');
    }

    public function createAccount(int $serverId): RedirectResponse
    {
        $server = $this->findServer($serverId);
        if ($server === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $domain = trim((string) $this->request->getPost('domain'));
        $user   = strtolower(trim((string) $this->request->getPost('username')));
        $plan   = trim((string) $this->request->getPost('plan'));
        $email  = trim((string) $this->request->getPost('contactemail'));
        $password = (string) $this->request->getPost('password');

        if ($domain === '' || $user === '') {
            session()->setFlashdata('error', 'Debes indicar dominio y usuario para crear la cuenta.');

            return redirect()->to('/admin/whm/' . $serverId . '/accounts');
        }

        if (! preg_match('/^[a-z][a-z0-9]{0,15}$/', $user)) {
            session()->setFlashdata('error', 'El usuario cPanel debe iniciar con letra y tener máximo 16 caracteres alfanuméricos.');

            return redirect()->to('/admin/whm/' . $serverId . '/accounts');
        }

        $generated = false;
        if ($password === '') {
            $password  = generateTemporaryPassword(12);
            $generated = true;
        } elseif (strlen($password) < 8) {
            session()->setFlashdata('error', 'La contraseña debe tener al menos 8 caracteres.');

            return redirect()->to('/admin/whm/' . $serverId . '/accounts');
        }

        $params = [
            'username'     => $user,
            'domain'       => $domain,
            'password'     => $password,
            'contactemail' => $email,
        ];
        if ($plan !== '') {
            $params['plan'] = $plan;
        }

        try {
            (new WhmService())->createAccount($server, $params);
            session()->setFlashdata('success', "Cuenta cPanel {$user} creada en WHM.");
            if ($generated) {
                session()->setFlashdata('created_password', $password);
            }
        } catch (\Throwable $e) {
            session()->setFlashdata('error', 'No se pudo crear la cuenta cPanel: ' . $e->getMessage());
        }

        return redirect()->to('/admin/whm/' . $serverId . '/accounts');
    }

    /**
     * @return array<string, mixed>|null
     */
    private function findServer(int $id): ?array
    {
        $row = Database::connect('viacomunicativa')->table('whm_servers')
            ->where('id', $id)
            ->get()
            ->getRowArray();

        return $row === null ? null : $row;
    }

    /**
     * @return array<string, mixed>
     */
    private function defaultValues(): array
    {
        return [
            'label'      => 'Servidor WHM principal',
            'host'       => '',
            'port'       => 2087,
            'username'   => 'root',
            'verify_ssl' => 1,
            'is_active'  => 1,
        ];
    }

    /**
     * @return array<string, mixed>
     */
    private function formValues(): array
    {
        $host = trim((string) $this->request->getPost('host'));
        $host = preg_replace('#^https?://#i', '', $host) ?? $host;
        $host = rtrim(explode('/', $host)[0], '/');

        $port = (int) $this->request->getPost('port');
        if ($port <= 0) {
            $port = 2087;
        }

        $username = trim((string) $this->request->getPost('username'));
        if ($username === '') {
            $username = 'root';
        }

        return [
            'label'      => trim((string) $this->request->getPost('label')),
            'host'       => $host,
            'port'       => $port,
            'username'   => $username,
            'verify_ssl' => $this->request->getPost('verify_ssl') !== null ? 1 : 0,
            'is_active'  => $this->request->getPost('is_active') !== null ? 1 : 0,
        ];
    }

    /**
     * @param array<string, mixed> $values
     */
    private function validateValues(array $values, string $token, bool $tokenRequired): ?string
    {
        if (trim((string) $values['label']) === '') {
            return 'Debes indicar un nombre para el servidor WHM.';
        }
        if (trim((string) $values['host']) === '') {
            return 'Debes indicar el host de WHM.';
        }
        if ((int) $values['port'] < 1 || (int) $values['port'] > 65535) {
            return 'El puerto de WHM no es válido.';
        }
        if (trim((string) $values['username']) === '') {
            return 'Debes indicar el usuario de WHM.';
        }
        if ($tokenRequired && $token === '') {
            return 'Debes indicar el API Token de WHM.';
        }

        return null;
    }
}
