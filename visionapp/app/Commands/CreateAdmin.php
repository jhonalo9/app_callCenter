<?php

namespace App\Commands;

use App\Models\AdminUserModel;
use CodeIgniter\CLI\BaseCommand;
use CodeIgniter\CLI\CLI;

class CreateAdmin extends BaseCommand
{
    protected $group       = 'Auth';
    protected $name        = 'admin:create';
    protected $description = 'Crea o actualiza un administrador del panel web.';
    protected $usage       = 'admin:create <email> <password> [name]';
    protected $arguments   = [
        'email'    => 'Correo del administrador',
        'password' => 'Contraseña (mínimo 8 caracteres)',
        'name'     => 'Nombre visible (opcional)',
    ];

    public function run(array $params)
    {
        $email    = strtolower(trim((string) ($params[0] ?? '')));
        $password = (string) ($params[1] ?? '');
        $name     = trim((string) ($params[2] ?? 'Administrador'));

        if ($email === '' || filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
            CLI::error('Debes indicar un correo válido como primer argumento.');
            CLI::write('Uso: php spark admin:create admin@viacomunicativa.com "ClaveSegura123"');

            return EXIT_ERROR;
        }

        if (strlen($password) < 8) {
            CLI::error('La contraseña debe tener al menos 8 caracteres.');

            return EXIT_ERROR;
        }

        if ($name === '') {
            $name = 'Administrador';
        }

        $model   = new AdminUserModel();
        $existing = $model->where('email', $email)->first();
        $now     = date('Y-m-d H:i:s');

        if ($existing !== null) {
            $model->update($existing['id'], [
                'name'          => $name,
                'password_hash' => password_hash($password, PASSWORD_DEFAULT),
                'is_active'     => 1,
                'updated_at'    => $now,
            ]);
            CLI::write("Administrador actualizado: {$email}", 'green');

            return EXIT_SUCCESS;
        }

        $model->insert([
            'name'          => $name,
            'email'         => $email,
            'password_hash' => password_hash($password, PASSWORD_DEFAULT),
            'is_active'     => 1,
            'created_at'    => $now,
            'updated_at'    => $now,
        ]);

        CLI::write("Administrador creado: {$email}", 'green');

        return EXIT_SUCCESS;
    }
}
