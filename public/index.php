<?php

session_start();
require_once __DIR__ . '/../src/Core/Database.php';
require_once __DIR__ . '/../src/Core/Router/Router.php';

use Src\Core\Database;
use Src\Core\Router\Router;

$db = Database::getConnection();

$router = new Router($db);
$router->run();
