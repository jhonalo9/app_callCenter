<?php

namespace App\Libraries;

use Config\Keynova;
use Firebase\JWT\JWT;
use Firebase\JWT\Key;

class JwtService
{
    private Keynova $config;

    public function __construct(?Keynova $config = null)
    {
        $this->config = $config ?? config('Keynova');
    }

    /**
     * @param list<string> $domainIds
     */
    public function encode(
        string $subject,
        array $domainIds,
        int $accountId = 0,
        bool $mustChangePassword = false
    ): string {
        $now = time();

        $payload = [
            'email'                => $subject,
            'identifier'           => $subject,
            'account_id'           => $accountId,
            'domain_ids'           => array_values($domainIds),
            'must_change_password' => $mustChangePassword,
            'iat'                  => $now,
            'exp'                  => $now + ($this->config->jwtTtlDays * 86400),
        ];

        return JWT::encode($payload, $this->config->jwtSecret, $this->config->jwtAlg);
    }

    /**
     * @return array{
     *     email: string,
     *     identifier: string,
     *     account_id: int,
     *     domain_ids: list<string>,
     *     must_change_password: bool,
     *     iat?: int,
     *     exp?: int
     * }
     */
    public function decode(string $token): array
    {
        $decoded = JWT::decode(
            $token,
            new Key($this->config->jwtSecret, $this->config->jwtAlg)
        );

        $payload = (array) $decoded;

        if (empty($payload['email']) || ! isset($payload['domain_ids']) || ! is_array($payload['domain_ids'])) {
            throw new \UnexpectedValueException('Payload JWT inválido.');
        }

        $payload['email']                = (string) $payload['email'];
        $payload['identifier']           = (string) ($payload['identifier'] ?? $payload['email']);
        $payload['account_id']           = (int) ($payload['account_id'] ?? 0);
        $payload['domain_ids']           = array_values(array_map('strval', $payload['domain_ids']));
        $payload['must_change_password'] = (bool) ($payload['must_change_password'] ?? false);

        return $payload;
    }
}
