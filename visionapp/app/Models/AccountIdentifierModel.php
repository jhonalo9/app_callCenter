<?php

namespace App\Models;

use CodeIgniter\Model;

class AccountIdentifierModel extends Model
{
    protected $DBGroup = 'viacomunicativa';

    protected $table            = 'account_identifiers';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;

    protected $allowedFields = [
        'account_id',
        'type',
        'value',
        'normalized_value',
        'is_primary',
        'created_at',
    ];

    protected $useTimestamps = false;
}
