<?php

namespace App\Libraries;

use Config\Database;

class ClientResolver
{
    private $db;

    public function __construct()
    {
        $this->db = Database::connect('viacomunicativa');
    }

    /**
     * Resuelve el cliente a partir de email, dominio o teléfono.
     *
     * @return array{
     *     matched: bool,
     *     identifier: string,
     *     login_key: string,
     *     email: string|null,
     *     phone: string|null,
     *     channel: string|null,
     *     destination: string|null,
     *     domain_ids: list<string>
     * }
     */
    public function resolve(string $identifier): array
    {
        $raw = trim($identifier);
        if ($raw === '') {
            return $this->notFound('');
        }

        $lower       = strtolower($raw);
        $isEmail     = filter_var($raw, FILTER_VALIDATE_EMAIL) !== false;
        $isDomain    = ! $isEmail && $this->looksLikeDomain($raw);
        $domainKey   = $isDomain ? $this->normalizeDomainKey($raw) : null;
        $inputPhones = (! $isEmail && ! $isDomain) ? phoneCandidates($raw) : [];

        $sites = $this->db->table('sites')
            ->select('id, client_name, domain_name, domain_key, emails, corporate_emails, contact_email, phone, update_phone, last_whatsapp_recipient')
            ->get()
            ->getResultArray();

        $matchedRows = [];

        foreach ($sites as $site) {
            if ($isEmail && in_array($lower, $this->rowEmails($site), true)) {
                $matchedRows[] = $site;
                continue;
            }

            $siteKey = $this->normalizeDomainKey((string) ($site['domain_name'] ?? $site['domain_key'] ?? ''));
            if ($domainKey !== null && $siteKey === $domainKey) {
                $matchedRows[] = $site;
                continue;
            }

            if ($inputPhones !== []) {
                $sitePhones = array_merge(
                    phoneCandidates($site['phone'] ?? null),
                    phoneCandidates($site['update_phone'] ?? null)
                );

                if (array_intersect($inputPhones, $sitePhones) !== []) {
                    $matchedRows[] = $site;
                }
            }
        }

        if ($matchedRows === []) {
            return $this->notFound($raw);
        }

        $domains = [];
        foreach ($matchedRows as $row) {
            $key = $this->normalizeDomainKey((string) ($row['domain_name'] ?? $row['domain_key'] ?? ''));
            if ($key !== null && $key !== '') {
                $domains[] = $key;
            }
        }
        $domains = array_values(array_unique($domains));

        if ($domains === []) {
            return $this->notFound($raw);
        }

        $emailForDelivery = null;

        if ($isEmail) {
            $emailForDelivery = $lower;
        } else {
            foreach ($matchedRows as $row) {
                $candidate = strtolower(trim((string) ($row['contact_email'] ?? '')));
                if ($candidate !== '' && filter_var($candidate, FILTER_VALIDATE_EMAIL) !== false) {
                    $emailForDelivery = $candidate;
                    break;
                }
            }

            if ($emailForDelivery === null) {
                foreach ($matchedRows as $row) {
                    $emails = $this->rowEmails($row);
                    if ($emails !== []) {
                        $emailForDelivery = $emails[0];
                        break;
                    }
                }
            }
        }

        $preferredPhone = $this->findPreferredPhone($domains);

        $fallbackPhone = null;
        foreach ($matchedRows as $row) {
            foreach (['phone', 'update_phone', 'last_whatsapp_recipient'] as $field) {
                $candidates = phoneCandidates($row[$field] ?? null);
                if ($candidates !== []) {
                    $fallbackPhone = $candidates[0];
                    break 2;
                }
            }
        }

        $phone = $preferredPhone ?? $fallbackPhone;

        $channel     = null;
        $destination = null;

        if ($phone !== null) {
            $channel     = 'whatsapp';
            $destination = $phone;
        } elseif ($emailForDelivery !== null) {
            $channel     = 'email';
            $destination = $emailForDelivery;
        }

        return [
            'matched'     => true,
            'identifier'  => $lower,
            'login_key'   => $lower,
            'email'       => $emailForDelivery,
            'phone'       => $phone,
            'channel'     => $channel,
            'destination' => $destination,
            'domain_ids'  => $domains,
        ];
    }

    /**
     * @param list<string> $domains
     */
    public function getClientName(array $domains): ?string
    {
        $keys = $this->domainKeys($domains);
        if ($keys === []) {
            return null;
        }

        $placeholders = implode(',', array_fill(0, count($keys), '?'));

        $rows = $this->db->query(
            "SELECT client_name
             FROM sites
             WHERE domain_key IN ({$placeholders})",
            $keys
        )->getResultArray();

        foreach ($rows as $row) {
            $name = trim((string) ($row['client_name'] ?? ''));
            if ($name !== '') {
                return $name;
            }
        }

        return null;
    }

    public function normalizeDomainKey(?string $raw): ?string
    {
        if ($raw === null) {
            return null;
        }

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

    private function looksLikeDomain(string $raw): bool
    {
        if (str_contains($raw, '@')) {
            return false;
        }

        $value = $this->normalizeDomainKey($raw);

        return $value !== null
            && str_contains($value, '.')
            && preg_match('/^[a-z0-9][a-z0-9.-]*\.[a-z]{2,}$/i', $value) === 1;
    }

    /**
     * @return list<string>
     */
    private function extractEmails(?string $text): array
    {
        if ($text === null || trim($text) === '') {
            return [];
        }

        if (preg_match_all('/[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}/i', $text, $matches) === false) {
            return [];
        }

        return array_values(array_unique(array_map('strtolower', $matches[0])));
    }

    /**
     * @param array<string, mixed> $row
     *
     * @return list<string>
     */
    private function rowEmails(array $row): array
    {
        return array_values(array_unique(array_merge(
            $this->extractEmails($row['contact_email'] ?? null),
            $this->extractEmails($row['emails'] ?? null),
            $this->extractEmails($row['corporate_emails'] ?? null)
        )));
    }

    /**
     * @param list<string> $domains
     *
     * @return list<string>
     */
    private function domainKeys(array $domains): array
    {
        $keys = [];
        foreach ($domains as $domain) {
            $key = $this->normalizeDomainKey((string) $domain);
            if ($key !== null && $key !== '') {
                $keys[] = $key;
            }
        }

        return array_values(array_unique($keys));
    }

    /**
     * @param list<string> $domains
     */
    private function findPreferredPhone(array $domains): ?string
    {
        $keys = $this->domainKeys($domains);
        if ($keys === []) {
            return null;
        }

        $placeholders = implode(',', array_fill(0, count($keys), '?'));

        $rows = $this->db->query(
            "SELECT last_whatsapp_recipient
             FROM sites
             WHERE domain_key IN ({$placeholders})",
            $keys
        )->getResultArray();

        foreach ($rows as $row) {
            $raw = $row['last_whatsapp_recipient'] ?? null;

            $normalized = normalizePhone($raw);
            if ($normalized !== null) {
                return $normalized;
            }

            $candidates = phoneCandidates($raw);
            if ($candidates !== []) {
                return $candidates[0];
            }
        }

        return null;
    }

    /**
     * @return array<string, mixed>
     */
    private function notFound(string $identifier): array
    {
        return [
            'matched'     => false,
            'identifier'  => strtolower(trim($identifier)),
            'login_key'   => strtolower(trim($identifier)),
            'email'       => null,
            'phone'       => null,
            'channel'     => null,
            'destination' => null,
            'domain_ids'  => [],
        ];
    }
}
