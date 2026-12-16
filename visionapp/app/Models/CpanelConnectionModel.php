<?php

namespace App\Models;

use CodeIgniter\Model;

class CpanelConnectionModel extends Model
{
    protected $DBGroup = 'viacomunicativa';

    protected $table            = 'cpanel_connections';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;

    protected $allowedFields = [
        'account_id',
        'label',
        'host',
        'port',
        'username',
        'token_encrypted',
        'verify_ssl',
        'is_active',
        'last_status',
        'last_error',
        'last_checked_at',
        'last_synced_at',
        'snapshot_json',
        'created_at',
        'updated_at',
    ];

    protected $useTimestamps = false;
}
