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
    public function encode(string $email, array $domainIds): string
    {
        $now = time();

        $payload = [
            'email'      => $email,
            'domain_ids' => array_values($domainIds),
            'iat'        => $now,
            'exp'        => $now + ($this->config->jwtTtlDays * 86400),
        ];

        return JWT::encode($payload, $this->config->jwtSecret, $this->config->jwtAlg);
    }

    /**
     * @return array{email: string, domain_ids: list<string>, iat?: int, exp?: int}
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

        $payload['email']      = (string) $payload['email'];
        $payload['domain_ids'] = array_values(array_map('strval', $payload['domain_ids']));

        return $payload;
    }
}
