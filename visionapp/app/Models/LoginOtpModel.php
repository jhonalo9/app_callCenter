<?php

namespace App\Models;

use CodeIgniter\Model;

class LoginOtpModel extends Model
{
    protected $DBGroup = 'viacomunicativa';

    protected $table            = 'login_otps';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;

    protected $allowedFields = [
        'identifier',
        'code_hash',
        'channel',
        'destination',
        'domain_ids',
        'attempts',
        'expires_at',
        'used_at',
        'created_at',
    ];

    protected $useTimestamps = false;
}
