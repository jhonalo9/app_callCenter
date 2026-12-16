<?php

namespace App\Libraries;

final class AuthContext
{
    /**
     * @var array{
     *     email: string,
     *     identifier: string,
     *     account_id: int,
     *     domain_ids: list<string>,
     *     must_change_password: bool
     * }|null
     */
    private static ?array $payload = null;

    /**
     * @param array<string, mixed> $payload
     */
    public static function set(array $payload): void
    {
        self::$payload = [
            'email'                => (string) ($payload['email'] ?? ''),
            'identifier'           => (string) ($payload['identifier'] ?? $payload['email'] ?? ''),
            'account_id'           => (int) ($payload['account_id'] ?? 0),
            'domain_ids'           => array_values(array_map('strval', (array) ($payload['domain_ids'] ?? []))),
            'must_change_password' => (bool) ($payload['must_change_password'] ?? false),
        ];
    }

    /**
     * @return array{
     *     email: string,
     *     identifier: string,
     *     account_id: int,
     *     domain_ids: list<string>,
     *     must_change_password: bool
     * }|null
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

    public static function accountId(): int
    {
        return self::$payload['account_id'] ?? 0;
    }

    public static function mustChangePassword(): bool
    {
        return self::$payload['must_change_password'] ?? false;
    }

    /**
     * @return list<string>
     */
    public static function domainIds(): array
    {
        return self::$payload['domain_ids'] ?? [];
    }
}
