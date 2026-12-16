<?php

namespace App\Controllers\Admin;

use Config\Database;

class SitesController extends BaseAdminController
{
    public function index(): string
    {
        $db = Database::connect('viacomunicativa');
        $q  = trim((string) ($this->request->getGet('q') ?? ''));

        $builder = $db->table('sites')
            ->select('id, domain_key, domain_name, client_name, status, online, phone, update_phone, contact_email, emails, corporate_emails, expiration_date, last_contact_at')
            ->orderBy('domain_key', 'ASC');

        if ($q !== '') {
            $builder->groupStart()
                ->like('domain_name', $q)
                ->orLike('client_name', $q)
                ->orLike('phone', $q)
                ->orLike('update_phone', $q)
                ->orLike('contact_email', $q)
                ->orLike('emails', $q)
                ->orLike('corporate_emails', $q)
                ->groupEnd();
        }

        $sites = $builder->get()->getResultArray();

        $links = $db->query(
            'SELECT acs.site_id, a.id AS account_id, a.display_name, a.is_active
             FROM account_sites acs
             INNER JOIN accounts a ON a.id = acs.account_id'
        )->getResultArray();

        $accountsBySite = [];
        foreach ($links as $link) {
            $accountsBySite[(int) $link['site_id']][] = $link;
        }

        return $this->render('admin/sites/index', [
            'sites'          => $sites,
            'accountsBySite' => $accountsBySite,
            'q'              => $q,
        ], 'Sitios');
    }
}
