<?php

namespace App\Models;

use CodeIgniter\Model;

class AccountSiteModel extends Model
{
    protected $DBGroup = 'viacomunicativa';

    protected $table            = 'account_sites';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;

    protected $allowedFields = [
        'account_id',
        'site_id',
        'created_at',
    ];

    protected $useTimestamps = false;
}
