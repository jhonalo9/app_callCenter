<?php

namespace App\Controllers\Api;

use App\Controllers\BaseController;
use App\Libraries\ClientResolver;
use App\Libraries\JwtService;
use App\Libraries\OtpSender;
use App\Models\LoginOtpModel;
use Config\Keynova;
use CodeIgniter\HTTP\ResponseInterface;

class AuthController extends BaseController
{
    private const GENERIC_OTP_MESSAGE = 'Si el correo está registrado, recibirás un código.';

    public function options(): ResponseInterface
    {
        return $this->response->setStatusCode(204);
    }

    public function requestOtp(): ResponseInterface
    {
        $data       = $this->getInputData();
        $identifier = trim((string) ($data['email'] ?? $data['identifier'] ?? $data['domain'] ?? $data['phone'] ?? ''));

        if ($identifier === '') {
            return $this->error(400, 'Debes indicar un correo, dominio o teléfono.');
        }

        $config   = config('Keynova');
        $loginKey = otpIdentifierKey($identifier);
        $model    = new LoginOtpModel();

        $windowStart = date('Y-m-d H:i:s', time() - ($config->otpRateLimitWindowMinutes * 60));
        $recentCount = $model->where('email', $loginKey)
            ->where('created_at >=', $windowStart)
            ->countAllResults();

        if ($recentCount >= $config->otpRateLimitMax) {
            return $this->error(429, 'Has solicitado demasiados códigos. Intenta nuevamente en unos minutos.');
        }

        $resolved = (new ClientResolver())->resolve($identifier);

        if (! $resolved['matched'] || $resolved['destination'] === null || $resolved['channel'] === null) {
            return $this->genericOtpResponse();
        }

        $code = str_pad((string) random_int(0, 999999), 6, '0', STR_PAD_LEFT);
        $now  = time();

        $model->insert([
            'email'       => $loginKey,
            'code_hash'   => password_hash($code, PASSWORD_DEFAULT),
            'channel'     => $resolved['channel'],
            'destination' => $resolved['destination'],
            'domain_ids'  => json_encode($resolved['domain_ids'], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
            'attempts'    => 0,
            'expires_at'  => date('Y-m-d H:i:s', $now + ($config->otpTtlMinutes * 60)),
            'used_at'     => null,
            'created_at'  => date('Y-m-d H:i:s', $now),
        ]);

        $sender = new OtpSender($config);

        if ($resolved['channel'] === 'whatsapp') {
            $sender->sendWhatsApp($resolved['destination'], $code);
        } else {
            $sender->sendEmail($resolved['destination'], $code);
        }

        return $this->genericOtpResponse();
    }

    public function verifyOtp(): ResponseInterface
    {
        $data    = $this->getInputData();
        $rawKey  = $data['email'] ?? $data['identifier'] ?? '';
        $loginKey = otpIdentifierKey((string) $rawKey);

        $rawCode = $data['code'] ?? '';
        if (is_int($rawCode)) {
            $code = str_pad((string) $rawCode, 6, '0', STR_PAD_LEFT);
        } else {
            $code = trim((string) $rawCode);
        }

        if ($loginKey === '' || $code === '') {
            return $this->error(400, 'Debes indicar el correo y el código.');
        }

        $config = config('Keynova');
        $model  = new LoginOtpModel();

        $otp = $model->where('email', $loginKey)
            ->where('used_at', null)
            ->where('expires_at >', date('Y-m-d H:i:s'))
            ->orderBy('id', 'DESC')
            ->first();

        if ($otp === null) {
            return $this->error(401, 'Código inválido o expirado.');
        }

        $attempts = (int) $otp['attempts'] + 1;
        $model->update($otp['id'], ['attempts' => $attempts]);

        if ($attempts > $config->otpMaxAttempts) {
            return $this->error(429, 'Demasiados intentos fallidos. Solicita un nuevo código.');
        }

        if (! password_verify($code, $otp['code_hash'])) {
            return $this->error(401, 'Código inválido o expirado.');
        }

        $model->update($otp['id'], ['used_at' => date('Y-m-d H:i:s')]);

        $domainIds = json_decode((string) ($otp['domain_ids'] ?? '[]'), true);
        if (! is_array($domainIds)) {
            $domainIds = [];
        }

        $token = (new JwtService($config))->encode((string) $otp['email'], array_values($domainIds));

        return $this->response->setJSON([
            'ok'    => true,
            'token' => $token,
            'email' => $otp['email'],
        ]);
    }

    /**
     * @return array<string, mixed>
     */
    private function getInputData(): array
    {
        try {
            $json = $this->request->getJSON(true);
        } catch (\Throwable $e) {
            $json = null;
        }

        if (is_array($json)) {
            return $json;
        }

        $post = $this->request->getPost();

        return is_array($post) ? $post : [];
    }

    private function genericOtpResponse(): ResponseInterface
    {
        return $this->response->setJSON([
            'ok'      => true,
            'message' => self::GENERIC_OTP_MESSAGE,
        ]);
    }

    private function error(int $status, string $message): ResponseInterface
    {
        return $this->response->setStatusCode($status)->setJSON([
            'ok'      => false,
            'message' => $message,
        ]);
    }
}
