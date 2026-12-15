<?php
namespace Src\Controllers;

require_once __DIR__ . '/../Models/Like.php';

use Src\Models\Like;

class LikeController {
    private $db;
    private $likeModel;

    public function __construct($db) {
        $this->db = $db;
        $this->likeModel = new Like($db);
    }

    public function toggle() {
        // Cette page répond toujours en JSON (elle est appelée en AJAX par fetch)
        header('Content-Type: application/json');

        // Pas de redirection ici : le JS lit ce message et envoie vers la page de connexion
        if (!isset($_SESSION['user_id'])) {
            echo json_encode(['status' => 'error', 'message' => 'Not logged in']);
            exit;
        }

        // On accepte POST ou GET pour être flexible
        $id_critique = (int)($_POST['id_critique'] ?? $_GET['id'] ?? 0);
        $id_user = $_SESSION['user_id'];

        if ($id_critique <= 0) {
            echo json_encode(['status' => 'error', 'message' => 'Critique invalide']);
            exit;
        }

        $this->likeModel->toggle($id_user, $id_critique);

        // On récupère le nouveau compte
        $count = (int)$this->likeModel->countByCritique($id_critique);
        $isLiked = $this->likeModel->isLikedByUser($id_user, $id_critique);

        // Réponse JSON pour le JS
        echo json_encode([
            'status' => 'success',
            'new_count' => $count,
            'is_liked' => $isLiked
        ]);
        exit;
    }
}