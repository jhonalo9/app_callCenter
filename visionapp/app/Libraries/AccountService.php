<?php

namespace App\Libraries;

use Config\Database;

class AccountService
{
    private $db;

    public function __construct()
    {
        $this->db = Database::connect('viacomunicativa');
    }

    /**
     * @return array<string, mixed>|null
     */
    public function findById(int $accountId): ?array
    {
        $row = $this->db->table('accounts')
            ->where('id', $accountId)
            ->get()
            ->getRowArray();

        return $row === null ? null : $row;
    }

    /**
     * @param array<string, mixed> $data
     */
    public function updateAccount(int $accountId, array $data): void
    {
        $this->db->table('accounts')
            ->where('id', $accountId)
            ->update($data);
    }

    /**
     * @return array<string, mixed>|null
     */
    public function findForLogin(string $identifier): ?array
    {
        $parsed = parseAccountIdentifier($identifier);
        if ($parsed === null) {
            return null;
        }

        $row = $this->db->query(
            'SELECT ai.id AS identifier_id, ai.type AS identifier_type, ai.value AS identifier_value,
                    ai.normalized_value AS identifier_normalized, a.id, a.display_name, a.password_hash,
                    a.is_active, a.must_change_password, a.failed_attempts, a.locked_until, a.last_login_at
             FROM account_identifiers ai
             INNER JOIN accounts a ON a.id = ai.account_id
             WHERE ai.type = ? AND ai.normalized_value = ?
             LIMIT 1',
            [$parsed['type'], $parsed['normalized']]
        )->getRowArray();

        return $row === null ? null : $row;
    }

    /**
     * @return list<string>
     */
    public function getDomainKeys(int $accountId): array
    {
        $rows = $this->db->query(
            'SELECT s.domain_key
             FROM account_sites acs
             INNER JOIN sites s ON s.id = acs.site_id
             WHERE acs.account_id = ?
             ORDER BY s.id',
            [$accountId]
        )->getResultArray();

        return array_values(array_map(static fn (array $row): string => (string) $row['domain_key'], $rows));
    }

    /**
     * @return list<array<string, mixed>>
     */
    public function getIdentifiers(int $accountId): array
    {
        return $this->db->table('account_identifiers')
            ->where('account_id', $accountId)
            ->orderBy('is_primary', 'DESC')
            ->orderBy('id', 'ASC')
            ->get()
            ->getResultArray();
    }

    /**
     * @return list<string>
     */
    public function identifierValues(int $accountId): array
    {
        return array_values(array_map(
            static fn (array $row): string => (string) $row['value'],
            $this->getIdentifiers($accountId)
        ));
    }

    /**
     * @return list<int>
     */
    public function getSiteIds(int $accountId): array
    {
        $rows = $this->db->table('account_sites')
            ->select('site_id')
            ->where('account_id', $accountId)
            ->get()
            ->getResultArray();

        return array_values(array_map(static fn (array $row): int => (int) $row['site_id'], $rows));
    }

    /**
     * @return list<string>
     */
    public function identifiersForSite(int $siteId): array
    {
        $site = $this->db->table('sites')
            ->select('id, domain_name, domain_key, contact_email, emails, corporate_emails, phone, update_phone, last_whatsapp_recipient')
            ->where('id', $siteId)
            ->get()
            ->getRowArray();

        if ($site === null) {
            return [];
        }

        $seen = [];
        $out  = [];
        $add  = static function (string $type, string $value, string $normalized) use (&$seen, &$out): void {
            $value = trim($value);
            if ($value === '' || $normalized === '') {
                return;
            }

            $key = $type . '|' . $normalized;
            if (isset($seen[$key])) {
                return;
            }

            $seen[$key] = true;
            $out[]      = $value;
        };

        $domain = normalizeAccountDomain((string) ($site['domain_name'] ?? $site['domain_key'] ?? ''));
        if ($domain !== null) {
            $add('domain', (string) ($site['domain_name'] ?? $site['domain_key']), $domain);
        }

        $emailSources = [
            $site['contact_email'] ?? null,
            $site['emails'] ?? null,
            $site['corporate_emails'] ?? null,
        ];

        foreach ($emailSources as $source) {
            foreach (extractEmailsFromText(is_string($source) ? $source : null) as $email) {
                $add('email', $email, $email);
            }
        }

        foreach (['phone', 'update_phone', 'last_whatsapp_recipient'] as $field) {
            foreach (phoneCandidates(isset($site[$field]) ? (string) $site[$field] : null) as $phone) {
                $add('phone', $phone, $phone);
            }
        }

        return $out;
    }

    /**
     * @param list<string> $rawIdentifiers
     */
    public function syncIdentifiers(int $accountId, array $rawIdentifiers): void
    {
        $parsedList = [];

        foreach ($rawIdentifiers as $raw) {
            $raw = trim((string) $raw);
            if ($raw === '') {
                continue;
            }

            $parsed = parseAccountIdentifier($raw);
            if ($parsed === null) {
                throw new \InvalidArgumentException("Identificador inválido: {$raw}");
            }

            $key = $parsed['type'] . '|' . $parsed['normalized'];
            if (! isset($parsedList[$key])) {
                $parsedList[$key] = $parsed;
            }
        }

        foreach ($parsedList as $parsed) {
            $existing = $this->db->table('account_identifiers')
                ->where('type', $parsed['type'])
                ->where('normalized_value', $parsed['normalized'])
                ->where('account_id !=', $accountId)
                ->get()
                ->getRowArray();

            if ($existing !== null) {
                throw new \RuntimeException(
                    "El identificador \"{$parsed['value']}\" ya está asignado a otra cuenta."
                );
            }
        }

        $this->db->table('account_identifiers')->where('account_id', $accountId)->delete();

        $index = 0;
        foreach ($parsedList as $parsed) {
            $this->db->table('account_identifiers')->insert([
                'account_id'       => $accountId,
                'type'             => $parsed['type'],
                'value'            => $parsed['value'],
                'normalized_value' => $parsed['normalized'],
                'is_primary'       => $index === 0 ? 1 : 0,
                'created_at'       => date('Y-m-d H:i:s'),
            ]);
            $index++;
        }
    }

    /**
     * @param list<int|string> $siteIds
     */
    public function syncSites(int $accountId, array $siteIds): void
    {
        $ids = array_values(array_unique(array_filter(array_map('intval', $siteIds), static fn (int $id): bool => $id > 0)));

        if ($ids !== []) {
            $placeholders = implode(',', array_fill(0, count($ids), '?'));
            $existing = $this->db->query(
                "SELECT id FROM sites WHERE id IN ({$placeholders})",
                $ids
            )->getResultArray();

            $validIds = array_map(static fn (array $row): int => (int) $row['id'], $existing);
        } else {
            $validIds = [];
        }

        $this->db->table('account_sites')->where('account_id', $accountId)->delete();

        foreach ($validIds as $siteId) {
            $this->db->table('account_sites')->insert([
                'account_id' => $accountId,
                'site_id'    => $siteId,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        }
    }

    /**
     * @param list<string> $rawIdentifiers
     * @param list<int|string> $siteIds
     *
     * @return array{id: int, password: string}
     */
    public function createAccount(string $displayName, array $rawIdentifiers, array $siteIds): array
    {
        $password = generateTemporaryPassword(10);
        $now      = date('Y-m-d H:i:s');

        $this->db->transException(true)->transStart();

        $this->db->table('accounts')->insert([
            'display_name'         => trim($displayName),
            'password_hash'        => password_hash($password, PASSWORD_DEFAULT),
            'is_active'            => 1,
            'must_change_password' => 1,
            'failed_attempts'      => 0,
            'locked_until'         => null,
            'last_login_at'        => null,
            'created_at'           => $now,
            'updated_at'           => $now,
        ]);

        $accountId = (int) $this->db->insertID();

        try {
            $this->syncIdentifiers($accountId, $rawIdentifiers);
            $this->syncSites($accountId, $siteIds);
        } catch (\Throwable $e) {
            $this->db->transRollback();
            throw $e;
        }

        $this->db->transCommit();

        return [
            'id'       => $accountId,
            'password' => $password,
        ];
    }

    public function resetPassword(int $accountId): string
    {
        $password = generateTemporaryPassword(10);

        $this->db->table('accounts')
            ->where('id', $accountId)
            ->update([
                'password_hash'        => password_hash($password, PASSWORD_DEFAULT),
                'must_change_password' => 1,
                'failed_attempts'      => 0,
                'locked_until'         => null,
                'updated_at'           => date('Y-m-d H:i:s'),
            ]);

        return $password;
    }
}
