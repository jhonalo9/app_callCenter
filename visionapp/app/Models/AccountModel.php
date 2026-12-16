<?php

namespace App\Models;

use CodeIgniter\Model;

class AccountModel extends Model
{
    protected $DBGroup = 'viacomunicativa';

    protected $table            = 'accounts';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;

    protected $allowedFields = [
        'display_name',
        'password_hash',
        'is_active',
        'must_change_password',
        'failed_attempts',
        'locked_until',
        'last_login_at',
        'created_at',
        'updated_at',
    ];

    protected $useTimestamps = false;
}
