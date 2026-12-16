<?php

namespace App\Libraries;

use Config\Keynova;
use Config\Services;

class OtpSender
{
    private Keynova $config;

    public function __construct(?Keynova $config = null)
    {
        $this->config = $config ?? config('Keynova');
    }

    public function sendWhatsApp(string $phone, string $code): bool
    {
        $message = sprintf(
            'Tu código de verificación de ViaComunicativa es: %s. Vence en %d minutos.',
            $code,
            $this->config->otpTtlMinutes
        );

        $driver = strtolower($this->config->whatsappDriver);

        try {
            return match ($driver) {
                'meta'   => $this->sendViaMeta($phone, $code, $message),
                'twilio' => $this->sendViaTwilio($phone, $code, $message),
                default  => $this->logOtp('whatsapp', $phone, $code),
            };
        } catch (\Throwable $e) {
            log_message('error', '[ViaComunicativa] Error enviando WhatsApp: ' . $e->getMessage());

            return $this->logOtp('whatsapp', $phone, $code);
        }
    }

    public function sendEmail(string $email, string $code): bool
    {
        $minutes = $this->config->otpTtlMinutes;
        $subject = 'Tu código de verificación - ViaComunicativa';
        $message = "Hola,\n\n"
            . "Tu código de verificación de ViaComunicativa es: {$code}\n\n"
            . "Vence en {$minutes} minutos. Si no solicitaste este código, ignóralo.\n\n"
            . "Vía Comunicativa";

        $emailConfig = config('Email');

        if (trim((string) $emailConfig->SMTPHost) === '') {
            return $this->handleEmailFailure($email, $code, 'SMTPHost no configurado');
        }

        try {
            $mailer = Services::email(null, false);
            $mailer->clear();
            $mailer->setFrom($emailConfig->fromEmail, $emailConfig->fromName);
            $mailer->setTo($email);
            $mailer->setSubject($subject);
            $mailer->setMessage($message);

            if (! $mailer->send(false)) {
                return $this->handleEmailFailure($email, $code, $mailer->printDebugger(['headers']));
            }

            log_message('info', "[ViaComunicativa] OTP email enviado a {$email}");

            return true;
        } catch (\Throwable $e) {
            return $this->handleEmailFailure($email, $code, $e->getMessage());
        }
    }

    private function handleEmailFailure(string $email, string $code, string $reason): bool
    {
        log_message('error', "[ViaComunicativa] No se pudo enviar email OTP a {$email}: {$reason}");

        if (ENVIRONMENT !== 'production') {
            return $this->logOtp('email', $email, $code);
        }

        return false;
    }

    private function logOtp(string $channel, string $destination, string $code): bool
    {
        $driver = strtolower($this->config->whatsappDriver);

        if (ENVIRONMENT === 'production' && $channel === 'whatsapp' && $driver !== 'log') {
            log_message('error', "[ViaComunicativa] Envío {$channel} no disponible para {$destination}");

            return false;
        }

        log_message('info', "[ViaComunicativa] OTP {$channel} -> {$destination} | código: {$code}");

        return true;
    }

    private function sendViaMeta(string $phone, string $code, string $message): bool
    {
        if ($this->config->metaPhoneNumberId === '' || $this->config->metaAccessToken === '') {
            log_message('warning', '[ViaComunicativa] Meta Cloud API sin credenciales; usando log local.');

            return $this->logOtp('whatsapp', $phone, $code);
        }

        $url = sprintf(
            'https://graph.facebook.com/%s/%s/messages',
            $this->config->metaApiVersion,
            $this->config->metaPhoneNumberId
        );

        $response = Services::curlrequest()->post($url, [
            'headers' => [
                'Authorization' => 'Bearer ' . $this->config->metaAccessToken,
                'Content-Type'  => 'application/json',
            ],
            'json' => [
                'messaging_product' => 'whatsapp',
                'to'                => ltrim($phone, '+'),
                'type'              => 'text',
                'text'              => ['body' => $message],
            ],
            'http_errors' => false,
            'timeout'     => 15,
        ]);

        $status = $response->getStatusCode();
        if ($status < 200 || $status >= 300) {
            log_message('error', '[ViaComunicativa] Meta API respondió ' . $status . ': ' . $response->getBody());

            return $this->logOtp('whatsapp', $phone, $code);
        }

        return true;
    }

    private function sendViaTwilio(string $phone, string $code, string $message): bool
    {
        if ($this->config->twilioAccountSid === '' || $this->config->twilioAuthToken === '') {
            log_message('warning', '[ViaComunicativa] Twilio sin credenciales; usando log local.');

            return $this->logOtp('whatsapp', $phone, $code);
        }

        $url = sprintf(
            'https://api.twilio.com/2010-04-01/Accounts/%s/Messages.json',
            $this->config->twilioAccountSid
        );

        $response = Services::curlrequest()->post($url, [
            'auth' => [$this->config->twilioAccountSid, $this->config->twilioAuthToken],
            'form_params' => [
                'From' => $this->config->twilioFrom,
                'To'   => $phone,
                'Body' => $message,
            ],
            'http_errors' => false,
            'timeout'     => 15,
        ]);

        $status = $response->getStatusCode();
        if ($status < 200 || $status >= 300) {
            log_message('error', '[ViaComunicativa] Twilio API respondió ' . $status . ': ' . $response->getBody());

            return $this->logOtp('whatsapp', $phone, $code);
        }

        return true;
    }
}
