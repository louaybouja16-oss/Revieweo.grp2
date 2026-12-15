<?php

session_start();
// Chargement des classes à la main (sans Composer)
require_once __DIR__ . '/../src/Core/Database.php';
require_once __DIR__ . '/../src/Core/Router/Router.php';

use Src\Core\Database;
use Src\Core\Router\Router;

// Connexion à la base (Database::getConnection() arrête le script si la connexion échoue)
$db = Database::getConnection();

// Le routeur choisit le bon contrôleur selon ?page=...
$router = new Router($db);
$router->run();
