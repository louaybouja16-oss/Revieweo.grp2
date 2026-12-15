<!DOCTYPE html>
<html lang="fr" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Revieweo - <?= htmlspecialchars($title ?? 'Accueil') ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <!-- Polices du thème -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@600;800&family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <!-- Notre thème (après Bootstrap pour pouvoir le modifier) -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-light mb-4 shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="index.php?page=home"><i class="fa-solid fa-gamepad me-2" style="color: var(--rv-cyan);"></i>REVIEWEO</a>

            <!-- Bouton "hamburger" pour afficher le menu sur mobile -->
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Menu">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <?php if (isset($_SESSION['user_id'])): ?>
                        
                        <?php if ($_SESSION['role'] == 2): ?>
                            <li class="nav-item me-2">
                                <a class="btn btn-danger btn-sm" href="index.php?page=admin">
                                    <i class="fa-solid fa-gauge"></i> Admin
                                </a>
                            </li>
                        <?php endif; ?>

                        <?php if ($_SESSION['role'] >= 1): ?>
                            <li class="nav-item me-3">
                                <a class="btn btn-outline-warning btn-sm" href="index.php?page=add-critique">+ Publier</a>
                            </li>
                        <?php endif; ?>
                        
                        <li class="nav-item"><span class="nav-link"><strong><?= htmlspecialchars($_SESSION['pseudo']) ?></strong></span></li>
                        <li class="nav-item"><a class="btn btn-danger btn-sm ms-2" href="index.php?page=logout">Quitter</a></li>
                    
                    <?php else: ?>
                        <li class="nav-item"><a class="nav-link" href="index.php?page=login">Connexion</a></li>
                        <li class="nav-item"><a class="btn btn-outline-warning btn-sm ms-2" href="index.php?page=register">Inscription</a></li>
                    <?php endif; ?>
                </ul>
            </div>
        </div>
    </nav>

    <main class="container">
        <?= $content ?>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>