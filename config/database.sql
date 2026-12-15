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
-- Données de départ
-- Les utilisateurs sont créés depuis le site (page Inscription).
-- Seul le compte "GameCritic" est créé ici : c'est l'auteur
-- des critiques de départ (une critique doit avoir un auteur).
-- =====================================================

-- Auteur des critiques de départ
INSERT INTO user (id, pseudo, email, password, role) VALUES
(1, 'GameCritic', 'gamecritic@revieweo.test', '$2y$12$bBoXYe.CnzJqG5VImZYTx.RsRxvqIz9FUCI/u9TifVMyflTLMJDfi', 1);

-- Catégories
INSERT INTO categorie (id, nom) VALUES
(1, 'Action / Aventure'),
(2, 'FPS / TPS'),
(3, 'RPG / JRPG'),
(4, 'Survival-Horror'),
(5, 'Plateforme'),
(6, 'Simulation'),
(7, 'Stratégie / RTS'),
(8, 'Sport / Course'),
(9, 'Combat / Versus Fighting'),
(10, 'Indépendant'),
(11, 'MMORPG'),
(12, 'Roguelike / Lite'),
(13, 'Visual Novel'),
(14, 'Battle Royale');

-- Critiques de départ (jeux vidéo)
INSERT INTO critique (id, titre, contenu, note, id_user) VALUES
(1, 'The Legend of Zelda: Breath of the Wild', 'Un monde ouvert d\'une liberté rare : chaque montagne se grimpe, chaque problème a plusieurs solutions. La physique et la chimie du jeu donnent envie d\'expérimenter sans arrêt.', 10, 1),
(2, 'God of War (2018)', 'Kratos change de ton et devient un père maladroit. Le plan-séquence unique, les combats à la hache Léviathan et la mythologie nordique en font une aventure marquante.', 9, 1),
(3, 'Red Dead Redemption 2', 'Un western d\'une précision folle. Le rythme est lent mais l\'histoire d\'Arthur Morgan et le monde vivant qui l\'entoure restent en mémoire longtemps après le générique.', 10, 1),
(4, 'Call of Duty 4: Modern Warfare', 'La campagne a révolutionné le FPS militaire et le multijoueur avec ses niveaux et ses atouts a défini le genre pour dix ans.', 9, 1),
(5, 'Halo 3', 'Des combats nerveux, des véhicules fun et une coop excellente. La conclusion de la trilogie du Master Chief reste une référence sur console.', 9, 1),
(6, 'Counter-Strike 2', 'Le shooter compétitif par excellence : précision, stratégie et communication. Difficile à maîtriser mais chaque round gagné est une vraie victoire.', 8, 1),
(7, 'The Witcher 3: Wild Hunt', 'Des quêtes secondaires écrites comme des quêtes principales et un Geralt charismatique. Les extensions Hearts of Stone et Blood and Wine sont aussi excellentes.', 10, 1),
(8, 'Final Fantasy VII', 'Un classique du JRPG : Cloud, Sephiroth et Midgar ont marqué une génération. Le système de matéria reste simple et très plaisant.', 9, 1),
(9, 'Elden Ring', 'La formule Souls dans un monde ouvert immense. Les boss sont exigeants mais l\'exploration récompense toujours la curiosité.', 9, 1),
(10, 'Resident Evil 4', 'Le jeu qui a modernisé la série avec sa caméra à l\'épaule. Tension, action et gestion des munitions parfaitement dosées, encore plus dans le remake.', 9, 1),
(11, 'Silent Hill 2', 'Une ambiance pesante et une histoire psychologique bouleversante. Ici la peur vient du brouillard et du silence plus que des monstres.', 9, 1),
(12, 'Dead Space', 'Le démembrement stratégique des nécromorphes et l\'interface intégrée au scaphandre rendent l\'Ishimura terriblement oppressant.', 8, 1),
(13, 'Super Mario Odyssey', 'Cappy permet de contrôler presque tout et chaque royaume regorge de lunes cachées. Un concentré de bonne humeur et d\'inventivité.', 9, 1),
(14, 'Celeste', 'Une plateforme précise et exigeante qui raconte en même temps une belle histoire sur l\'anxiété. Les options d\'assistance le rendent accessible à tous.', 9, 1),
(15, 'Rayman Legends', 'Des niveaux musicaux géniaux, une direction artistique superbe et une coop très fun à quatre joueurs.', 8, 1),
(16, 'Les Sims 4', 'Créer sa famille, construire sa maison et regarder la vie suivre son cours : le bac à sable de vie le plus connu, même si les extensions coûtent cher.', 7, 1),
(17, 'Stardew Valley', 'Cultiver, pêcher, se faire des amis au village : une ferme relaxante où on dit toujours « encore une journée » avant de dormir.', 9, 1),
(18, 'Microsoft Flight Simulator', 'Survoler sa propre maison avec des données satellites est bluffant. Une simulation très réaliste qui demande une bonne configuration.', 8, 1),
(19, 'StarCraft II', 'Trois races très différentes et parfaitement équilibrées. La référence du RTS compétitif, avec une campagne solo bien racontée.', 9, 1),
(20, 'Age of Empires II: Definitive Edition', 'Le classique remis à neuf : des dizaines de civilisations, des campagnes historiques et des parties multijoueur toujours aussi prenantes.', 9, 1),
(21, 'Civilization VI', 'Le fameux « encore un tour ». Bâtir un empire de l\'âge de pierre jusqu\'à l\'espace reste addictif, malgré une IA parfois étrange.', 8, 1),
(22, 'Rocket League', 'Du foot avec des voitures : le concept est simple, mais le niveau de maîtrise possible avec les aériens est impressionnant.', 8, 1),
(23, 'Mario Kart 8 Deluxe', 'Le jeu de course parfait entre amis. Les circuits sont nombreux et variés, et les carapaces bleues créent toujours des moments mémorables.', 9, 1),
(24, 'EA Sports FC 24', 'Les sensations de match sont bonnes et le mode Carrière reste solide, mais Ultimate Team pousse beaucoup aux achats.', 6, 1),
(25, 'Street Fighter 6', 'Les contrôles modernes ouvrent le jeu aux débutants sans brider les experts. Le mode World Tour est une bonne surprise.', 9, 1),
(26, 'Tekken 8', 'Un système de combat agressif et spectaculaire, avec un roster riche. Exigeant à apprendre mais très gratifiant.', 8, 1),
(27, 'Super Smash Bros. Ultimate', 'Tous les personnages de l\'histoire de Smash réunis. Aussi fun en soirée qu\'en compétition sérieuse.', 9, 1),
(28, 'Hollow Knight', 'Un metroidvania immense et mystérieux pour un petit prix. Le monde de Hallownest est magnifique et les combats sont très précis.', 10, 1),
(29, 'Undertale', 'Un RPG où on peut épargner tous les ennemis. Humour, émotion et une bande-son culte pour un jeu fait presque par une seule personne.', 9, 1),
(30, 'Cuphead', 'Le style dessin animé des années 30 est sublime. Les combats de boss sont très durs, mais on recommence toujours avec le sourire.', 8, 1),
(31, 'World of Warcraft', 'Le MMORPG qui a tout défini. Les raids en groupe et l\'univers d\'Azeroth restent passionnants, même après tant d\'années.', 8, 1),
(32, 'Final Fantasy XIV', 'Une histoire principale parmi les meilleures de la série et une communauté accueillante. Le scénario s\'améliore à chaque extension.', 9, 1),
(33, 'Hades', 'Chaque mort fait avancer l\'histoire. Les combats sont nerveux, les dieux sont charismatiques et la progression est parfaitement équilibrée.', 10, 1),
(34, 'The Binding of Isaac: Rebirth', 'Des centaines d\'objets qui se combinent de manière folle : aucune partie ne ressemble à une autre.', 8, 1),
(35, 'Dead Cells', 'Un roguelite à la maniabilité exemplaire. On choisit ses armes et ses chemins, et on progresse un peu plus à chaque essai.', 8, 1),
(36, 'Doki Doki Literature Club', 'Derrière son apparence de club de lecture mignon se cache une expérience troublante qui joue avec les codes du genre. À découvrir sans spoiler.', 8, 1),
(37, 'Steins;Gate', 'Une histoire de voyage dans le temps très bien construite. Le début est lent, mais la deuxième moitié est captivante.', 9, 1),
(38, 'Phoenix Wright: Ace Attorney', 'Des procès absurdes et des « Objection ! » mémorables. Chercher les contradictions dans les témoignages est très satisfaisant.', 8, 1),
(39, 'Fortnite', 'Le battle royale le plus populaire, avec la construction et des saisons qui changent sans arrêt la carte. Le mode Zéro Construction est aussi très bon.', 8, 1),
(40, 'Apex Legends', 'Des légendes avec des capacités uniques, un système de ping génial et des déplacements très fluides.', 8, 1),
(41, 'PUBG: Battlegrounds', 'Le jeu qui a popularisé le genre. Plus réaliste et tactique que ses concurrents, avec une vraie tension en fin de partie.', 7, 1);

-- Catégorie de chaque critique
INSERT INTO critique_categorie (id_critique, id_categorie) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 2),
(5, 2),
(6, 2),
(7, 3),
(8, 3),
(9, 3),
(10, 4),
(11, 4),
(12, 4),
(13, 5),
(14, 5),
(15, 5),
(16, 6),
(17, 6),
(18, 6),
(19, 7),
(20, 7),
(21, 7),
(22, 8),
(23, 8),
(24, 8),
(25, 9),
(26, 9),
(27, 9),
(28, 10),
(29, 10),
(30, 10),
(31, 11),
(32, 11),
(33, 12),
(34, 12),
(35, 12),
(36, 13),
(37, 13),
(38, 13),
(39, 14),
(40, 14),
(41, 14);
