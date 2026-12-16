<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */
$routes->get('/', 'Home::index');

$routes->group('api', ['namespace' => 'App\Controllers\Api', 'filter' => 'cors'], static function (RouteCollection $routes): void {
    $routes->post('auth/request-otp', 'AuthController::requestOtp');
    $routes->post('auth/verify-otp', 'AuthController::verifyOtp');

    $routes->options('auth/request-otp', 'AuthController::options');
    $routes->options('auth/verify-otp', 'AuthController::options');

    $routes->get('domains', 'DomainController::index', ['filter' => 'auth.jwt']);
    $routes->get('me', 'MeController::index', ['filter' => 'auth.jwt']);

    $routes->options('domains', 'AuthController::options');
    $routes->options('me', 'AuthController::options');
});
