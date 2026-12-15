# Revieweo

Site de critiques de jeux vidéo en PHP (architecture MVC, sans framework).

Projet de groupe – BTC 1ère année, IPSSI :
- BEGHI Ismail – base de données
- BOUJAID Louay – front-end
- MELLOUKI Yehya – back-end

## Fonctionnalités

- Inscription / connexion (mots de passe hashés)
- 3 rôles : Utilisateur (lire et liker), Critique (publier des avis), Admin
- Publier, modifier et supprimer une critique (auteur ou admin)
- Recherche et filtre par catégorie en direct (AJAX)
- Likes en AJAX
- Panel d'administration : gestion des utilisateurs et des critiques

## Installation (WAMP)

1. Copier le dossier `Revieweo.grp2` dans `C:/wamp64/www/`.
2. Lancer WAMP, ouvrir **phpMyAdmin** et importer le fichier `config/database.sql`
   (il crée la base `revieweo`, les tables et des données de test).
3. Si besoin, adapter les identifiants MySQL dans `src/Core/Database.php`
   (par défaut : `root` sans mot de passe).
4. Ouvrir http://localhost/Revieweo.grp2/public/ dans le navigateur.

## Structure

```
config/      script SQL de la base
public/      point d'entrée (index.php) et CSS
src/Core/    connexion à la base (Database) et routeur (Router)
src/Controllers/   contrôleurs (Auth, Critique, Like, Admin)
src/Models/        modèles (User, Critique, Categorie, Like)
template/    vues HTML/PHP
```
