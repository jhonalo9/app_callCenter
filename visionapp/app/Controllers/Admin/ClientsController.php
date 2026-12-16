<?php

namespace App\Controllers\Admin;

use App\Libraries\AccountService;
use App\Libraries\CpanelService;
use App\Libraries\WhmService;
use CodeIgniter\HTTP\RedirectResponse;
use Config\Database;

class ClientsController extends BaseAdminController
{
    public function create(): string|RedirectResponse
    {
        $db      = Database::connect('viacomunicativa');
        $servers = $db->table('whm_servers')
            ->select('id, label, host, port, username, verify_ssl, is_active')
            ->where('is_active', 1)
            ->orderBy('id')
            ->get()
            ->getResultArray();

        $error  = null;
        $values = [
            'client_name'     => '',
            'domain'          => '',
            'email'           => '',
            'phone'           => '',
            'expiration_date' => '',
            'provision_whm'   => $servers !== [] ? 1 : 0,
            'whm_server_id'   => $servers !== [] ? (int) $servers[0]['id'] : 0,
            'cpanel_username' => '',
            'cpanel_plan'     => '',
        ];

        if ($this->request->getMethod() === 'POST') {
            $values = $this->formValues();

            try {
                $result = $this->provision($values, $servers);

                return $this->render('admin/clients/created', $result, 'Cliente creado');
            } catch (\Throwable $e) {
                $error = $e->getMessage();
            }
        }

        return $this->render('admin/clients/create', [
            'values'  => $values,
            'servers' => $servers,
            'error'   => $error,
        ], 'Nuevo cliente');
    }

    /**
     * @param array<string, mixed> $values
     * @param list<array<string, mixed>> $servers
     *
     * @return array<string, mixed>
     */
    private function provision(array $values, array $servers): array
    {
        $db = Database::connect('viacomunicativa');

        $clientName = trim((string) $values['client_name']);
        $domain     = trim((string) $values['domain']);
        $domainKey  = normalizeAccountDomain($domain);
        $email      = trim((string) $values['email']);
        $phone      = trim((string) $values['phone']);
        $expiration = trim((string) $values['expiration_date']);
        $provision  = (bool) $values['provision_whm'];
        $serverId   = (int) $values['whm_server_id'];
        $cpanelUser = strtolower(trim((string) $values['cpanel_username']));
        $cpanelPlan = trim((string) $values['cpanel_plan']);
        $cpanelPass = (string) ($values['cpanel_password'] ?? '');
        $extraIds   = $this->parseIdentifiers((string) ($values['extra_identifiers'] ?? ''));

        if ($clientName === '') {
            throw new \RuntimeException('Debes indicar el nombre del cliente.');
        }
        if ($domain === '' || $domainKey === null) {
            throw new \RuntimeException('Debes indicar un dominio válido.');
        }
        if ($email !== '' && filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
            throw new \RuntimeException('El correo del cliente no es válido.');
        }
        if ($expiration !== '' && ! preg_match('/^\d{4}-\d{2}-\d{2}$/', $expiration)) {
            throw new \RuntimeException('La fecha de vencimiento debe tener formato YYYY-MM-DD.');
        }

        if ($db->table('sites')->where('domain_key', $domainKey)->countAllResults() > 0) {
            throw new \RuntimeException('Ya existe un sitio registrado con el dominio ' . $domainKey . '.');
        }

        $server = null;
        if ($provision) {
            foreach ($servers as $item) {
                if ((int) $item['id'] === $serverId) {
                    $server = $item;
                    break;
                }
            }
            if ($server === null) {
                throw new \RuntimeException('Selecciona un servidor WHM activo.');
            }

            if ($cpanelUser === '') {
                $base = preg_replace('/[^a-z0-9]/', '', strtolower(explode('.', $domainKey)[0])) ?? '';
                if ($base === '' || ! ctype_alpha($base[0])) {
                    $base = 'cl' . $base;
                }
                $cpanelUser = substr($base, 0, 16);
            }

            if (! preg_match('/^[a-z][a-z0-9]{0,15}$/', $cpanelUser)) {
                throw new \RuntimeException('El usuario cPanel debe iniciar con letra y tener máximo 16 caracteres alfanuméricos.');
            }

            if ($cpanelPass === '') {
                $cpanelPass = generateTemporaryPassword(12);
            } elseif (strlen($cpanelPass) < 8) {
                throw new \RuntimeException('La contraseña de cPanel debe tener al menos 8 caracteres.');
            }
        }

        $identifiers = array_values(array_filter(array_unique(array_merge(
            [$domain],
            $email !== '' ? [$email] : [],
            $phone !== '' ? [$phone] : [],
            $extraIds
        ))));

        if ($identifiers === []) {
            throw new \RuntimeException('Debes agregar al menos un identificador de acceso.');
        }

        $now             = date('Y-m-d H:i:s');
        $siteId          = 0;
        $accountId       = 0;
        $connectionId    = 0;
        $whmCreated      = false;
        $appPassword     = '';
        $syncStatus      = 'none';
        $syncError       = null;

        try {
            $db->table('sites')->insert([
                'domain_key'         => $domainKey,
                'domain_name'        => $domain,
                'client_name'        => $clientName,
                'status'             => 'activo',
                'online'             => 1,
                'expiration_date'    => $expiration !== '' ? $expiration : null,
                'contact_email'      => $email !== '' ? $email : null,
                'phone'              => $phone !== '' ? $phone : null,
                'hosting_info'       => $provision ? (string) $server['label'] : null,
                'provider'           => $provision ? 'WHM' : null,
                'maintenance_status' => 'activo',
                'created_at'         => $now,
                'updated_at'         => $now,
            ]);
            $siteId = (int) $db->insertID();

            $db->table('site_services')->insert([
                'site_id'    => $siteId,
                'name'       => 'Dominio',
                'detail'     => $domain,
                'active'     => 1,
                'sort_order' => 1,
                'created_at' => $now,
                'updated_at' => $now,
            ]);

            if ($provision) {
                $db->table('site_services')->insert([
                    'site_id'    => $siteId,
                    'name'       => 'Hosting',
                    'detail'     => (string) $server['label'],
                    'active'     => 1,
                    'sort_order' => 2,
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            }

            $accountService = new AccountService();
            $accountResult  = $accountService->createAccount($clientName, $identifiers, [$siteId]);
            $accountId      = $accountResult['id'];
            $appPassword    = $accountResult['password'];

            if ($provision) {
                $params = [
                    'username'     => $cpanelUser,
                    'domain'       => $domainKey,
                    'password'     => $cpanelPass,
                    'contactemail' => $email !== '' ? $email : 'soporte@viacomunicativa.com',
                ];
                if ($cpanelPlan !== '') {
                    $params['plan'] = $cpanelPlan;
                }

                (new WhmService())->createAccount($server, $params);
                $whmCreated = true;

                $db->table('cpanel_connections')->insert([
                    'account_id'       => $accountId,
                    'label'            => 'WHM · ' . $cpanelUser,
                    'host'             => (string) $server['host'],
                    'port'             => (int) $server['port'],
                    'username'         => $cpanelUser,
                    'token_encrypted'  => null,
                    'credential_type'  => 'whm',
                    'whm_server_id'    => (int) $server['id'],
                    'verify_ssl'       => (int) $server['verify_ssl'],
                    'is_active'        => 1,
                    'last_status'      => 'ok',
                    'created_at'       => $now,
                    'updated_at'       => $now,
                ]);
                $connectionId = (int) $db->insertID();

                $db->table('cpanel_connection_sites')->insert([
                    'connection_id' => $connectionId,
                    'site_id'       => $siteId,
                    'created_at'    => $now,
                ]);

                $connection = $db->table('cpanel_connections')->where('id', $connectionId)->get()->getRowArray();
                try {
                    $snapshot = (new CpanelService())->syncConnection($connection);
                    $hasData  = ($snapshot['domains'] ?? []) !== [] || ($snapshot['emails'] ?? []) !== [];
                    $errors   = $snapshot['errors'] ?? [];
                    $status   = $errors === [] ? 'ok' : ($hasData ? 'partial' : 'error');
                    $errorMsg = $errors === [] ? null : mb_substr(implode(' | ', $errors), 0, 500);

                    $db->table('cpanel_connections')->where('id', $connectionId)->update([
                        'last_status'     => $status,
                        'last_error'      => $errorMsg,
                        'last_checked_at' => date('Y-m-d H:i:s'),
                        'last_synced_at'  => date('Y-m-d H:i:s'),
                        'snapshot_json'   => json_encode($snapshot, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
                        'updated_at'      => date('Y-m-d H:i:s'),
                    ]);
                    $syncStatus = $status;
                    $syncError  = $errorMsg;
                } catch (\Throwable $e) {
                    $syncStatus = 'error';
                    $syncError  = $e->getMessage();
                    $db->table('cpanel_connections')->where('id', $connectionId)->update([
                        'last_status' => 'error',
                        'last_error'  => mb_substr($e->getMessage(), 0, 500),
                        'updated_at'  => date('Y-m-d H:i:s'),
                    ]);
                }
            }
        } catch (\Throwable $e) {
            if ($accountId > 0) {
                $db->table('accounts')->where('id', $accountId)->delete();
            }
            if ($connectionId > 0) {
                $db->table('cpanel_connections')->where('id', $connectionId)->delete();
            }
            if ($siteId > 0) {
                $db->table('site_services')->where('site_id', $siteId)->delete();
                $db->table('sites')->where('id', $siteId)->delete();
            }

            $message = $e->getMessage();
            if ($whmCreated) {
                $message .= ' La cuenta cPanel ' . $cpanelUser . ' ya fue creada en WHM; revísala manualmente.';
            }

            throw new \RuntimeException($message);
        }

        $whatsappText = implode("\n", [
            'Hola ' . $clientName . ', te compartimos la app de ViaComunicativa.',
            'Instala el APK y accede con:',
            'Usuario: ' . implode(' o ', $identifiers),
            'Contraseña temporal: ' . $appPassword,
            'Al ingresar, cambia tu contraseña.',
        ]);

        return [
            'siteId'          => $siteId,
            'accountId'       => $accountId,
            'connectionId'    => $connectionId,
            'clientName'      => $clientName,
            'domain'          => $domain,
            'identifiers'     => $identifiers,
            'appPassword'     => $appPassword,
            'provision'       => $provision ? 1 : 0,
            'server'          => $server,
            'cpanelUser'      => $provision ? $cpanelUser : '',
            'cpanelPassword'  => $provision ? $cpanelPass : '',
            'syncStatus'      => $syncStatus,
            'syncError'       => $syncError,
            'whatsappText'    => $whatsappText,
        ];
    }

    /**
     * @return array<string, mixed>
     */
    private function formValues(): array
    {
        return [
            'client_name'       => trim((string) $this->request->getPost('client_name')),
            'domain'            => trim((string) $this->request->getPost('domain')),
            'email'             => trim((string) $this->request->getPost('email')),
            'phone'             => trim((string) $this->request->getPost('phone')),
            'expiration_date'   => trim((string) $this->request->getPost('expiration_date')),
            'provision_whm'     => $this->request->getPost('provision_whm') !== null ? 1 : 0,
            'whm_server_id'     => (int) ($this->request->getPost('whm_server_id') ?? 0),
            'cpanel_username'   => trim((string) $this->request->getPost('cpanel_username')),
            'cpanel_plan'       => trim((string) $this->request->getPost('cpanel_plan')),
            'cpanel_password'   => (string) ($this->request->getPost('cpanel_password') ?? ''),
            'extra_identifiers' => (string) ($this->request->getPost('extra_identifiers') ?? ''),
        ];
    }

    /**
     * @return list<string>
     */
    private function parseIdentifiers(string $raw): array
    {
        $lines = preg_split('/\r\n|\r|\n|\s*,\s*/', $raw) ?: [];

        return array_values(array_filter(array_map('trim', $lines), static fn (string $line): bool => $line !== ''));
    }
}
