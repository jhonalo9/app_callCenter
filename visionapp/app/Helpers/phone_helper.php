<?php

if (! function_exists('normalizePhone')) {
    function normalizePhone(?string $raw): ?string
    {
        if ($raw === null) {
            return null;
        }

        $digits = preg_replace('/\D+/', '', $raw) ?? '';
        if ($digits === '') {
            return null;
        }

        $length = strlen($digits);

        if ($length === 9 && $digits[0] === '9') {
            return '+51' . $digits;
        }

        if ($length === 11 && str_starts_with($digits, '51')) {
            return '+' . $digits;
        }

        if ($length === 12 && str_starts_with($digits, '519')) {
            return '+' . $digits;
        }

        return null;
    }
}

if (! function_exists('phoneCandidates')) {
    /**
     * Devuelve todos los teléfonos normalizados encontrados en un campo que
     * puede contener varios números (ej: "922 972 638 - 992 846 267").
     *
     * @return list<string>
     */
    function phoneCandidates(?string $raw): array
    {
        if ($raw === null) {
            return [];
        }

        $raw = trim($raw);
        if ($raw === '') {
            return [];
        }

        $found = [];
        $add   = static function (?string $value) use (&$found): void {
            $normalized = normalizePhone($value);
            if ($normalized !== null) {
                $found[$normalized] = true;
            }
        };

        $add($raw);

        $parts = preg_split('/\s*[-,\/;|]\s*/', $raw) ?: [];
        if (count($parts) > 1) {
            foreach ($parts as $part) {
                $add($part);
            }
        }

        $digits = preg_replace('/\D+/', '', $raw) ?? '';
        if (strlen($digits) > 11 && preg_match_all('/9\d{8}/', $digits, $matches)) {
            foreach ($matches[0] as $match) {
                $add($match);
            }
        }

        return array_keys($found);
    }
}

if (! function_exists('otpIdentifierKey')) {
    /**
     * Clave canónica para login_otps: email/dominio en minúsculas o
     * teléfono normalizado cuando el identificador es solo un número.
     */
    function otpIdentifierKey(?string $raw): string
    {
        $value = strtolower(trim((string) $raw));
        if ($value === '') {
            return '';
        }

        if (str_contains($value, '@') || preg_match('/[a-z]/i', $value)) {
            return $value;
        }

        return normalizePhone($raw) ?? $value;
    }
}
