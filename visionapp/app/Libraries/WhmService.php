<?php

namespace App\Libraries;

use Config\Database;

class WhmService
{
    public function encryptToken(string $token): string
    {
        return base64_encode((string) service('encrypter')->encrypt($token));
    }

    public function decryptToken(string $encrypted): string
    {
        $raw = base64_decode($encrypted, true);
        if ($raw === false) {
            throw new \RuntimeException('Token WHM almacenado con formato inválido.');
        }

        $token = service('encrypter')->decrypt($raw);
        if (! is_string($token) || $token === '') {
            throw new \RuntimeException('No se pudo descifrar el token WHM.');
        }

        return $token;
    }

    /**
     * @param array<string, mixed> $server
     *
     * @return array<string, mixed>
     */
    public function testConnection(array $server): array
    {
        return $this->callWhm($server, 'version');
    }

    /**
     * @param array<string, mixed> $connection
     *
     * @return array<string, mixed>
     */
    public function testConnectionForConnection(array $connection): array
    {
        return $this->testConnection($this->serverForConnection($connection));
    }

    /**
     * @param array<string, mixed> $server
     *
     * @return list<array<string, mixed>>
     */
    public function listAccounts(array $server): array
    {
        $data = $this->callWhm($server, 'listaccts');
        $rows = $data['acct'] ?? $data['accounts'] ?? $data;

        if (! is_array($rows)) {
            return [];
        }

        if (isset($rows['user']) || isset($rows['domain'])) {
            $rows = [$rows];
        }

        $accounts = [];
        foreach ($rows as $row) {
            if (! is_array($row)) {
                continue;
            }

            $user = trim((string) ($row['user'] ?? ''));
            if ($user === '') {
                continue;
            }

            $accounts[] = [
                'user'        => $user,
                'domain'      => (string) ($row['domain'] ?? $row['maindomain'] ?? ''),
                'email'       => (string) ($row['email'] ?? ''),
                'plan'        => (string) ($row['plan'] ?? ''),
                'suspended'   => isset($row['suspended']) ? (bool) $row['suspended'] : false,
                'disk_used'   => $row['diskused'] ?? null,
                'disk_limit'  => $row['disklimit'] ?? null,
                'ip'          => (string) ($row['ip'] ?? $row['ipv4'] ?? ''),
            ];
        }

        return $accounts;
    }

    /**
     * @param array<string, mixed> $server
     * @param array<string, mixed> $params
     *
     * @return array<string, mixed>
     */
    public function createAccount(array $server, array $params): array
    {
        return $this->callWhm($server, 'createacct', $params, 'POST');
    }

    /**
     * @param array<string, mixed> $server
     */
    public function suspendAccount(array $server, string $username, string $reason = ''): void
    {
        $this->callWhm($server, 'suspendacct', [
            'user'   => $username,
            'reason' => $reason !== '' ? $reason : 'Suspendido desde ViaComunicativa',
        ], 'POST');
    }

    /**
     * @param array<string, mixed> $server
     */
    public function unsuspendAccount(array $server, string $username): void
    {
        $this->callWhm($server, 'unsuspendacct', ['user' => $username], 'POST');
    }

    /**
     * @param array<string, mixed> $server
     */
    public function changeAccountPassword(array $server, string $username, string $password): void
    {
        try {
            $this->callWhm($server, 'passwd', [
                'user'     => $username,
                'password' => $password,
            ], 'POST');
        } catch (\Throwable $firstError) {
            try {
                $this->callWhmCpanel($server, $username, 'Passwd', 'change_password', [
                    'password' => $password,
                ], 'POST');
            } catch (\Throwable $secondError) {
                throw $firstError;
            }
        }
    }

    /**
     * @param array<string, mixed> $connection
     */
    public function changeAccountPasswordForConnection(array $connection, string $newPassword): void
    {
        $server = $this->serverForConnection($connection);
        $user   = trim((string) ($connection['username'] ?? ''));

        if ($user === '') {
            throw new \RuntimeException('La conexión WHM no tiene usuario cPanel.');
        }

        $this->changeAccountPassword($server, $user, $newPassword);
    }

    /**
     * @param array<string, mixed> $connection
     */
    public function suspendForConnection(array $connection, string $reason = ''): void
    {
        $server = $this->serverForConnection($connection);
        $user   = trim((string) ($connection['username'] ?? ''));

        if ($user === '') {
            throw new \RuntimeException('La conexión WHM no tiene usuario cPanel.');
        }

        $this->suspendAccount($server, $user, $reason);
    }

    /**
     * @param array<string, mixed> $connection
     */
    public function unsuspendForConnection(array $connection): void
    {
        $server = $this->serverForConnection($connection);
        $user   = trim((string) ($connection['username'] ?? ''));

        if ($user === '') {
            throw new \RuntimeException('La conexión WHM no tiene usuario cPanel.');
        }

        $this->unsuspendAccount($server, $user);
    }

    /**
     * @param array<string, mixed> $connection
     */
    public function changeEmailPasswordForConnection(
        array $connection,
        string $email,
        string $newPassword
    ): void {
        $server  = $this->serverForConnection($connection);
        $cpanelUser = trim((string) ($connection['username'] ?? ''));

        if ($cpanelUser === '') {
            throw new \RuntimeException('La conexión WHM no tiene usuario cPanel.');
        }

        $this->callWhmCpanel(
            $server,
            $cpanelUser,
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
     *
     * @return array<string, mixed>
     */
    public function syncConnection(array $connection): array
    {
        $server     = $this->serverForConnection($connection);
        $cpanelUser = trim((string) ($connection['username'] ?? ''));

        if ($cpanelUser === '') {
            throw new \RuntimeException('La conexión WHM no tiene usuario cPanel.');
        }

        $errors = [];
        $parts  = [];

        try {
            $summary = $this->accountSummary($server, $cpanelUser);
        } catch (\Throwable $e) {
            $summary = null;
            $errors[] = 'Resumen: ' . $e->getMessage();
        }

        try {
            $parts['domains'] = $this->callWhmCpanel($server, $cpanelUser, 'DomainInfo', 'domains_data');
        } catch (\Throwable $e) {
            $errors[] = 'Dominios: ' . $e->getMessage();
        }

        try {
            $parts['emails'] = $this->callWhmCpanel($server, $cpanelUser, 'Email', 'list_pops');
        } catch (\Throwable $e) {
            $errors[] = 'Correos: ' . $e->getMessage();
        }

        try {
            $parts['ssl'] = $this->callWhmCpanel($server, $cpanelUser, 'SSL', 'installed_hosts');
        } catch (\Throwable $e) {
            $errors[] = 'SSL: ' . $e->getMessage();
        }

        try {
            $parts['quota'] = $this->callWhmCpanel($server, $cpanelUser, 'Quota', 'get_quota_info');
        } catch (\Throwable $e) {
            $errors[] = 'Cuota: ' . $e->getMessage();
        }

        if (is_array($summary)) {
            if (! isset($parts['domains']) || ! is_array($parts['domains']) || $parts['domains'] === []) {
                $domain = trim((string) ($summary['domain'] ?? $summary['maindomain'] ?? ''));
                if ($domain !== '') {
                    $parts['domains'] = ['main_domain' => $domain];
                }
            }

            if (! isset($parts['quota']) || ! is_array($parts['quota']) || $parts['quota'] === []) {
                $used  = $summary['diskused'] ?? null;
                $limit = $summary['disklimit'] ?? null;
                if ($used !== null || $limit !== null) {
                    $parts['quota'] = ['usage' => $used, 'limit' => $limit];
                }
            }
        }

        $parts['errors'] = $errors;

        return (new CpanelService())->buildSnapshotFromParts($connection, $parts);
    }

    /**
     * @param array<string, mixed> $connection
     *
     * @return array<string, mixed>
     */
    private function serverForConnection(array $connection): array
    {
        $serverId = (int) ($connection['whm_server_id'] ?? 0);
        if ($serverId <= 0) {
            throw new \RuntimeException('La conexión no tiene un servidor WHM asignado.');
        }

        $server = Database::connect('viacomunicativa')->table('whm_servers')
            ->where('id', $serverId)
            ->get()
            ->getRowArray();

        if ($server === null || ! (bool) $server['is_active']) {
            throw new \RuntimeException('El servidor WHM no existe o está inactivo.');
        }

        return $server;
    }

    /**
     * @param array<string, mixed> $server
     *
     * @return array<string, mixed>
     */
    private function accountSummary(array $server, string $username): array
    {
        $data = $this->callWhm($server, 'accountsummary', ['user' => $username]);

        if (isset($data['acct']) && is_array($data['acct'])) {
            $acct = $data['acct'];
            if (array_is_list($acct)) {
                $acct = $acct[0] ?? [];
            }

            return is_array($acct) ? $acct : $data;
        }

        return $data;
    }

    /**
     * @param array<string, mixed> $server
     * @param array<string, mixed> $params
     *
     * @return array<string, mixed>
     */
    private function callWhm(
        array $server,
        string $function,
        array $params = [],
        string $httpMethod = 'GET'
    ): array {
        $token    = $this->decryptToken((string) ($server['token_encrypted'] ?? ''));
        $host     = trim((string) ($server['host'] ?? ''));
        $host     = preg_replace('#^https?://#i', '', $host) ?? $host;
        $host     = rtrim($host, '/');
        $port     = (int) ($server['port'] ?? 2087);
        $username = trim((string) ($server['username'] ?? 'root'));

        if ($host === '' || $username === '') {
            throw new \RuntimeException('El servidor WHM no tiene host o usuario configurado.');
        }

        $url = 'https://' . $host . ':' . $port . '/json-api/' . rawurlencode($function);

        $method = strtoupper($httpMethod);
        $requestOptions = [
            'headers' => [
                'Authorization' => 'whm ' . $username . ':' . $token,
                'Accept'        => 'application/json',
            ],
            'http_errors' => false,
        ];

        if ($method === 'POST') {
            $url .= '?api.version=1';
            $requestOptions['form_params'] = $params;
        } else {
            $query = array_merge(['api.version' => 1], $params);
            $url .= '?' . http_build_query($query);
        }

        $client = service('curlrequest', [
            'timeout'         => 25,
            'connect_timeout' => 8,
            'verify'          => (bool) ($server['verify_ssl'] ?? true),
            'http_errors'     => false,
        ], null, null, false);

        $response = $method === 'POST'
            ? $client->post($url, $requestOptions)
            : $client->get($url, $requestOptions);

        $statusCode = $response->getStatusCode();
        $body       = (string) $response->getBody();
        $decoded    = json_decode($body, true);

        if (! is_array($decoded)) {
            throw new \RuntimeException('WHM devolvió una respuesta inválida (HTTP ' . $statusCode . ').');
        }

        $metadata = is_array($decoded['metadata'] ?? null) ? $decoded['metadata'] : [];
        $result   = $metadata['result'] ?? $decoded['result'] ?? 1;
        $reason   = trim((string) ($metadata['reason'] ?? $decoded['reason'] ?? ''));
        $failed   = $statusCode < 200
            || $statusCode >= 300
            || $result === 0
            || $result === '0'
            || $result === false;

        if ($failed) {
            throw new \RuntimeException(
                $reason !== '' ? $reason : 'WHM respondió con error HTTP ' . $statusCode . '.'
            );
        }

        $data = $decoded['data'] ?? $decoded;

        return is_array($data) ? $data : [];
    }

    /**
     * @param array<string, mixed> $server
     * @param array<string, mixed> $params
     *
     * @return array<string, mixed>
     */
    private function callWhmCpanel(
        array $server,
        string $cpanelUser,
        string $module,
        string $function,
        array $params = [],
        string $httpMethod = 'GET'
    ): array {
        $query = array_merge([
            'cpanel_jsonapi_user'      => $cpanelUser,
            'cpanel_jsonapi_module'    => $module,
            'cpanel_jsonapi_func'      => $function,
            'cpanel_jsonapi_apiversion' => 3,
        ], $params);

        $response = $this->callWhm($server, 'cpanel', $query, $httpMethod);

        if (isset($response['cpanelresult']) && is_array($response['cpanelresult'])) {
            $result = $response['cpanelresult'];
            if (! empty($result['error'])) {
                throw new \RuntimeException((string) $result['error']);
            }
            if (isset($result['event']) && is_array($result['event']) && (int) ($result['event']['result'] ?? 1) === 0) {
                throw new \RuntimeException((string) ($result['event']['reason'] ?? 'Error de cPanel.'));
            }

            $data = $result['data'] ?? $result['result'] ?? [];
            if (isset($data['result']) && is_array($data['result'])) {
                $data = $data['result'];
            }

            return is_array($data) ? $data : [];
        }

        if (isset($response['result']) && is_array($response['result'])) {
            $result = $response['result'];
            if (array_key_exists('status', $result) && ((int) $result['status'] === 0 || $result['status'] === false)) {
                $errors = $result['errors'] ?? [];
                $message = is_array($errors) ? implode('; ', array_map('strval', $errors)) : (string) $errors;
                throw new \RuntimeException($message !== '' ? $message : 'Error de cPanel.');
            }

            $data = $result['data'] ?? [];
            return is_array($data) ? $data : [];
        }

        return $response;
    }
}
