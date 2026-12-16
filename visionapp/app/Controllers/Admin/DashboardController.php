<?php

namespace App\Controllers\Admin;

use Config\Database;

class DashboardController extends BaseAdminController
{
    public function index(): string
    {
        $db = Database::connect('viacomunicativa');

        $sitesCount       = $db->table('sites')->countAllResults();
        $accountsCount    = $db->table('accounts')->countAllResults();
        $activeAccounts   = $db->table('accounts')->where('is_active', 1)->countAllResults();
        $pendingChange    = $db->table('accounts')->where('is_active', 1)->where('must_change_password', 1)->countAllResults();
        $unassignedSites  = $db->query(
            'SELECT COUNT(*) AS total FROM sites s WHERE NOT EXISTS (SELECT 1 FROM account_sites acs WHERE acs.site_id = s.id)'
        )->getRowArray();

        $recentAccounts = $db->table('accounts')
            ->select('id, display_name, is_active, must_change_password, last_login_at, created_at')
            ->orderBy('id', 'DESC')
            ->limit(6)
            ->get()
            ->getResultArray();

        return $this->render('admin/dashboard', [
            'sitesCount'      => (int) $sitesCount,
            'accountsCount'   => (int) $accountsCount,
            'activeAccounts'  => (int) $activeAccounts,
            'pendingChange'   => (int) $pendingChange,
            'unassignedSites' => (int) ($unassignedSites['total'] ?? 0),
            'recentAccounts'  => $recentAccounts,
        ], 'Inicio');
    }
}
