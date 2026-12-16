<?php

namespace App\Controllers\Api;

use App\Controllers\BaseController;
use App\Libraries\AuthContext;
use CodeIgniter\HTTP\ResponseInterface;
use Config\Database;

class DomainController extends BaseController
{
    public function index(): ResponseInterface
    {
        $auth = AuthContext::get();

        if ($auth === null) {
            return $this->error(401, 'No autenticado.');
        }

        $domainIds = array_values(array_unique(array_filter(array_map(
            fn ($domain) => $this->normalizeDomainKey((string) $domain),
            $auth['domain_ids']
        ))));

        if ($domainIds === []) {
            return $this->response->setJSON([
                'ok'      => true,
                'domains' => [],
            ]);
        }

        $db = Database::connect('viacomunicativa');
        $placeholders = implode(',', array_fill(0, count($domainIds), '?'));

        $siteRows = $db->query(
            "SELECT id, domain_key, domain_name, client_name, status, online,
                    registration_date, expiration_date, auto_renew, price,
                    maintenance_status, hosting_info, provider, registrar,
                    dns_servers, plugins, licenses, corporate_emails, emails,
                    phone, update_phone, contact_email, domain_notes, update_notes,
                    execution_date, last_contact_at, created_at, updated_at
             FROM sites
             WHERE domain_key IN ({$placeholders})
             ORDER BY id",
            $domainIds
        )->getResultArray();

        $siteIds = array_values(array_map('intval', array_column($siteRows, 'id')));
        $servicesBySite = [];
        $monitoringBySite = [];
        $cpanelBySite = [];
        $accountId = (int) ($auth['account_id'] ?? 0);

        if ($siteIds !== []) {
            $sitePlaceholders = implode(',', array_fill(0, count($siteIds), '?'));

            $serviceRows = $db->query(
                "SELECT site_id, name, detail, active
                 FROM site_services
                 WHERE site_id IN ({$sitePlaceholders})
                 ORDER BY site_id, sort_order, id",
                $siteIds
            )->getResultArray();

            foreach ($serviceRows as $row) {
                $siteId = (int) $row['site_id'];
                $servicesBySite[$siteId][] = [
                    'name'   => (string) ($row['name'] ?? ''),
                    'detail' => (string) ($row['detail'] ?? ''),
                    'active' => (bool) ($row['active'] ?? true),
                ];
            }

            $monitorRows = $db->query(
                "SELECT site_id, status, last_checked_at, http_code, error,
                        consecutive_failures, last_notified_status, updated_at
                 FROM site_monitoring
                 WHERE site_id IN ({$sitePlaceholders})",
                $siteIds
            )->getResultArray();

            foreach ($monitorRows as $row) {
                $monitoringBySite[(int) $row['site_id']] = $row;
            }

            if ($accountId > 0) {
                $cpanelRows = $db->query(
                    "SELECT ccs.site_id, cc.id, cc.label, cc.host, cc.port, cc.username,
                            cc.credential_type, cc.last_status, cc.last_error, cc.last_checked_at, cc.last_synced_at,
                            cc.snapshot_json
                     FROM cpanel_connection_sites ccs
                     INNER JOIN cpanel_connections cc ON cc.id = ccs.connection_id
                     WHERE ccs.site_id IN ({$sitePlaceholders})
                       AND cc.account_id = ?
                       AND cc.is_active = 1
                     ORDER BY (cc.last_synced_at IS NULL) ASC, cc.last_synced_at DESC, cc.id DESC",
                    array_merge($siteIds, [$accountId])
                )->getResultArray();

                foreach ($cpanelRows as $row) {
                    $siteId = (int) $row['site_id'];
                    if (isset($cpanelBySite[$siteId])) {
                        continue;
                    }

                    $snapshot = json_decode((string) ($row['snapshot_json'] ?? ''), true);
                    if (! is_array($snapshot)) {
                        $snapshot = [];
                    }

                    $cpanelBySite[$siteId] = [
                        'connection_id'   => (int) $row['id'],
                        'label'           => (string) ($row['label'] ?? ''),
                        'host'            => (string) ($row['host'] ?? ''),
                        'port'            => (int) ($row['port'] ?? 2083),
                        'username'         => (string) ($row['username'] ?? ''),
                        'credential_type'  => (string) ($row['credential_type'] ?? 'cpanel_token'),
                        'status'          => $row['last_status'] ?? null,
                        'error'           => $row['last_error'] ?? null,
                        'last_checked_at' => $row['last_checked_at'] ?? null,
                        'last_synced_at'  => $row['last_synced_at'] ?? null,
                        'primary_domain'  => $snapshot['primary_domain'] ?? null,
                        'domains'         => is_array($snapshot['domains'] ?? null) ? $snapshot['domains'] : [],
                        'emails'          => is_array($snapshot['emails'] ?? null) ? $snapshot['emails'] : [],
                        'ssl'             => is_array($snapshot['ssl'] ?? null) ? $snapshot['ssl'] : [],
                        'quota'           => is_array($snapshot['quota'] ?? null) ? $snapshot['quota'] : null,
                        'sync_errors'     => is_array($snapshot['errors'] ?? null) ? $snapshot['errors'] : [],
                    ];
                }
            }
        }

        $sitesByKey = [];
        foreach ($siteRows as $row) {
            $key = $this->normalizeDomainKey((string) ($row['domain_key'] ?? $row['domain_name'] ?? ''));
            if ($key !== null && $key !== '') {
                $sitesByKey[$key] = $row;
            }
        }

        $result = [];

        foreach ($domainIds as $key) {
            $site = $sitesByKey[$key] ?? null;
            if ($site === null) {
                continue;
            }

            $siteId      = (int) $site['id'];
            $online      = (bool) $site['online'];
            $clientName  = trim((string) ($site['client_name'] ?? ''));
            $services    = $servicesBySite[$siteId] ?? [];
            $monitoring  = $monitoringBySite[$siteId] ?? null;

            if ($services === []) {
                $services[] = [
                    'name'   => 'Dominio',
                    'detail' => (string) ($site['domain_name'] ?? $key),
                    'active' => $online,
                ];
            }

            $result[] = [
                'domain'             => $site['domain_name'] ?? $key,
                'client_name'        => $clientName !== '' ? $clientName : ($site['domain_name'] ?? $key),
                'status'             => $site['status'] ?? null,
                'online'             => $online,
                'registration_date'  => $site['registration_date'] ?? null,
                'expiration_date'    => $site['expiration_date'] ?? null,
                'auto_renew'         => $site['auto_renew'] === null ? null : (bool) $site['auto_renew'],
                'price'              => $site['price'] ?? null,
                'maintenance_status' => $site['maintenance_status'] ?? null,
                'provider'           => $site['provider'] ?? null,
                'registrar'          => $site['registrar'] ?? null,
                'hosting_info'       => $site['hosting_info'] ?? null,
                'dns_servers'        => $site['dns_servers'] ?? null,
                'plugins'            => $site['plugins'] ?? null,
                'licenses'           => $site['licenses'] ?? null,
                'corporate_emails'   => $site['corporate_emails'] ?? null,
                'emails'             => $site['emails'] ?? null,
                'phone'              => $site['phone'] ?? $site['update_phone'] ?? null,
                'update_phone'       => $site['update_phone'] ?? null,
                'email'              => $site['contact_email'] ?? null,
                'domain_notes'       => $site['domain_notes'] ?? null,
                'update_notes'       => $site['update_notes'] ?? null,
                'execution_date'     => $site['execution_date'] ?? null,
                'last_contact'       => $site['last_contact_at'] ?? null,
                'created_at'         => $site['created_at'] ?? null,
                'updated_at'         => $site['updated_at'] ?? null,
                'monitoring'         => $monitoring === null ? null : [
                    'last_checked_at'      => $monitoring['last_checked_at'] ?? null,
                    'status'               => $monitoring['status'] ?? null,
                    'http_code'            => $monitoring['http_code'] ?? null,
                    'error'                => $monitoring['error'] ?? null,
                    'consecutive_failures' => $monitoring['consecutive_failures'] ?? null,
                    'last_notified_status' => $monitoring['last_notified_status'] ?? null,
                    'updated_at'           => $monitoring['updated_at'] ?? null,
                ],
                'services'           => $services,
                'cpanel'             => $cpanelBySite[$siteId] ?? null,
            ];
        }

        return $this->response->setJSON([
            'ok'      => true,
            'domains' => $result,
        ]);
    }

    private function normalizeDomainKey(string $raw): ?string
    {
        $value = strtolower(trim($raw));
        if ($value === '' || str_contains($value, '@')) {
            return null;
        }

        $value = preg_replace('#^https?://#', '', $value) ?? $value;
        $value = explode('/', $value)[0];
        $value = rtrim($value, '.');

        if (str_starts_with($value, 'www.')) {
            $value = substr($value, 4);
        }

        return $value;
    }

    private function error(int $status, string $message): ResponseInterface
    {
        return $this->response->setStatusCode($status)->setJSON([
            'ok'      => false,
            'message' => $message,
        ]);
    }
}
