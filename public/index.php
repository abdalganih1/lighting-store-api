<?php

ini_set('extension', 'pdo_mysql');
ini_set('extension', 'pdo_sqlite');

use Illuminate\Foundation\Application;
use Illuminate\Http\Request;

define('LARAVEL_START', microtime(true));

// Determine if the application is in maintenance mode...
if (file_exists($maintenance = __DIR__.'/../storage/framework/maintenance.php')) {
    require $maintenance;
}

// Register the Composer autoloader...
require __DIR__.'/../vendor/autoload.php';

// Bootstrap Laravel and handle the request...
/** @var Application $app */
$app = require_once __DIR__.'/../bootstrap/app.php';

$app->handleRequest(Request::capture());
file_put_contents(__DIR__.'/../storage/logs/laravel.log', $_SERVER['REQUEST_URI'] . PHP_EOL, FILE_APPEND);
