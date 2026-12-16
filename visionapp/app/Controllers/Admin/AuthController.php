<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;
use App\Models\AdminUserModel;
use CodeIgniter\HTTP\ResponseInterface;

class AuthController extends BaseController
{
    public function login(): string|ResponseInterface
    {
        helper('form');

        if (session()->get('admin_id') !== null) {
            return redirect()->to('/admin');
        }

        if ($this->request->getMethod() === 'POST') {
            $email    = strtolower(trim((string) $this->request->getPost('email')));
            $password = (string) $this->request->getPost('password');

            if ($email === '' || $password === '') {
                return view('admin/login', ['error' => 'Debes indicar correo y contraseña.']);
            }

            $model = new AdminUserModel();
            $admin = $model->where('email', $email)->first();

            if ($admin === null || ! (bool) $admin['is_active'] || ! password_verify($password, (string) $admin['password_hash'])) {
                return view('admin/login', ['error' => 'Credenciales incorrectas.']);
            }

            $model->update($admin['id'], [
                'last_login_at' => date('Y-m-d H:i:s'),
                'updated_at'    => date('Y-m-d H:i:s'),
            ]);

            session()->regenerate(true);
            session()->set([
                'admin_id'    => (int) $admin['id'],
                'admin_name'  => (string) $admin['name'],
                'admin_email' => (string) $admin['email'],
            ]);

            return redirect()->to('/admin');
        }

        return view('admin/login', ['error' => null]);
    }

    public function logout(): ResponseInterface
    {
        session()->destroy();

        return redirect()->to('/admin/login');
    }
}
