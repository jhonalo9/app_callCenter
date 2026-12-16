<?php

namespace App\Libraries;

class CpanelService
{
    public function encryptToken(string $token): string
    {
        return base64_encode((string) service('encrypter')->encrypt($token));
    }

    public function decryptToken(string $encrypted): string
    {
        $raw = base64_decode($encrypted, true);
        if ($raw === false) {
            throw new \RuntimeException('Token de cPanel almacenado con formato inválido.');
        }

        $token = service('encrypter')->decrypt($raw);
        if (! is_string($token) || $token === '') {
            throw new \RuntimeException('No se pudo descifrar el token de cPanel.');
        }

        return $token;
    }

    /**
     * @param array<string, mixed> $connection
     *
     * @return array<string, mixed>
     */
    public function testConnection(array $connection): array
    {
        if (($connection['credential_type'] ?? 'cpanel_token') === 'whm') {
            return (new WhmService())->testConnectionForConnection($connection);
        }

        return $this->callCpanel($connection, 'DomainInfo', 'domains_data');
    }

    /**
     * @param array<string, mixed> $connection
     */
    public function changeEmailPassword(array $connection, string $email, string $newPassword): void
    {
        if (($connection['credential_type'] ?? 'cpanel_token') === 'whm') {
            (new WhmService())->changeEmailPasswordForConnection($connection, $email, $newPassword);

            return;
        }

        $this->callCpanel(
            $connection,
            'Email',
            'passwd_pop',
            [
                'email'    => $email,
                'password' => $newPassword,
            ],
            'POST'
        );
    }

    /**
     * @param array<string, mixed> $connection
     * @param array<string, mixed> $parts
     *
     * @return array<string, mixed>
     */
    public function buildSnapshotFromParts(array $connection, array $parts): array
    {
        $snapshot = [
            'host'           => (string) ($connection['host'] ?? ''),
            'primary_domain' => null,
            'domains'        => [],
            'emails'         => [],
            'ssl'            => [],
            'quota'          => null,
            'errors'         => array_values((array) ($parts['errors'] ?? [])),
        ];

        if (is_array($parts['domains'] ?? null)) {
            $this->parseDomains($parts['domains'], $snapshot);
        }
        if (is_array($parts['emails'] ?? null)) {
            $this->parseEmails($parts['emails'], $snapshot);
        }
        if (is_array($parts['ssl'] ?? null)) {
            $this->parseSsl($parts['ssl'], $snapshot);
        }
        if (is_array($parts['quota'] ?? null)) {
            $this->parseQuota($parts['quota'], $snapshot);
        }

        return $snapshot;
    }

    /**
     * @param array<string, mixed> $connection
     *
     * @return array<string, mixed>
     */
    public function syncConnection(array $connection): array
    {
        if (($connection['credential_type'] ?? 'cpanel_token') === 'whm') {
            return (new WhmService())->syncConnection($connection);
        }

        $snapshot = [
            'host'           => (string) ($connection['host'] ?? ''),
            'primary_domain' => null,
            'domains'        => [],
            'emails'         => [],
            'ssl'            => [],
            'quota'          => null,
            'errors'         => [],
        ];

        try {
            $data = $this->callCpanel($connection, 'DomainInfo', 'domains_data');
            $this->parseDomains($data, $snapshot);
        } catch (\Throwable $e) {
            $snapshot['errors'][] = 'Dominios: ' . $e->getMessage();
        }

        try {
            $data = $this->callCpanel($connection, 'Email', 'list_pops');
            $this->parseEmails($data, $snapshot);
        } catch (\Throwable $e) {
            $snapshot['errors'][] = 'Correos: ' . $e->getMessage();
        }

        try {
            $data = $this->callCpanel($connection, 'SSL', 'installed_hosts');
            $this->parseSsl($data, $snapshot);
        } catch (\Throwable $e) {
            $snapshot['errors'][] = 'SSL: ' . $e->getMessage();
        }

        try {
            $data = $this->callCpanel($connection, 'Quota', 'get_quota_info');
            $this->parseQuota($data, $snapshot);
        } catch (\Throwable $e) {
            $snapshot['errors'][] = 'Cuota: ' . $e->getMessage();
        }

        return $snapshot;
    }

    /**
     * @param array<string, mixed> $connection
     * @param array<string, mixed> $params
     *
     * @return array<string, mixed>
     */
    private function callCpanel(
        array $connection,
        string $module,
        string $function,
        array $params = [],
        string $httpMethod = 'GET'
    ): array {
        $token = $this->decryptToken((string) ($connection['token_encrypted'] ?? ''));
        $host  = trim((string) ($connection['host'] ?? ''));
        $host  = preg_replace('#^https?://#i', '', $host) ?? $host;
        $host  = rtrim($host, '/');
        $port  = (int) ($connection['port'] ?? 2083);

        if (str_contains($host, ':')) {
            [$hostPart, $portPart] = explode(':', $host, 2);
            if (ctype_digit($portPart)) {
                $host = $hostPart;
                $port = (int) $portPart;
            }
        }

        $username = trim((string) ($connection['username'] ?? ''));
        if ($host === '' || $username === '') {
            throw new \RuntimeException('La conexión cPanel no tiene host o usuario.');
        }

        $url = 'https://' . $host . ':' . $port . '/execute/'
            . rawurlencode($module) . '/' . rawurlencode($function);

        $requestOptions = [
            'headers' => [
                'Authorization' => 'cpanel ' . $username . ':' . $token,
                'Accept'        => 'application/json',
            ],
            'http_errors' => false,
        ];

        if (strtoupper($httpMethod) === 'POST') {
            $requestOptions['form_params'] = $params;
        } elseif ($params !== []) {
            $url .= '?' . http_build_query($params);
        }

        $client = service('curlrequest', [
            'timeout'         => 20,
            'connect_timeout' => 8,
            'verify'          => (bool) ($connection['verify_ssl'] ?? true),
            'http_errors'     => false,
        ], null, null, false);

        $response = strtoupper($httpMethod) === 'POST'
            ? $client->post($url, $requestOptions)
            : $client->get($url, $requestOptions);

        $statusCode = $response->getStatusCode();
        $body       = (string) $response->getBody();
        $decoded    = json_decode($body, true);

        if (! is_array($decoded)) {
            throw new \RuntimeException('cPanel devolvió una respuesta inválida (HTTP ' . $statusCode . ').');
        }

        $result = isset($decoded['result']) && is_array($decoded['result'])
            ? $decoded['result']
            : $decoded;

        $rawErrors = $result['errors'] ?? $decoded['errors'] ?? [];
        $errors    = [];

        if (is_string($rawErrors)) {
            $rawErrors = [$rawErrors];
        }

        if (is_array($rawErrors)) {
            foreach ($rawErrors as $error) {
                if (is_array($error)) {
                    $error = $error['message'] ?? $error['error'] ?? json_encode($error);
                }
                $error = trim((string) $error);
                if ($error !== '') {
                    $errors[] = $error;
                }
            }
        }

        $status = $result['status'] ?? $decoded['status'] ?? null;
        $failed = $statusCode < 200
            || $statusCode >= 300
            || $status === 0
            || $status === '0'
            || $status === false
            || $errors !== [];

        if ($failed) {
            $message = $errors !== []
                ? implode('; ', $errors)
                : 'cPanel respondió con error HTTP ' . $statusCode . '.';
            throw new \RuntimeException($message);
        }

        $data = $result['data'] ?? $decoded['data'] ?? $result;

        return is_array($data) ? $data : [];
    }

    /**
     * @param array<string, mixed> $data
     * @param array<string, mixed> $snapshot
     */
    private function parseDomains(array $data, array &$snapshot): void
    {
        $domains = [];
        $seen    = [];

        $add = static function (string $domain, string $type, ?string $docroot = null) use (&$domains, &$seen, &$snapshot): void {
            $domain = strtolower(trim($domain));
            $domain = preg_replace('#^https?://#', '', $domain) ?? $domain;
            $domain = explode('/', $domain)[0];
            $domain = rtrim($domain, '.');
            if ($domain === '' || isset($seen[$domain])) {
                return;
            }

            $seen[$domain] = true;
            $entry         = ['domain' => $domain, 'type' => $type];
            if ($docroot !== null && trim($docroot) !== '') {
                $entry['docroot'] = trim($docroot);
            }

            $domains[] = $entry;

            if ($type === 'main' && empty($snapshot['primary_domain'])) {
                $snapshot['primary_domain'] = $domain;
            }
        };

        $main = $data['main_domain'] ?? $data['domain'] ?? null;
        if (is_array($main)) {
            $mainDomain = $main['domain'] ?? $main['name'] ?? $main['domain_name'] ?? null;
            $docroot    = $main['documentroot'] ?? $main['docroot'] ?? null;
            if (is_string($mainDomain)) {
                $add($mainDomain, 'main', is_string($docroot) ? $docroot : null);
            }
        } elseif (is_string($main) && trim($main) !== '') {
            $add($main, 'main', isset($data['documentroot']) && is_string($data['documentroot']) ? $data['documentroot'] : null);
        }

        $collect = static function ($value, string $type) use (&$collect, $add): void {
            if (! is_array($value)) {
                if (is_string($value) && trim($value) !== '') {
                    $add($value, $type);
                }

                return;
            }

            if (array_is_list($value)) {
                foreach ($value as $item) {
                    if (is_string($item)) {
                        $add($item, $type);
                    } elseif (is_array($item)) {
                        $domain = $item['domain'] ?? $item['name'] ?? $item['domain_name'] ?? null;
                        $docroot = $item['documentroot'] ?? $item['docroot'] ?? null;
                        if (is_string($domain) && trim($domain) !== '') {
                            $add($domain, $type, is_string($docroot) ? $docroot : null);
                        }
                    }
                }

                return;
            }

            foreach ($value as $key => $item) {
                if (is_array($item)) {
                    $domain = $item['domain'] ?? $item['name'] ?? null;
                    if (! is_string($domain) || trim($domain) === '') {
                        $domain = is_string($key) ? $key : null;
                    }
                    $docroot = $item['documentroot'] ?? $item['docroot'] ?? null;
                    if (is_string($domain) && trim($domain) !== '') {
                        $add($domain, $type, is_string($docroot) ? $docroot : null);
                    }
                } elseif (is_string($key) && str_contains($key, '.')) {
                    $add($key, $type, is_string($item) ? $item : null);
                } elseif (is_string($item) && trim($item) !== '') {
                    $add($item, $type);
                }
            }
        };

        $collect($data['addon_domains'] ?? [], 'addon');
        $collect($data['sub_domains'] ?? [], 'subdomain');
        $collect($data['parked_domains'] ?? [], 'parked');
        $collect($data['domains'] ?? [], 'main');

        $snapshot['domains'] = $domains;
    }

    /**
     * @param array<string, mixed> $data
     * @param array<string, mixed> $snapshot
     */
    private function parseEmails(array $data, array &$snapshot): void
    {
        $rows = $data;
        foreach (['pops', 'emails', 'accounts'] as $key) {
            if (isset($data[$key]) && is_array($data[$key])) {
                $rows = $data[$key];
                break;
            }
        }

        $emails = [];
        $seen   = [];

        $add = static function (string $email, array $row = []) use (&$emails, &$seen): void {
            $email = strtolower(trim($email));
            if ($email === '' || ! filter_var($email, FILTER_VALIDATE_EMAIL) || isset($seen[$email])) {
                return;
            }

            $seen[$email] = true;
            $used = $row['diskused'] ?? $row['disk_used'] ?? $row['diskusedmb'] ?? $row['disk_used_mb'] ?? null;
            $limit = $row['diskquota'] ?? $row['disk_limit'] ?? $row['diskquotamb'] ?? $row['disk_limit_mb'] ?? null;

            $emails[] = [
                'email'         => $email,
                'disk_used_mb'  => $used === null ? null : self::toMb($used),
                'disk_limit_mb' => $limit === null ? null : self::toMb($limit),
            ];
        };

        if (is_array($rows)) {
            foreach ($rows as $key => $row) {
                if (is_string($row)) {
                    if (filter_var($row, FILTER_VALIDATE_EMAIL)) {
                        $add($row);
                    } elseif (is_string($key) && filter_var($key, FILTER_VALIDATE_EMAIL)) {
                        $add($key);
                    }
                    continue;
                }

                if (! is_array($row)) {
                    continue;
                }

                $email = $row['email'] ?? $row['login'] ?? $row['email_address'] ?? null;
                if (! is_string($email) && is_string($key) && filter_var($key, FILTER_VALIDATE_EMAIL)) {
                    $email = $key;
                }

                if (is_string($email)) {
                    $add($email, $row);
                }
            }
        }

        $snapshot['emails'] = $emails;
    }

    /**
     * @param array<string, mixed> $data
     * @param array<string, mixed> $snapshot
     */
    private function parseSsl(array $data, array &$snapshot): void
    {
        $rows = $data;
        foreach (['hosts', 'installed_hosts', 'certificates'] as $key) {
            if (isset($data[$key]) && is_array($data[$key])) {
                $rows = $data[$key];
                break;
            }
        }

        $ssl  = [];
        $seen = [];

        $add = static function (string $domain, array $row = []) use (&$ssl, &$seen): void {
            $domain = strtolower(trim($domain));
            if ($domain === '' || isset($seen[$domain])) {
                return;
            }

            $seen[$domain] = true;
            $ssl[] = [
                'domain'      => $domain,
                'issuer'      => $row['issuer'] ?? $row['issuer_organization'] ?? $row['certificate_issuer'] ?? null,
                'valid_until' => $row['valid_until'] ?? $row['expires_at'] ?? $row['expiration_date'] ?? $row['not_after'] ?? null,
                'status'      => $row['status'] ?? $row['ssl_status'] ?? $row['validation_status'] ?? null,
            ];
        };

        if (is_array($rows)) {
            foreach ($rows as $key => $row) {
                if (is_string($row)) {
                    $add($row);
                    continue;
                }
                if (! is_array($row)) {
                    continue;
                }

                $domain = $row['domain'] ?? $row['host'] ?? $row['domain_name'] ?? null;
                if (! is_string($domain) && is_string($key) && str_contains($key, '.')) {
                    $domain = $key;
                }

                if (is_string($domain)) {
                    $add($domain, $row);
                }
            }
        }

        $snapshot['ssl'] = $ssl;
    }

    /**
     * @param array<string, mixed> $data
     * @param array<string, mixed> $snapshot
     */
    private function parseQuota(array $data, array &$snapshot): void
    {
        $used  = $data['usage'] ?? $data['used'] ?? $data['disk_used'] ?? $data['used_mb'] ?? null;
        $limit = $data['limit'] ?? $data['quota'] ?? $data['disk_limit'] ?? $data['limit_mb'] ?? null;
        $percent = $data['usage_percent'] ?? $data['percent'] ?? $data['used_percent'] ?? null;

        $usedMb  = $used === null ? null : self::toMb($used);
        $limitMb = $limit === null ? null : self::toMb($limit);

        if ($limitMb !== null && $limitMb <= 0) {
            $limitMb = null;
        }

        if ($percent === null && $usedMb !== null && $limitMb !== null && $limitMb > 0) {
            $percent = round(($usedMb / $limitMb) * 100, 2);
        }

        $snapshot['quota'] = [
            'used_mb'  => $usedMb,
            'limit_mb' => $limitMb,
            'percent'  => $percent === null ? null : round((float) $percent, 2),
        ];
    }

    private static function toMb(mixed $value): ?float
    {
        if ($value === null || $value === '') {
            return null;
        }

        if (is_string($value)) {
            $value = str_replace(',', '.', trim($value));
            if (! is_numeric($value)) {
                return null;
            }
        }

        if (! is_numeric($value)) {
            return null;
        }

        $number = (float) $value;
        if ($number > 100000) {
            $number = $number / 1048576;
        }

        return round($number, 2);
    }
}
