<?php

namespace Config;

use CodeIgniter\Config\BaseConfig;

class Keynova extends BaseConfig
{
    public string $jwtSecret  = 'keynova-dev-secret-change-me-please-32chars';
    public string $jwtAlg     = 'HS256';
    public int $jwtTtlDays    = 30;

    public int $otpTtlMinutes             = 5;
    public int $otpMaxAttempts            = 5;
    public int $otpRateLimitMax           = 3;
    public int $otpRateLimitWindowMinutes = 10;

    public int $passwordMaxAttempts = 5;
    public int $passwordLockMinutes  = 15;

    public string $whatsappDriver = 'log';

    public string $metaPhoneNumberId = '';
    public string $metaAccessToken   = '';
    public string $metaApiVersion    = 'v20.0';

    public string $twilioAccountSid = '';
    public string $twilioAuthToken  = '';
    public string $twilioFrom       = '';
}
