<?php

namespace App\Controllers\Api;

use App\Controllers\BaseController;
use App\Libraries\AccountService;
use App\Libraries\AuthContext;
use App\Libraries\JwtService;
use CodeIgniter\HTTP\ResponseInterface;

class AuthController extends BaseController
{
    public function options(): ResponseInterface
    {
        return $this->response->setStatusCode(204);
    }

    public function login(): ResponseInterface
    {
        $data       = $this->getInputData();
        $identifier = trim((string) ($data['identifier'] ?? $data['email'] ?? $data['username'] ?? ''));
        $password   = (string) ($data['password'] ?? '');

        if ($identifier === '' || $password === '') {
            return $this->error(400, 'Debes indicar tu usuario y contraseña.');
        }

        $config  = config('Keynova');
        $service = new AccountService();
        $record  = $service->findForLogin($identifier);

        if ($record === null) {
            return $this->error(401, 'Usuario o contraseña incorrectos.');
        }

        $now = time();

        if (! empty($record['locked_until']) && strtotime((string) $record['locked_until']) > $now) {
            return $this->error(429, 'Demasiados intentos fallidos. Intenta nuevamente más tarde.');
        }

        if (! (bool) $record['is_active']) {
            return $this->error(401, 'Usuario o contraseña incorrectos.');
        }

        if (! password_verify($password, (string) $record['password_hash'])) {
            $attempts = (int) $record['failed_attempts'] + 1;
            $update   = [
                'failed_attempts' => $attempts,
                'updated_at'      => date('Y-m-d H:i:s', $now),
            ];

            if ($attempts >= $config->passwordMaxAttempts) {
                $update['locked_until']   = date('Y-m-d H:i:s', $now + ($config->passwordLockMinutes * 60));
                $update['failed_attempts'] = 0;
            }

            $service->updateAccount((int) $record['id'], $update);

            if (isset($update['locked_until'])) {
                return $this->error(429, 'Demasiados intentos fallidos. Intenta nuevamente más tarde.');
            }

            return $this->error(401, 'Usuario o contraseña incorrectos.');
        }

        $service->updateAccount((int) $record['id'], [
            'failed_attempts' => 0,
            'locked_until'    => null,
            'last_login_at'   => date('Y-m-d H:i:s', $now),
            'updated_at'      => date('Y-m-d H:i:s', $now),
        ]);

        $accountId   = (int) $record['id'];
        $domainKeys  = $service->getDomainKeys($accountId);
        $mustChange  = (bool) $record['must_change_password'];
        $subject     = (string) $record['identifier_value'];
        $token       = (new JwtService($config))->encode($subject, $domainKeys, $accountId, $mustChange);

        return $this->response->setJSON([
            'ok'                   => true,
            'token'                => $token,
            'identifier'           => $subject,
            'email'                => $subject,
            'name'                 => (string) $record['display_name'],
            'domains_count'        => count($domainKeys),
            'must_change_password' => $mustChange,
        ]);
    }

    public function changePassword(): ResponseInterface
    {
        $auth = AuthContext::get();

        if ($auth === null || $auth['account_id'] <= 0) {
            return $this->error(401, 'No autenticado.');
        }

        $data            = $this->getInputData();
        $currentPassword = (string) ($data['current_password'] ?? '');
        $newPassword     = (string) ($data['new_password'] ?? '');

        if ($currentPassword === '' || $newPassword === '') {
            return $this->error(400, 'Debes indicar la contraseña actual y la nueva contraseña.');
        }

        if (strlen($newPassword) < 8) {
            return $this->error(400, 'La nueva contraseña debe tener al menos 8 caracteres.');
        }

        $service = new AccountService();
        $account = $service->findById($auth['account_id']);

        if ($account === null || ! (bool) $account['is_active']) {
            return $this->error(401, 'Cuenta no disponible.');
        }

        if (! password_verify($currentPassword, (string) $account['password_hash'])) {
            return $this->error(400, 'La contraseña actual no es correcta.');
        }

        if (password_verify($newPassword, (string) $account['password_hash'])) {
            return $this->error(400, 'La nueva contraseña debe ser diferente a la actual.');
        }

        $service->updateAccount((int) $account['id'], [
            'password_hash'        => password_hash($newPassword, PASSWORD_DEFAULT),
            'must_change_password' => 0,
            'failed_attempts'      => 0,
            'locked_until'         => null,
            'updated_at'           => date('Y-m-d H:i:s'),
        ]);

        $domainKeys = $service->getDomainKeys((int) $account['id']);
        $token      = (new JwtService())->encode(
            (string) $auth['identifier'],
            $domainKeys,
            (int) $account['id'],
            false
        );

        return $this->response->setJSON([
            'ok'                   => true,
            'token'                => $token,
            'identifier'           => (string) $auth['identifier'],
            'email'                => (string) $auth['identifier'],
            'name'                 => (string) $account['display_name'],
            'domains_count'        => count($domainKeys),
            'must_change_password' => false,
            'message'              => 'Contraseña actualizada correctamente.',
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

    private function error(int $status, string $message): ResponseInterface
    {
        return $this->response->setStatusCode($status)->setJSON([
            'ok'      => false,
            'message' => $message,
        ]);
    }
}
