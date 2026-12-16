<?php

namespace App\Libraries;

use Config\Database;

class ClientResolver
{
    private $soporte;
    private $sistema;

    public function __construct()
    {
        $this->soporte = Database::connect('soporte');
        $this->sistema = Database::connect('sistema');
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

        $lower      = strtolower($raw);
        $isEmail    = filter_var($raw, FILTER_VALIDATE_EMAIL) !== false;
        $isDomain   = ! $isEmail && $this->looksLikeDomain($raw);
        $domainKey  = $isDomain ? $this->normalizeDomainKey($raw) : null;
        $inputPhones = (! $isEmail && ! $isDomain) ? phoneCandidates($raw) : [];

        $updates = $this->soporte->table('updates')
            ->select('id, domain, phone, email, domain_provider, provider, execution_date, expiration_date, category, created_at')
            ->where('category', 'client')
            ->get()
            ->getResultArray();

        $matchedUpdates = [];

        foreach ($updates as $update) {
            if ($isEmail && in_array($lower, $this->extractEmails($update['email'] ?? null), true)) {
                $matchedUpdates[] = $update;
                continue;
            }

            if ($domainKey !== null && $this->normalizeDomainKey($update['domain'] ?? null) === $domainKey) {
                $matchedUpdates[] = $update;
                continue;
            }

            if ($inputPhones !== [] && array_intersect($inputPhones, phoneCandidates($update['phone'] ?? null)) !== []) {
                $matchedUpdates[] = $update;
            }
        }

        $domains        = [];
        $domainRows     = [];

        if ($matchedUpdates !== []) {
            foreach ($matchedUpdates as $update) {
                $domain = strtolower(trim((string) ($update['domain'] ?? '')));
                if ($domain !== '') {
                    $domains[] = $domain;
                }
            }
            $domains    = array_values(array_unique($domains));
            $domainRows = $this->getDomainRows($domains);
        } else {
            $allDomains = $this->sistema->table('domains')
                ->select('id, client_name, domain_name, emails, corporate_emails, phone, status, expiration_date')
                ->get()
                ->getResultArray();

            foreach ($allDomains as $domainRow) {
                $match = false;

                if ($isEmail) {
                    $emails = array_merge(
                        $this->extractEmails($domainRow['emails'] ?? null),
                        $this->extractEmails($domainRow['corporate_emails'] ?? null)
                    );
                    if (in_array($lower, $emails, true)) {
                        $match = true;
                    }
                }

                if (! $match && $domainKey !== null && $this->normalizeDomainKey($domainRow['domain_name'] ?? null) === $domainKey) {
                    $match = true;
                }

                if ($match) {
                    $domainRows[] = $domainRow;
                }
            }

            if ($domainRows !== []) {
                foreach ($domainRows as $domainRow) {
                    $domain = strtolower(trim((string) ($domainRow['domain_name'] ?? '')));
                    if ($domain !== '') {
                        $domains[] = $domain;
                    }
                }
                $domains = array_values(array_unique($domains));
            }
        }

        if ($domains === []) {
            return $this->notFound($raw);
        }

        if ($domainRows === []) {
            $domainRows = $this->getDomainRows($domains);
        }

        $domainKeys    = array_values(array_filter(array_map(fn ($d) => $this->normalizeDomainKey($d), $domains)));
        $domainUpdates = array_values(array_filter($updates, function (array $update) use ($domainKeys): bool {
            $key = $this->normalizeDomainKey($update['domain'] ?? null);

            return $key !== null && in_array($key, $domainKeys, true);
        }));

        $emailForDelivery = null;

        if ($isEmail) {
            $emailForDelivery = $lower;
        } else {
            foreach (array_merge($matchedUpdates, $domainUpdates) as $update) {
                $candidate = strtolower(trim((string) ($update['email'] ?? '')));
                if ($candidate !== '' && filter_var($candidate, FILTER_VALIDATE_EMAIL) !== false) {
                    $emailForDelivery = $candidate;
                    break;
                }
            }

            if ($emailForDelivery === null) {
                foreach ($domainRows as $domainRow) {
                    $emails = array_merge(
                        $this->extractEmails($domainRow['emails'] ?? null),
                        $this->extractEmails($domainRow['corporate_emails'] ?? null)
                    );
                    if ($emails !== []) {
                        $emailForDelivery = $emails[0];
                        break;
                    }
                }
            }
        }

        $preferredPhone = $this->findPreferredPhone($domains);

        $fallbackPhone = null;
        foreach (array_merge($matchedUpdates, $domainUpdates) as $update) {
            $candidates = phoneCandidates($update['phone'] ?? null);
            if ($candidates !== []) {
                $fallbackPhone = $candidates[0];
                break;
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
        foreach ($this->getDomainRows($domains) as $row) {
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
     * @param list<string> $domains
     */
    private function getDomainRows(array $domains): array
    {
        if ($domains === []) {
            return [];
        }

        $placeholders = implode(',', array_fill(0, count($domains), '?'));

        return $this->sistema->query(
            "SELECT id, client_name, domain_name, emails, corporate_emails, phone, status, expiration_date, hosting_info, plugins
             FROM domains
             WHERE LOWER(TRIM(domain_name)) IN ({$placeholders})",
            $domains
        )->getResultArray();
    }

    /**
     * @param list<string> $domains
     */
    private function findPreferredPhone(array $domains): ?string
    {
        if ($domains === []) {
            return null;
        }

        $placeholders = implode(',', array_fill(0, count($domains), '?'));

        $rows = $this->soporte->query(
            "SELECT recipient
             FROM message_logs
             WHERE channel = 'whatsapp'
               AND LOWER(TRIM(domain)) IN ({$placeholders})
             ORDER BY created_at DESC, id DESC",
            $domains
        )->getResultArray();

        foreach ($rows as $row) {
            $raw = $row['recipient'] ?? null;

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
