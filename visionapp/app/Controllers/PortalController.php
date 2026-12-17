<?php

namespace App\Controllers;

use CodeIgniter\HTTP\ResponseInterface;

class PortalController extends BaseController
{
    public function index(): string
    {
        return view('portal/layout', [
            'title'   => 'Acceso de clientes',
            'content' => view('portal/login'),
        ]);
    }

    public function panel(): string
    {
        return view('portal/layout', [
            'title'   => 'Portal de clientes',
            'content' => view('portal/panel'),
        ]);
    }

    public function downloadApk(): ResponseInterface
    {
        $path = FCPATH . 'downloads' . DIRECTORY_SEPARATOR . 'ViaComunicativa.apk';

        if (! is_file($path)) {
            return $this->response
                ->setStatusCode(404)
                ->setBody('El APK de ViaComunicativa no está disponible por el momento.');
        }

        return $this->response->download($path, null)->setFileName('ViaComunicativa.apk');
    }
}
