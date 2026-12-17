<?php

namespace App\Controllers\Api;

use App\Controllers\BaseController;
use App\Libraries\AuthContext;
use App\Libraries\ClientResolver;
use CodeIgniter\HTTP\ResponseInterface;

class MeController extends BaseController
{
    public function index(): ResponseInterface
    {
        $auth = AuthContext::get();

        if ($auth === null) {
            return $this->response->setStatusCode(401)->setJSON([
                'ok'      => false,
                'message' => 'No autenticado.',
            ]);
        }

        $domainIds = array_values(array_unique(array_filter(array_map(
            static fn ($domain) => strtolower(trim((string) $domain)),
            $auth['domain_ids']
        ))));

        $name = $domainIds !== [] ? (new ClientResolver())->getClientName($domainIds) : null;

        if ($name === null || $name === '') {
            $name = $domainIds[0] ?? $auth['email'];
        }

        return $this->response->setJSON([
            'ok'                   => true,
            'email'                => $auth['email'],
            'domains_count'        => count($auth['domain_ids']),
            'name'                 => $name,
            'must_change_password' => AuthContext::mustChangePassword(),
        ]);
    }
}
