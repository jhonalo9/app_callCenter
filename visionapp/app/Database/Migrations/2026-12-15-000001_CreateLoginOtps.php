<?php

namespace App\Database\Migrations;

use CodeIgniter\Database\Migration;

class CreateLoginOtps extends Migration
{
    public function up(): void
    {
        $this->forge->addField([
            'id' => [
                'type'           => 'BIGINT',
                'constraint'     => 20,
                'unsigned'       => true,
                'auto_increment' => true,
            ],
            'identifier' => [
                'type'       => 'VARCHAR',
                'constraint' => 190,
            ],
            'code_hash' => [
                'type'       => 'VARCHAR',
                'constraint' => 255,
            ],
            'channel' => [
                'type'       => 'VARCHAR',
                'constraint' => 20,
                'default'    => 'email',
            ],
            'destination' => [
                'type'       => 'VARCHAR',
                'constraint' => 190,
            ],
            'domain_ids' => [
                'type' => 'TEXT',
                'null' => true,
            ],
            'attempts' => [
                'type'     => 'INT',
                'constraint' => 10,
                'unsigned' => true,
                'default'  => 0,
            ],
            'expires_at' => [
                'type' => 'DATETIME',
            ],
            'used_at' => [
                'type' => 'DATETIME',
                'null' => true,
            ],
            'created_at' => [
                'type' => 'DATETIME',
                'null' => true,
            ],
        ]);

        $this->forge->addKey('id', true);
        $this->forge->addKey('identifier');
        $this->forge->addKey('expires_at');
        $this->forge->createTable('login_otps', true);
    }

    public function down(): void
    {
        $this->forge->dropTable('login_otps', true);
    }
}
