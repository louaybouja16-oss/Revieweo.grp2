<?php
namespace Src\Controllers;
require_once __DIR__ . '/../Models/User.php';
use Src\Models\User;

class AuthController {
    private $userModel;

    public function __construct($db) {
        $this->userModel = new User($db);
    }

    public function login() {
        $error = null;
        $success = (($_GET['status'] ?? '') === 'registered') ? "Compte créé ! Vous pouvez vous connecter." : null;

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $email    = trim($_POST['email'] ?? '');
            $password = $_POST['password'] ?? '';
            $user = $this->userModel->login($email, $password);
            if ($user) {
            
                session_regenerate_id(true);
                $_SESSION['user_id'] = $user['id'];
                $_SESSION['pseudo'] = $user['pseudo'];
                $_SESSION['role'] = $user['role'];
                header("Location: index.php?page=home"); exit;
            }
            $error = "Identifiants incorrects.";
        }

        $title = "Connexion";
        ob_start();
        require_once __DIR__ . '/../../template/user/login.php';
        $content = ob_get_clean();
        require_once __DIR__ . '/../../template/layout/layout.php';
    }

    public function logout() {
        $_SESSION = [];
        session_destroy();
        header("Location: index.php");
        exit;
    }

    public function register() {
        $error = null;

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $pseudo   = trim($_POST['pseudo'] ?? '');
            $email    = trim($_POST['email'] ?? '');
            $password = $_POST['password'] ?? '';

            $role = (isset($_POST['role']) && $_POST['role'] == '1') ? 1 : 0;

            if ($pseudo === '' || $email === '' || $password === '') {
                $error = "Tous les champs sont obligatoires.";
            } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                $error = "Adresse email invalide.";
            } elseif (strlen($password) < 8) {
                $error = "Le mot de passe doit faire au moins 8 caractères.";
            } else {
                try {
                    $ok = $this->userModel->register($pseudo, $email, $password, $role);
                } catch (\PDOException $e) {
                    $ok = false; 
                }

                if ($ok) {
                    header("Location: index.php?page=login&status=registered");
                    exit;
                }
                $error = "L'inscription a échoué (pseudo ou email déjà utilisé ?)";
            }
        }

        $title = "Inscription";
        ob_start();
        require_once __DIR__ . '/../../template/user/register.php';
        $content = ob_get_clean();
        require_once __DIR__ . '/../../template/layout/layout.php';
    }
}