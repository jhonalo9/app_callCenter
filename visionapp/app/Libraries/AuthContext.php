<?php

namespace App\Libraries;

final class AuthContext
{
    /**
     * @var array{email: string, domain_ids: list<string>}|null
     */
    private static ?array $payload = null;

    /**
     * @param array{email: string, domain_ids: list<string>} $payload
     */
    public static function set(array $payload): void
    {
        self::$payload = $payload;
    }

    /**
     * @return array{email: string, domain_ids: list<string>}|null
     */
    public static function get(): ?array
    {
        return self::$payload;
    }

    public static function clear(): void
    {
        self::$payload = null;
    }

    public static function email(): ?string
    {
        return self::$payload['email'] ?? null;
    }

    /**
     * @return list<string>
     */
    public static function domainIds(): array
    {
        return self::$payload['domain_ids'] ?? [];
    }
}
