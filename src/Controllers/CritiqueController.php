<?php
namespace Src\Controllers;

require_once __DIR__ . '/../Models/Critique.php';
require_once __DIR__ . '/../Models/Categorie.php';

use Src\Models\Critique;
use Src\Models\Categorie;

class CritiqueController {
    private $critiqueModel;
    private $db;

    public function __construct($db) {
        $this->db = $db;
        $this->critiqueModel = new Critique($db);
    }

    // Redirige vers la connexion si personne n'est connecté
    private function requireLogin() {
        if (!isset($_SESSION['user_id'])) {
            header("Location: index.php?page=login");
            exit;
        }
    }

    // Vrai si l'utilisateur connecté est l'auteur de la critique ou un admin
    private function canManage($critique) {
        return isset($_SESSION['user_id'])
            && ($_SESSION['user_id'] == $critique['id_user'] || $_SESSION['role'] == 2);
    }

    // Vérifie les données du formulaire, renvoie un message d'erreur ou null
    private function validate($titre, $contenu, $note, $categorie) {
        if ($titre === '' || $contenu === '' || $categorie <= 0) {
            return "Tous les champs sont obligatoires.";
        }
        if (!is_numeric($note) || $note < 0 || $note > 10) {
            return "La note doit être comprise entre 0 et 10.";
        }
        return null;
    }

    public function show($id) {
        $critique = $this->critiqueModel->findById($id);
        if (!$critique) { header("Location: index.php?page=home"); exit; }
        
        $title = $critique['titre'];
        ob_start();
        require_once __DIR__ . '/../../template/critique/detail.php';
        $content = ob_get_clean();
        
        require_once __DIR__ . '/../../template/layout/layout.php';
    }

    public function home() {
        $search = trim($_GET['search'] ?? '');
        $categorieActive = (int)($_GET['categorie'] ?? 0);
        $critiques = $this->critiqueModel->findAll($search ?: null, $categorieActive ?: null);

        // Liste des catégories pour la barre de filtre
        $catModel = new Categorie($this->db);
        $categories = $catModel->getAll();

        if (isset($_GET['ajax'])) {
            require_once __DIR__ . '/../../template/home/listing.php';
            exit;
        }

        $title = "Accueil";
        ob_start();
        require_once __DIR__ . '/../../template/home/listing.php';
        $content = ob_get_clean();
        require_once __DIR__ . '/../../template/layout/layout.php';
    }

    public function add() {
        if (!isset($_SESSION['role']) || $_SESSION['role'] < 1) {
            header("Location: index.php?page=login"); exit;
        }

        $error = null;

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $titre     = trim($_POST['titre'] ?? '');
            $contenu   = trim($_POST['contenu'] ?? '');
            $note      = $_POST['note'] ?? '';
            $categorie = (int)($_POST['id_categorie'] ?? 0);

            $error = $this->validate($titre, $contenu, $note, $categorie);
            if ($error === null) {
                $this->critiqueModel->save($titre, $contenu, (int)$note, $_SESSION['user_id'], $categorie);
                header("Location: index.php?page=home"); exit;
            }
        }

        $catModel = new Categorie($this->db);
        $categories = $catModel->getAll();
        $title = "Rédiger une critique";
        
        ob_start();
        require_once __DIR__ . '/../../template/critique/form.php';
        $content = ob_get_clean();
        require_once __DIR__ . '/../../template/layout/layout.php';
    }

    public function edit($id, $error = null) {
        $this->requireLogin();
        $critique = $this->critiqueModel->findById($id);

        if (!$critique || !$this->canManage($critique)) {
            header('Location: index.php?page=home');
            exit;
        }

        $catModel = new Categorie($this->db);
        $categories = $catModel->getAll();

        $title = "Modifier : " . $critique['titre'];

        ob_start();
        // $critique, $categories et $error sont disponibles dans edit_form.php
        require_once __DIR__ . '/../../template/critique/edit_form.php';
        $content = ob_get_clean();

        require_once __DIR__ . '/../../template/layout/layout.php';
    }

    public function update() {
        $this->requireLogin();

        if ($_SERVER['REQUEST_METHOD'] === 'POST') {
            $id        = (int)($_POST['id'] ?? 0);
            $titre     = trim($_POST['titre'] ?? '');
            $note      = $_POST['note'] ?? '';
            $contenu   = trim($_POST['contenu'] ?? '');
            $categorie = (int)($_POST['id_categorie'] ?? 0);

            $critique = $this->critiqueModel->findById($id);
            if ($critique && $this->canManage($critique)) {
                $error = $this->validate($titre, $contenu, $note, $categorie);
                if ($error !== null) {
                    // On réaffiche le formulaire avec le message d'erreur
                    $this->edit($id, $error);
                    return;
                }
                $this->critiqueModel->update($id, $titre, $contenu, (int)$note, $categorie);
            }
        }

        header('Location: index.php?page=home');
        exit;
    }

    public function delete() {
        $this->requireLogin();

        $id = (int)($_GET['id'] ?? 0);
        $critique = $this->critiqueModel->findById($id);

        if ($critique && $this->canManage($critique)) {
            $this->critiqueModel->delete($id);
        }

        header('Location: index.php?page=home');
        exit;
    }
}