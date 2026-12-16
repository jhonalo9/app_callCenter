<?php

namespace App\Models;

use CodeIgniter\Model;

class CpanelConnectionSiteModel extends Model
{
    protected $DBGroup = 'viacomunicativa';

    protected $table            = 'cpanel_connection_sites';
    protected $primaryKey       = 'id';
    protected $useAutoIncrement = true;
    protected $returnType       = 'array';
    protected $useSoftDeletes   = false;
    protected $protectFields    = true;

    protected $allowedFields = [
        'connection_id',
        'site_id',
        'created_at',
    ];

    protected $useTimestamps = false;
}
