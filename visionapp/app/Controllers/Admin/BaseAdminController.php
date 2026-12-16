<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;

abstract class BaseAdminController extends BaseController
{
    /**
     * @param array<string, mixed> $data
     */
    protected function render(string $view, array $data = [], string $title = 'Panel'): string
    {
        helper('form');

        $data['title']      = $title;
        $data['adminName']  = (string) (session()->get('admin_name') ?? 'Administrador');
        $data['adminEmail'] = (string) (session()->get('admin_email') ?? '');
        $data['content']    = view($view, $data);

        return view('admin/layout', $data);
    }
}
