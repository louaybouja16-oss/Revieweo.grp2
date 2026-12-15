-- Création de la base de données
CREATE DATABASE IF NOT EXISTS revieweo DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE revieweo;

-- Supprimer les anciennes tables (pour pouvoir réimporter le fichier)
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS like_critique;
DROP TABLE IF EXISTS critique_categorie;
DROP TABLE IF EXISTS critique;
DROP TABLE IF EXISTS categorie;
DROP TABLE IF EXISTS user;
SET FOREIGN_KEY_CHECKS = 1;

-- Table user
CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pseudo VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_pseudo (pseudo),
    INDEX idx_email (email),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table categorie
CREATE TABLE IF NOT EXISTS categorie (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_nom (nom)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table critique
CREATE TABLE IF NOT EXISTS critique (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(200) NOT NULL,
    contenu TEXT NOT NULL,
    note INT NOT NULL CHECK (note >= 0 AND note <= 10),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_modification TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    id_user INT NOT NULL,
    is_pinned BOOLEAN DEFAULT FALSE,
    is_deleted BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_user) REFERENCES user(id) ON DELETE CASCADE,
    INDEX idx_date_creation (date_creation),
    INDEX idx_id_user (id_user),
    INDEX idx_is_pinned (is_pinned),
    INDEX idx_is_deleted (is_deleted)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table critique_categorie (relation Many-to-Many)
CREATE TABLE IF NOT EXISTS critique_categorie (
    id_critique INT NOT NULL,
    id_categorie INT NOT NULL,
    PRIMARY KEY (id_critique, id_categorie),
    FOREIGN KEY (id_critique) REFERENCES critique(id) ON DELETE CASCADE,
    FOREIGN KEY (id_categorie) REFERENCES categorie(id) ON DELETE CASCADE,
    INDEX idx_id_categorie (id_categorie)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table Like (relation Many-to-Many avec unique constraint)
CREATE TABLE IF NOT EXISTS like_critique (
    id_user INT NOT NULL,
    id_critique INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_user, id_critique),
    FOREIGN KEY (id_user) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (id_critique) REFERENCES critique(id) ON DELETE CASCADE,
    INDEX idx_id_critique (id_critique)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- Données de test
-- Comptes : ismail (role 0 = utilisateur) et GameCritic (role 1 = critique)
-- =====================================================

-- Utilisateurs
INSERT INTO `user` (`id`, `pseudo`, `email`, `password`, `role`, `created_at`, `updated_at`) VALUES
(1, 'ismail', 'ismail@ismail.com', '$2y$12$kAx9Wx3axiBLPtRwMeUpbevvM0wLZIOT80ZW2FSrtCj8UrkVvUf/C', 0, '2026-12-15 10:47:25', '2026-12-15 10:48:17'),
(4, 'GameCritic', 'gamecritic@revieweo.test', '$2y$12$bBoXYe.CnzJqG5VImZYTx.RsRxvqIz9FUCI/u9TifVMyflTLMJDfi', 1, '2026-12-15 10:51:31', '2026-12-15 10:51:31');

-- Catégories
INSERT INTO `categorie` (`id`, `nom`, `created_at`) VALUES
(1, 'Action / Aventure', '2026-12-15 10:43:29'),
(2, 'FPS / TPS', '2026-12-15 10:43:29'),
(3, 'RPG / JRPG', '2026-12-15 10:43:29'),
(4, 'Survival-Horror', '2026-12-15 10:43:29'),
(5, 'Plateforme', '2026-12-15 10:43:29'),
(6, 'Simulation', '2026-12-15 10:43:29'),
(7, 'Stratégie / RTS', '2026-12-15 10:43:29'),
(8, 'Sport / Course', '2026-12-15 10:43:29'),
(9, 'Combat / Versus Fighting', '2026-12-15 10:43:29'),
(10, 'Indépendant', '2026-12-15 10:43:29'),
(11, 'MMORPG', '2026-12-15 10:43:29'),
(12, 'Roguelike / Lite', '2026-12-15 10:43:29'),
(13, 'Visual Novel', '2026-12-15 10:43:29'),
(14, 'Battle Royale', '2026-12-15 10:43:29');

-- Critiques
INSERT INTO `critique` (`id`, `titre`, `contenu`, `note`, `date_creation`, `date_modification`, `id_user`, `is_pinned`, `is_deleted`) VALUES
(2, 'The Legend of Zelda: Breath of the Wild', 'Un monde ouvert d\'une liberté rare : chaque montagne se grimpe, chaque problème a plusieurs solutions. La physique et la chimie du jeu donnent envie d\'expérimenter sans arrêt.', 10, '2026-12-15 10:52:05', '2026-12-15 10:52:05', 4, 0, 0),
(3, 'God of War (2018)', 'Kratos change de ton et devient un père maladroit. Le plan-séquence unique, les combats à la hache Léviathan et la mythologie nordique en font une aventure marquante.', 9, '2026-12-15 10:52:05', '2026-12-15 10:52:05', 4, 0, 0),
(4, 'Red Dead Redemption 2', 'Un western d\'une précision folle. Le rythme est lent mais l\'histoire d\'Arthur Morgan et le monde vivant qui l\'entoure restent en mémoire longtemps après le générique.', 10, '2026-12-15 10:52:05', '2026-12-15 10:52:05', 4, 0, 0),
(5, 'Call of Duty 4: Modern Warfare', 'La campagne a révolutionné le FPS militaire et le multijoueur avec ses niveaux et ses atouts a défini le genre pour dix ans.', 9, '2026-12-15 10:52:05', '2026-12-15 10:52:05', 4, 0, 0),
(6, 'Halo 3', 'Des combats nerveux, des véhicules fun et une coop excellente. La conclusion de la trilogie du Master Chief reste une référence sur console.', 9, '2026-12-15 10:52:05', '2026-12-15 10:52:05', 4, 0, 0),
(7, 'Counter-Strike 2', 'Le shooter compétitif par excellence : précision, stratégie et communication. Difficile à maîtriser mais chaque round gagné est une vraie victoire.', 8, '2026-12-15 10:52:05', '2026-12-15 10:52:05', 4, 0, 0),
(8, 'The Witcher 3: Wild Hunt', 'Des quêtes secondaires écrites comme des quêtes principales et un Geralt charismatique. Les extensions Hearts of Stone et Blood and Wine sont aussi excellentes.', 10, '2026-12-15 10:52:05', '2026-12-15 10:52:05', 4, 0, 0),
(9, 'Final Fantasy VII', 'Un classique du JRPG : Cloud, Sephiroth et Midgar ont marqué une génération. Le système de matéria reste simple et très plaisant.', 9, '2026-12-15 10:52:06', '2026-12-15 10:52:06', 4, 0, 0),
(10, 'Elden Ring', 'La formule Souls dans un monde ouvert immense. Les boss sont exigeants mais l\'exploration récompense toujours la curiosité.', 9, '2026-12-15 10:52:06', '2026-12-15 10:52:06', 4, 0, 0),
(11, 'Resident Evil 4', 'Le jeu qui a modernisé la série avec sa caméra à l\'épaule. Tension, action et gestion des munitions parfaitement dosées, encore plus dans le remake.', 9, '2026-12-15 10:52:06', '2026-12-15 10:52:06', 4, 0, 0),
(12, 'Silent Hill 2', 'Une ambiance pesante et une histoire psychologique bouleversante. Ici la peur vient du brouillard et du silence plus que des monstres.', 9, '2026-12-15 10:52:06', '2026-12-15 10:52:06', 4, 0, 0),
(13, 'Dead Space', 'Le démembrement stratégique des nécromorphes et l\'interface intégrée au scaphandre rendent l\'Ishimura terriblement oppressant.', 8, '2026-12-15 10:52:06', '2026-12-15 10:52:06', 4, 0, 0),
(14, 'Super Mario Odyssey', 'Cappy permet de contrôler presque tout et chaque royaume regorge de lunes cachées. Un concentré de bonne humeur et d\'inventivité.', 9, '2026-12-15 10:52:06', '2026-12-15 10:52:06', 4, 0, 0),
(15, 'Celeste', 'Une plateforme précise et exigeante qui raconte en même temps une belle histoire sur l\'anxiété. Les options d\'assistance le rendent accessible à tous.', 9, '2026-12-15 10:52:06', '2026-12-15 10:52:06', 4, 0, 0),
(16, 'Rayman Legends', 'Des niveaux musicaux géniaux, une direction artistique superbe et une coop très fun à quatre joueurs.', 8, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(17, 'Les Sims 4', 'Créer sa famille, construire sa maison et regarder la vie suivre son cours : le bac à sable de vie le plus connu, même si les extensions coûtent cher.', 7, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(18, 'Stardew Valley', 'Cultiver, pêcher, se faire des amis au village : une ferme relaxante où on dit toujours « encore une journée » avant de dormir.', 9, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(19, 'Microsoft Flight Simulator', 'Survoler sa propre maison avec des données satellites est bluffant. Une simulation très réaliste qui demande une bonne configuration.', 8, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(20, 'StarCraft II', 'Trois races très différentes et parfaitement équilibrées. La référence du RTS compétitif, avec une campagne solo bien racontée.', 9, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(21, 'Age of Empires II: Definitive Edition', 'Le classique remis à neuf : des dizaines de civilisations, des campagnes historiques et des parties multijoueur toujours aussi prenantes.', 9, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(22, 'Civilization VI', 'Le fameux « encore un tour ». Bâtir un empire de l\'âge de pierre jusqu\'à l\'espace reste addictif, malgré une IA parfois étrange.', 8, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(23, 'Rocket League', 'Du foot avec des voitures : le concept est simple, mais le niveau de maîtrise possible avec les aériens est impressionnant.', 8, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(24, 'Mario Kart 8 Deluxe', 'Le jeu de course parfait entre amis. Les circuits sont nombreux et variés, et les carapaces bleues créent toujours des moments mémorables.', 9, '2026-12-15 10:52:07', '2026-12-15 10:52:07', 4, 0, 0),
(25, 'EA Sports FC 24', 'Les sensations de match sont bonnes et le mode Carrière reste solide, mais Ultimate Team pousse beaucoup aux achats.', 6, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(26, 'Street Fighter 6', 'Les contrôles modernes ouvrent le jeu aux débutants sans brider les experts. Le mode World Tour est une bonne surprise.', 9, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(27, 'Tekken 8', 'Un système de combat agressif et spectaculaire, avec un roster riche. Exigeant à apprendre mais très gratifiant.', 8, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(28, 'Super Smash Bros. Ultimate', 'Tous les personnages de l\'histoire de Smash réunis. Aussi fun en soirée qu\'en compétition sérieuse.', 9, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(29, 'Hollow Knight', 'Un metroidvania immense et mystérieux pour un petit prix. Le monde de Hallownest est magnifique et les combats sont très précis.', 10, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(30, 'Undertale', 'Un RPG où on peut épargner tous les ennemis. Humour, émotion et une bande-son culte pour un jeu fait presque par une seule personne.', 9, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(31, 'Cuphead', 'Le style dessin animé des années 30 est sublime. Les combats de boss sont très durs, mais on recommence toujours avec le sourire.', 8, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(32, 'World of Warcraft', 'Le MMORPG qui a tout défini. Les raids en groupe et l\'univers d\'Azeroth restent passionnants, même après tant d\'années.', 8, '2026-12-15 10:52:08', '2026-12-15 10:52:08', 4, 0, 0),
(33, 'Final Fantasy XIV', 'Une histoire principale parmi les meilleures de la série et une communauté accueillante. Le scénario s\'améliore à chaque extension.', 9, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(34, 'Hades', 'Chaque mort fait avancer l\'histoire. Les combats sont nerveux, les dieux sont charismatiques et la progression est parfaitement équilibrée.', 10, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(35, 'The Binding of Isaac: Rebirth', 'Des centaines d\'objets qui se combinent de manière folle : aucune partie ne ressemble à une autre.', 8, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(36, 'Dead Cells', 'Un roguelite à la maniabilité exemplaire. On choisit ses armes et ses chemins, et on progresse un peu plus à chaque essai.', 8, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(37, 'Doki Doki Literature Club', 'Derrière son apparence de club de lecture mignon se cache une expérience troublante qui joue avec les codes du genre. À découvrir sans spoiler.', 8, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(38, 'Steins;Gate', 'Une histoire de voyage dans le temps très bien construite. Le début est lent, mais la deuxième moitié est captivante.', 9, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(39, 'Phoenix Wright: Ace Attorney', 'Des procès absurdes et des « Objection ! » mémorables. Chercher les contradictions dans les témoignages est très satisfaisant.', 8, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(40, 'Fortnite', 'Le battle royale le plus populaire, avec la construction et des saisons qui changent sans arrêt la carte. Le mode Zéro Construction est aussi très bon.', 8, '2026-12-15 10:52:09', '2026-12-15 10:52:09', 4, 0, 0),
(41, 'Apex Legends', 'Des légendes avec des capacités uniques, un système de ping génial et des déplacements très fluides.', 8, '2026-12-15 10:52:10', '2026-12-15 10:52:10', 4, 0, 0),
(42, 'PUBG: Battlegrounds', 'Le jeu qui a popularisé le genre. Plus réaliste et tactique que ses concurrents, avec une vraie tension en fin de partie.', 7, '2026-12-15 10:52:10', '2026-12-15 10:52:10', 4, 0, 0);

-- Liens critique <-> catégorie
INSERT INTO `critique_categorie` (`id_critique`, `id_categorie`) VALUES
(2, 1),
(3, 1),
(4, 1),
(5, 2),
(6, 2),
(7, 2),
(8, 3),
(9, 3),
(10, 3),
(11, 4),
(12, 4),
(13, 4),
(14, 5),
(15, 5),
(16, 5),
(17, 6),
(18, 6),
(19, 6),
(20, 7),
(21, 7),
(22, 7),
(23, 8),
(24, 8),
(25, 8),
(26, 9),
(27, 9),
(28, 9),
(29, 10),
(30, 10),
(31, 10),
(32, 11),
(33, 11),
(34, 12),
(35, 12),
(36, 12),
(37, 13),
(38, 13),
(39, 13),
(40, 14),
(41, 14),
(42, 14);

-- Likes
INSERT INTO `like_critique` (`id_user`, `id_critique`, `created_at`) VALUES
(4, 41, '2026-12-15 10:53:07');
