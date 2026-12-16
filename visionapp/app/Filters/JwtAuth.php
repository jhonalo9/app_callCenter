<?php

namespace App\Filters;

use App\Libraries\AuthContext;
use App\Libraries\JwtService;
use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\IncomingRequest;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;

class JwtAuth implements FilterInterface
{
    /**
     * @param list<string>|null $arguments
     */
    public function before(RequestInterface $request, $arguments = null)
    {
        if (! $request instanceof IncomingRequest) {
            return null;
        }

        $header = $this->getAuthorizationHeader($request);

        if (! preg_match('/^Bearer\s+(.+)$/i', $header, $matches)) {
            return $this->unauthorized('Token de autorización ausente.');
        }

        try {
            $payload = (new JwtService())->decode(trim($matches[1]));
        } catch (\Throwable $e) {
            return $this->unauthorized('Token inválido o expirado.');
        }

        $path = trim($request->getUri()->getPath(), '/');
        if ($payload['must_change_password'] && ! str_ends_with($path, 'api/auth/change-password')) {
            return service('response')
                ->setStatusCode(403)
                ->setJSON([
                    'ok'      => false,
                    'message' => 'Debes cambiar tu contraseña antes de continuar.',
                ]);
        }

        $context = [
            'email'                => $payload['email'],
            'identifier'           => $payload['identifier'],
            'account_id'           => $payload['account_id'],
            'domain_ids'           => $payload['domain_ids'],
            'must_change_password' => $payload['must_change_password'],
        ];

        AuthContext::set($context);

        return null;
    }

    /**
     * @param list<string>|null $arguments
     */
    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {
        return null;
    }

    private function getAuthorizationHeader(IncomingRequest $request): string
    {
        $header = trim($request->getHeaderLine('Authorization'));
        if ($header !== '') {
            return $header;
        }

        foreach (['HTTP_AUTHORIZATION', 'REDIRECT_HTTP_AUTHORIZATION'] as $key) {
            if (! empty($_SERVER[$key])) {
                return trim((string) $_SERVER[$key]);
            }
        }

        if (function_exists('getallheaders')) {
            $headers = getallheaders();
            if (is_array($headers)) {
                foreach ($headers as $name => $value) {
                    if (strcasecmp((string) $name, 'Authorization') === 0) {
                        return trim((string) $value);
                    }
                }
            }
        }

        return '';
    }

    private function unauthorized(string $message): ResponseInterface
    {
        return service('response')
            ->setStatusCode(401)
            ->setJSON([
                'ok'      => false,
                'message' => $message,
            ]);
    }
}
