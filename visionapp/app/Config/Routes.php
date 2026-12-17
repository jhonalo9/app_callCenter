<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */
$routes->get('/', 'Home::index');

$routes->get('clientes', 'PortalController::index');
$routes->get('clientes/panel', 'PortalController::panel');
$routes->get('descargar-apk', 'PortalController::downloadApk');

$routes->group('api', ['namespace' => 'App\Controllers\Api', 'filter' => 'cors'], static function (RouteCollection $routes): void {
    $routes->post('auth/login', 'AuthController::login');
    $routes->options('auth/login', 'AuthController::options');

    $routes->post('auth/change-password', 'AuthController::changePassword', ['filter' => 'auth.jwt']);
    $routes->options('auth/change-password', 'AuthController::options');

    $routes->get('domains', 'DomainController::index', ['filter' => 'auth.jwt']);
    $routes->get('me', 'MeController::index', ['filter' => 'auth.jwt']);

    $routes->post('cpanel/email-password', 'CpanelController::changeEmailPassword', ['filter' => 'auth.jwt']);
    $routes->post('cpanel/account-password', 'CpanelController::changeAccountPassword', ['filter' => 'auth.jwt']);
    $routes->post('cpanel/suspend', 'CpanelController::suspendSite', ['filter' => 'auth.jwt']);
    $routes->post('cpanel/unsuspend', 'CpanelController::unsuspendSite', ['filter' => 'auth.jwt']);

    $routes->options('cpanel/email-password', 'CpanelController::options');
    $routes->options('cpanel/account-password', 'CpanelController::options');
    $routes->options('cpanel/suspend', 'CpanelController::options');
    $routes->options('cpanel/unsuspend', 'CpanelController::options');

    $routes->options('domains', 'AuthController::options');
    $routes->options('me', 'AuthController::options');
});

$routes->group('admin', ['namespace' => 'App\Controllers\Admin'], static function (RouteCollection $routes): void {
    $routes->get('login', 'AuthController::login');
    $routes->post('login', 'AuthController::login', ['filter' => 'csrf']);
    $routes->post('logout', 'AuthController::logout', ['filter' => 'csrf']);

    $routes->group('', ['filter' => 'admin.auth'], static function (RouteCollection $routes): void {
        $routes->get('', 'DashboardController::index');
        $routes->get('clients/create', 'ClientsController::create');
        $routes->post('clients/create', 'ClientsController::create', ['filter' => 'csrf']);
        $routes->get('sites', 'SitesController::index');
        $routes->get('whm', 'WhmController::index');
        $routes->get('whm/create', 'WhmController::create');
        $routes->post('whm/create', 'WhmController::create', ['filter' => 'csrf']);
        $routes->get('whm/(:num)/edit', 'WhmController::edit/$1');
        $routes->post('whm/(:num)/edit', 'WhmController::edit/$1', ['filter' => 'csrf']);
        $routes->post('whm/(:num)/test', 'WhmController::test/$1', ['filter' => 'csrf']);
        $routes->post('whm/(:num)/delete', 'WhmController::delete/$1', ['filter' => 'csrf']);
        $routes->get('whm/(:num)/accounts', 'WhmController::accounts/$1');
        $routes->post('whm/(:num)/create-account', 'WhmController::createAccount/$1', ['filter' => 'csrf']);
        $routes->post('whm/(:num)/auto-link', 'WhmController::autoLink/$1', ['filter' => 'csrf']);
        $routes->post('whm/(:num)/accounts/(:segment)/link', 'WhmController::linkAccount/$1/$2', ['filter' => 'csrf']);
        $routes->post('whm/(:num)/accounts/(:segment)/suspend', 'WhmController::suspend/$1/$2', ['filter' => 'csrf']);
        $routes->post('whm/(:num)/accounts/(:segment)/unsuspend', 'WhmController::unsuspend/$1/$2', ['filter' => 'csrf']);
        $routes->post('whm/(:num)/accounts/(:segment)/password', 'WhmController::changePassword/$1/$2', ['filter' => 'csrf']);
        $routes->get('accounts', 'AccountsController::index');
        $routes->get('accounts/create', 'AccountsController::create');
        $routes->post('accounts/create', 'AccountsController::create', ['filter' => 'csrf']);
        $routes->get('accounts/(:num)/edit', 'AccountsController::edit/$1');
        $routes->post('accounts/(:num)/edit', 'AccountsController::edit/$1', ['filter' => 'csrf']);
        $routes->post('accounts/(:num)/reset-password', 'AccountsController::resetPassword/$1', ['filter' => 'csrf']);
        $routes->post('accounts/(:num)/delete', 'AccountsController::delete/$1', ['filter' => 'csrf']);

        $routes->get('accounts/(:num)/cpanel/create', 'CpanelController::create/$1');
        $routes->post('accounts/(:num)/cpanel/create', 'CpanelController::create/$1', ['filter' => 'csrf']);
        $routes->get('cpanel/(:num)/edit', 'CpanelController::edit/$1');
        $routes->post('cpanel/(:num)/edit', 'CpanelController::edit/$1', ['filter' => 'csrf']);
        $routes->post('cpanel/(:num)/test', 'CpanelController::test/$1', ['filter' => 'csrf']);
        $routes->post('cpanel/(:num)/sync', 'CpanelController::sync/$1', ['filter' => 'csrf']);
        $routes->post('cpanel/(:num)/delete', 'CpanelController::delete/$1', ['filter' => 'csrf']);
    });
});
