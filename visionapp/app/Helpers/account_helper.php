<?php

if (! function_exists('normalizeAccountDomain')) {
    function normalizeAccountDomain(?string $raw): ?string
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

        return $value !== '' ? $value : null;
    }
}

if (! function_exists('parseAccountIdentifier')) {
    /**
     * @return array{type: string, value: string, normalized: string}|null
     */
    function parseAccountIdentifier(?string $raw): ?array
    {
        $value = trim((string) $raw);
        if ($value === '') {
            return null;
        }

        $lower = strtolower($value);

        if (filter_var($value, FILTER_VALIDATE_EMAIL) !== false) {
            return [
                'type'       => 'email',
                'value'      => $lower,
                'normalized' => $lower,
            ];
        }

        $domain = normalizeAccountDomain($value);
        if (
            $domain !== null
            && str_contains($domain, '.')
            && preg_match('/^[a-z0-9][a-z0-9.-]*\.[a-z]{2,}$/i', $domain) === 1
        ) {
            return [
                'type'       => 'domain',
                'value'      => $value,
                'normalized' => $domain,
            ];
        }

        $phone = normalizePhone($value);
        if ($phone !== null) {
            return [
                'type'       => 'phone',
                'value'      => $value,
                'normalized' => $phone,
            ];
        }

        return null;
    }
}

if (! function_exists('extractEmailsFromText')) {
    /**
     * @return list<string>
     */
    function extractEmailsFromText(?string $text): array
    {
        if ($text === null || trim($text) === '') {
            return [];
        }

        if (preg_match_all('/[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}/i', $text, $matches) === false) {
            return [];
        }

        return array_values(array_unique(array_map('strtolower', $matches[0])));
    }
}

if (! function_exists('whatsappPhoneOptions')) {
    /**
     * @param list<string|null> $rawValues
     *
     * @return list<string>
     */
    function whatsappPhoneOptions(array $rawValues): array
    {
        $phones = [];

        foreach ($rawValues as $raw) {
            foreach (phoneCandidates(is_string($raw) ? $raw : null) as $phone) {
                if (! in_array($phone, $phones, true)) {
                    $phones[] = $phone;
                }
            }
        }

        return $phones;
    }
}

if (! function_exists('buildAccountAccessMessage')) {
    /**
     * @param list<string> $identifiers
     */
    function buildAccountAccessMessage(string $clientName, array $identifiers, string $tempPassword): string
    {
        $baseUrl  = rtrim((string) config('App')->baseURL, '/');
        $apkUrl   = $baseUrl . '/descargar-apk';
        $greeting = trim($clientName) !== ''
            ? 'Hola ' . trim($clientName) . ', te compartimos la app de ViaComunicativa.'
            : 'Hola, te compartimos la app de ViaComunicativa.';

        return implode("\n", [
            $greeting,
            'Descarga la app aquí: ' . $apkUrl,
            'Instala el APK y accede con:',
            'Usuario: ' . implode(' o ', $identifiers),
            'Contraseña temporal: ' . $tempPassword,
            'Al ingresar, cambia tu contraseña.',
        ]);
    }
}

if (! function_exists('generateTemporaryPassword')) {
    function generateTemporaryPassword(int $length = 10): string
    {
        $alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789';
        $max      = strlen($alphabet) - 1;
        $password = '';

        for ($i = 0; $i < $length; $i++) {
            $password .= $alphabet[random_int(0, $max)];
        }

        return $password;
    }
}
