<?php

namespace App\Controllers\Admin;

use App\Libraries\AccountService;
use CodeIgniter\Exceptions\PageNotFoundException;
use Config\Database;

class AccountsController extends BaseAdminController
{
    public function index(): string
    {
        $db      = Database::connect('viacomunicativa');
        $service = new AccountService();
        $q       = trim((string) ($this->request->getGet('q') ?? ''));

        $accounts = $db->table('accounts')
            ->select('id, display_name, is_active, must_change_password, last_login_at, created_at')
            ->orderBy('id', 'DESC')
            ->get()
            ->getResultArray();

        $identifiersByAccount = [];
        $identifierRows       = $db->table('account_identifiers')
            ->select('account_id, type, value, normalized_value, is_primary')
            ->orderBy('is_primary', 'DESC')
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();

        foreach ($identifierRows as $row) {
            $identifiersByAccount[(int) $row['account_id']][] = $row;
        }

        $sitesByAccount = [];
        $siteRows       = $db->query(
            'SELECT acs.account_id, s.id AS site_id, s.domain_name
             FROM account_sites acs
             INNER JOIN sites s ON s.id = acs.site_id
             ORDER BY s.domain_key'
        )->getResultArray();

        foreach ($siteRows as $row) {
            $sitesByAccount[(int) $row['account_id']][] = $row;
        }

        if ($q !== '') {
            $needle = mb_strtolower($q);
            $accounts = array_values(array_filter($accounts, static function (array $account) use ($needle, $identifiersByAccount, $sitesByAccount): bool {
                $id = (int) $account['id'];

                if (str_contains(mb_strtolower((string) $account['display_name']), $needle)) {
                    return true;
                }

                foreach ($identifiersByAccount[$id] ?? [] as $identifier) {
                    if (
                        str_contains(mb_strtolower((string) $identifier['value']), $needle)
                        || str_contains(mb_strtolower((string) $identifier['normalized_value']), $needle)
                    ) {
                        return true;
                    }
                }

                foreach ($sitesByAccount[$id] ?? [] as $site) {
                    if (str_contains(mb_strtolower((string) $site['domain_name']), $needle)) {
                        return true;
                    }
                }

                return false;
            }));
        }

        return $this->render('admin/accounts/index', [
            'accounts'             => $accounts,
            'identifiersByAccount' => $identifiersByAccount,
            'sitesByAccount'       => $sitesByAccount,
            'q'                    => $q,
        ], 'Cuentas');
    }

    public function create(): string|\CodeIgniter\HTTP\RedirectResponse
    {
        $service    = new AccountService();
        $sites      = $this->sitesForForm();
        $error      = null;
        $displayName = '';
        $identifiers = [];
        $siteIds     = [];

        if ($this->request->getMethod() === 'POST') {
            $displayName = trim((string) $this->request->getPost('display_name'));
            $identifiers = $this->parseIdentifiersFromPost();
            $siteIds     = array_map('intval', (array) ($this->request->getPost('site_ids') ?? []));

            if ($displayName === '') {
                $error = 'Debes indicar un nombre para la cuenta.';
            } elseif ($identifiers === []) {
                $error = 'Debes agregar al menos un correo, dominio o teléfono.';
            } else {
                try {
                    $result = $service->createAccount($displayName, $identifiers, $siteIds);
                    session()->setFlashdata('temp_password', $result['password']);
                    session()->setFlashdata('success', 'Cuenta creada correctamente. Envía la contraseña temporal al cliente.');

                    return redirect()->to('/admin/accounts/' . $result['id'] . '/edit');
                } catch (\Throwable $e) {
                    $error = $e->getMessage();
                }
            }
        } else {
            $siteId = (int) ($this->request->getGet('site_id') ?? 0);

            if ($siteId > 0) {
                $site = Database::connect('viacomunicativa')->table('sites')
                    ->select('id, domain_name, client_name')
                    ->where('id', $siteId)
                    ->get()
                    ->getRowArray();

                if ($site !== null) {
                    $displayName = trim((string) ($site['client_name'] ?? '')) !== ''
                        ? (string) $site['client_name']
                        : (string) $site['domain_name'];
                    $identifiers = $service->identifiersForSite($siteId);
                    $siteIds     = [$siteId];
                }
            }
        }

        return $this->render('admin/accounts/form', [
            'mode'        => 'create',
            'account'     => null,
            'accountId'   => null,
            'displayName' => $displayName,
            'identifiers' => $identifiers,
            'siteIds'     => $siteIds,
            'isActive'    => true,
            'sites'       => $sites,
            'error'       => $error,
            'success'        => null,
            'tempPass'       => null,
            'whatsappText'   => null,
            'whatsappPhones' => [],
        ], 'Crear cuenta');
    }

    public function edit(int $id): string|\CodeIgniter\HTTP\RedirectResponse
    {
        $service = new AccountService();
        $account = $service->findById($id);

        if ($account === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $db     = Database::connect('viacomunicativa');
        $sites  = $this->sitesForForm();
        $error  = null;
        $success = session()->getFlashdata('success');
        $tempPass = session()->getFlashdata('temp_password');

        if ($this->request->getMethod() === 'POST') {
            $displayName = trim((string) $this->request->getPost('display_name'));
            $isActive    = $this->request->getPost('is_active') !== null ? 1 : 0;
            $identifiers = $this->parseIdentifiersFromPost();
            $siteIds     = array_map('intval', (array) ($this->request->getPost('site_ids') ?? []));

            if ($displayName === '') {
                $error = 'Debes indicar un nombre para la cuenta.';
            } elseif ($identifiers === []) {
                $error = 'Debes agregar al menos un correo, dominio o teléfono.';
            } else {
                $db->transBegin();

                try {
                    $service->updateAccount($id, [
                        'display_name' => $displayName,
                        'is_active'    => $isActive,
                        'updated_at'   => date('Y-m-d H:i:s'),
                    ]);
                    $service->syncIdentifiers($id, $identifiers);
                    $service->syncSites($id, $siteIds);

                    if ($db->transStatus() === false) {
                        throw new \RuntimeException('No se pudo actualizar la cuenta.');
                    }

                    $db->transCommit();
                    session()->setFlashdata('success', 'Cuenta actualizada correctamente.');

                    return redirect()->to('/admin/accounts/' . $id . '/edit');
                } catch (\Throwable $e) {
                    $db->transRollback();
                    $error = $e->getMessage();
                    $account['display_name'] = $displayName;
                    $account['is_active']    = $isActive;
                }
            }
        } else {
            $displayName = (string) $account['display_name'];
            $isActive    = (bool) $account['is_active'];
            $identifiers = $service->identifierValues($id);
            $siteIds     = $service->getSiteIds($id);
        }

        $whatsappText   = null;
        $whatsappPhones = [];
        if ($tempPass !== null && $tempPass !== '') {
            $whatsappText = buildAccountAccessMessage((string) ($account['display_name'] ?? ''), $identifiers, (string) $tempPass);

            $siteIdLookup = array_map('intval', $siteIds);
            $phoneSources = $identifiers;
            foreach ($sites as $site) {
                if (! in_array((int) $site['id'], $siteIdLookup, true)) {
                    continue;
                }
                $phoneSources[] = $site['phone'] ?? null;
                $phoneSources[] = $site['update_phone'] ?? null;
                $phoneSources[] = $site['last_whatsapp_recipient'] ?? null;
            }
            $whatsappPhones = whatsappPhoneOptions($phoneSources);
        }

        return $this->render('admin/accounts/form', [
            'mode'              => 'edit',
            'account'           => $account,
            'accountId'         => $id,
            'displayName'       => $displayName,
            'identifiers'       => $identifiers,
            'siteIds'           => $siteIds,
            'isActive'          => $isActive,
            'sites'             => $sites,
            'error'             => $error,
            'success'           => $success,
            'tempPass'          => $tempPass,
            'whatsappText'      => $whatsappText,
            'whatsappPhones'    => $whatsappPhones,
            'cpanelConnections' => $this->cpanelConnectionsForAccount($id),
        ], 'Editar cuenta');
    }

    public function delete(int $id): \CodeIgniter\HTTP\RedirectResponse
    {
        $service = new AccountService();
        $account = $service->findById($id);

        if ($account === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $db = Database::connect('viacomunicativa');
        $db->table('accounts')->where('id', $id)->delete();

        session()->setFlashdata(
            'success',
            'Cuenta eliminada correctamente. Sus sitios no fueron eliminados; la cuenta cPanel/WHM en el servidor tampoco fue eliminada.'
        );

        return redirect()->to('/admin/accounts');
    }

    public function resetPassword(int $id): \CodeIgniter\HTTP\RedirectResponse
    {
        $service = new AccountService();
        $account = $service->findById($id);

        if ($account === null) {
            throw PageNotFoundException::forPageNotFound();
        }

        $password = $service->resetPassword($id);
        session()->setFlashdata('temp_password', $password);
        session()->setFlashdata('success', 'Contraseña temporal regenerada.');

        return redirect()->to('/admin/accounts/' . $id . '/edit');
    }

    /**
     * @return list<array<string, mixed>>
     */
    private function cpanelConnectionsForAccount(int $accountId): array
    {
        $db   = Database::connect('viacomunicativa');
        $rows = $db->table('cpanel_connections')
            ->where('account_id', $accountId)
            ->orderBy('id', 'DESC')
            ->get()
            ->getResultArray();

        if ($rows === []) {
            return [];
        }

        $ids = array_map(static fn (array $row): int => (int) $row['id'], $rows);
        $placeholders = implode(',', array_fill(0, count($ids), '?'));
        $links = $db->query(
            "SELECT ccs.connection_id, s.domain_name
             FROM cpanel_connection_sites ccs
             INNER JOIN sites s ON s.id = ccs.site_id
             WHERE ccs.connection_id IN ({$placeholders})
             ORDER BY s.domain_key",
            $ids
        )->getResultArray();

        $sitesByConnection = [];
        foreach ($links as $link) {
            $sitesByConnection[(int) $link['connection_id']][] = (string) $link['domain_name'];
        }

        foreach ($rows as &$row) {
            unset($row['token_encrypted']);
            $row['sites'] = $sitesByConnection[(int) $row['id']] ?? [];
        }
        unset($row);

        return $rows;
    }

    /**
     * @return list<string>
     */
    private function parseIdentifiersFromPost(): array
    {
        $raw = (string) ($this->request->getPost('identifiers') ?? '');
        $lines = preg_split('/\r\n|\r|\n/', $raw) ?: [];

        return array_values(array_filter(array_map('trim', $lines), static fn (string $line): bool => $line !== ''));
    }

    /**
     * @return list<array<string, mixed>>
     */
    private function sitesForForm(): array
    {
        return Database::connect('viacomunicativa')->table('sites')
            ->select('id, domain_name, client_name, phone, update_phone, last_whatsapp_recipient, contact_email')
            ->orderBy('domain_key', 'ASC')
            ->get()
            ->getResultArray();
    }
}
