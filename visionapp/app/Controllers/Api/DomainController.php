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
            static fn ($domain) => strtolower(trim((string) $domain)),
            $auth['domain_ids']
        ))));

        if ($domainIds === []) {
            return $this->response->setJSON([
                'ok'      => true,
                'domains' => [],
            ]);
        }

        $soporte = Database::connect('soporte');
        $sistema = Database::connect('sistema');
        $placeholders = implode(',', array_fill(0, count($domainIds), '?'));

        $updateRows = $soporte->query(
            "SELECT id, domain, phone, email, domain_provider, provider, execution_date, expiration_date,
                    notes, category, created_at
             FROM updates
             WHERE category = 'client'
               AND LOWER(TRIM(domain)) IN ({$placeholders})",
            $domainIds
        )->getResultArray();

        $domainRows = $sistema->query(
            "SELECT id, client_name, domain_name, registration_date, expiration_date, auto_renew, status,
                    price, hosting_info, dns_servers, notes, plugins, licenses, maintenance_status,
                    corporate_emails, emails, phone, created_at, updated_at
             FROM domains
             WHERE LOWER(TRIM(domain_name)) IN ({$placeholders})",
            $domainIds
        )->getResultArray();

        $logRows = $soporte->query(
            "SELECT LOWER(TRIM(domain)) AS domain_key, MAX(created_at) AS last_contact
             FROM message_logs
             WHERE channel = 'whatsapp'
               AND LOWER(TRIM(domain)) IN ({$placeholders})
             GROUP BY LOWER(TRIM(domain))",
            $domainIds
        )->getResultArray();

        $monitorRows = $soporte->query(
            "SELECT domain, last_checked_at, last_status, last_http_code, last_error,
                    consecutive_failures, last_notified_status, updated_at
             FROM website_monitoring
             WHERE LOWER(TRIM(domain)) IN ({$placeholders})",
            $domainIds
        )->getResultArray();

        $updatesByDomain = [];
        foreach ($updateRows as $row) {
            $key = strtolower(trim((string) $row['domain']));
            if (! isset($updatesByDomain[$key])) {
                $updatesByDomain[$key] = $row;
            }
        }

        $domainsByDomain = [];
        foreach ($domainRows as $row) {
            $key = strtolower(trim((string) $row['domain_name']));
            if (! isset($domainsByDomain[$key])) {
                $domainsByDomain[$key] = $row;
            }
        }

        $lastContactByDomain = [];
        foreach ($logRows as $row) {
            $lastContactByDomain[strtolower(trim((string) $row['domain_key']))] = $row['last_contact'];
        }

        $monitoringByDomain = [];
        foreach ($monitorRows as $row) {
            $monitoringByDomain[strtolower(trim((string) $row['domain']))] = $row;
        }

        $result = [];

        foreach ($domainIds as $key) {
            $update = $updatesByDomain[$key] ?? null;
            $domain = $domainsByDomain[$key] ?? null;

            if ($update === null && $domain === null) {
                continue;
            }

            $status      = $domain['status'] ?? null;
            $online      = $status === 'activo';
            $expiration  = ! empty($update['expiration_date'])
                ? $update['expiration_date']
                : ($domain['expiration_date'] ?? null);

            $services = [
                [
                    'name'   => 'Dominio',
                    'detail' => $domain['domain_name'] ?? $update['domain'] ?? $key,
                    'active' => $online,
                ],
            ];

            $hostingDetail = trim((string) ($domain['hosting_info'] ?? ''));
            if ($hostingDetail === '' && ! empty($update['provider'])) {
                $hostingDetail = trim((string) $update['provider']);
            }
            if ($hostingDetail !== '') {
                $services[] = [
                    'name'   => 'Hosting',
                    'detail' => $hostingDetail,
                    'active' => true,
                ];
            }

            if (! empty($domain['plugins'])) {
                $services[] = [
                    'name'   => 'Plugins',
                    'detail' => trim((string) $domain['plugins']),
                    'active' => true,
                ];
            }

            if (! empty($domain['corporate_emails'])) {
                $services[] = [
                    'name'   => 'Correo corporativo',
                    'detail' => trim((string) $domain['corporate_emails']),
                    'active' => true,
                ];
            }

            $monitoring = $monitoringByDomain[$key] ?? null;

            $result[] = [
                'domain'             => $domain['domain_name'] ?? $update['domain'] ?? $key,
                'client_name'        => trim((string) ($domain['client_name'] ?? '')) !== ''
                    ? $domain['client_name']
                    : ($update['domain'] ?? $key),
                'status'             => $status,
                'online'             => $online,
                'registration_date'  => $domain['registration_date'] ?? null,
                'expiration_date'    => $expiration,
                'auto_renew'         => isset($domain['auto_renew']) ? (bool) $domain['auto_renew'] : null,
                'price'              => $domain['price'] ?? null,
                'maintenance_status' => $domain['maintenance_status'] ?? null,
                'provider'           => $update['provider'] ?? null,
                'registrar'          => $update['domain_provider'] ?? null,
                'hosting_info'       => $domain['hosting_info'] ?? null,
                'dns_servers'        => $domain['dns_servers'] ?? null,
                'plugins'            => $domain['plugins'] ?? null,
                'licenses'           => $domain['licenses'] ?? null,
                'corporate_emails'   => $domain['corporate_emails'] ?? null,
                'emails'             => $domain['emails'] ?? null,
                'phone'              => $domain['phone'] ?? $update['phone'] ?? null,
                'update_phone'       => $update['phone'] ?? null,
                'email'              => $update['email'] ?? null,
                'domain_notes'       => $domain['notes'] ?? null,
                'update_notes'       => $update['notes'] ?? null,
                'execution_date'     => $update['execution_date'] ?? null,
                'last_contact'       => $lastContactByDomain[$key] ?? null,
                'created_at'         => $domain['created_at'] ?? null,
                'updated_at'         => $domain['updated_at'] ?? null,
                'monitoring'         => $monitoring === null ? null : [
                    'last_checked_at'      => $monitoring['last_checked_at'] ?? null,
                    'status'               => $monitoring['last_status'] ?? null,
                    'http_code'            => $monitoring['last_http_code'] ?? null,
                    'error'                => $monitoring['last_error'] ?? null,
                    'consecutive_failures' => $monitoring['consecutive_failures'] ?? null,
                    'last_notified_status' => $monitoring['last_notified_status'] ?? null,
                    'updated_at'           => $monitoring['updated_at'] ?? null,
                ],
                'services'           => $services,
            ];
        }

        return $this->response->setJSON([
            'ok'      => true,
            'domains' => $result,
        ]);
    }

    private function error(int $status, string $message): ResponseInterface
    {
        return $this->response->setStatusCode($status)->setJSON([
            'ok'      => false,
            'message' => $message,
        ]);
    }
}
