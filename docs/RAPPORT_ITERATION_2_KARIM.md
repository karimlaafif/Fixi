# Rapport Individuel d'Avancement — Itération 2
## Module : Programmation Orientée Objet Avancée (Java / JavaFX)
### Projet : Fixi — Plateforme de mise en relation Clients-Artisans

* **Étudiant :** Karim Laafif (Chef de Projet & Lead Développeur Backend)
* **Équipe :** 5 étudiants
* **Période couverte :** Phase de démarrage et d'implémentation du Backend (Itération 2)

---

## 1. Contexte de Prise en Main du Backend

Notre groupe de 5 étudiants a finalisé en première phase la maquette et l'interface graphique avec JavaFX (vues FXML et contrôleurs). Toutefois, l'application fonctionnait uniquement sur des **données volatiles en mémoire** (`MockStore`).

Dès le lancement du travail backend de l'Itération 2, j'ai pris en charge la **conception de l'architecture de persistance**, la **mise en place du socle base de données** et la **réalisation des premiers services CRUD réels**, tout en structurant et en déléguant les modules complémentaires à mes 4 collègues.

---

## 2. Principes de Conception POO & Architecture MVC Appliqués

Afin de respecter scrupuleusement les exigences du module, j'ai instauré une séparation stricte des responsabilités :

* **Découplage Vue-Contrôleur-Modèle :** Les contrôleurs JavaFX interagissent uniquement avec des **interfaces Java** (`TradeService`, `AuthService`, etc.), sans jamais connaître l'implémentation sous-jacente ni exécuter de requêtes SQL.
* **Polymorphisme & Injection de dépendances :** Le basculement des classes de simulation (`Mock...`) vers les classes réelles (`Jdbc...`) s'effectue de manière centralisée et transparente dans `ServiceConfig.java` sans modifier une seule ligne des vues FXML ni des contrôleurs.
* **Encapsulation & Robustesse :**
  * Requêtes SQL strictement paramétrées via `PreparedStatement` (prévention des injections SQL).
  * Fermeture systématique des ressources via `try-with-resources`.
  * Masquage des erreurs techniques (`SQLException`) transformées en exceptions métier conviviales (`ServiceException`).

---

## 3. Travail Réalisé Personnellement (Socle Backend & CRUD Pilote)

1. **Configuration Base de Données & Connectivité :**
   * Implémentation du gestionnaire de connexion singleton/utilitaire `DBConnection.java` lisant `config.properties`.
   * Support multi-SGBD : compatibilité assurée pour **MySQL** et **PostgreSQL 18** (`pom.xml` configuré avec les drivers respectifs).
   * Rédaction des scripts DDL et de peuplement initial (`schema.sql` / `schema_postgres.sql` et `seed.sql`).

2. **Premier CRUD Fonctionnel — Module Métiers (Tâche 4 du Professeur) :**
   * Création de `JdbcTradeService.java` implémentant l'interface `TradeService` :
     * Lecture complète et filtrée (`findAll`, `findActive`).
     * Création et mise à jour avec vérification d'unicité insensible à la casse.
     * Suppression sécurisée avec capture des violations de clés étrangères (`SQLIntegrityConstraintViolationException`).
   * **Résultat :** L'écran d'administration des métiers (`admin-trades.fxml`) est 100% opérationnel et persistant.

3. **Authentification & Sécurité :**
   * Création de `JdbcAuthService.java` implémentant `AuthService` :
     * Hachage et vérification sécurisée des mots de passe avec **BCrypt** (`jbcrypt`).
     * Inscription transactionnelle atomique (`user` + `user_role` avec commit/rollback).
     * Gestion multi-rôles (`CLIENT`, `ARTISAN`, `ADMINISTRATOR`) et vérification du statut du compte (`ACTIVE` vs `SUSPENDED`).

4. **Service Référentiel :**
   * Création de `JdbcCityService.java` pour alimenter dynamiquement les listes déroulantes de villes.

5. **Outillage de l'Équipe :**
   * Scripts de compilation et de lancement automatique `run.bat` et `run.ps1` pour permettre à toute l'équipe de tester immédiatement l'application JavaFX sous Java 17.

---

## 4. Organisation & Coordination de l'Équipe (5 Membres)

En tant que chef de projet, j'ai partitionné le reste des fonctionnalités pour permettre à mes 4 collègues de travailler en parallèle sur des branches Git distinctes sans aucun conflit :

| Membre | Module Attribué | Livrables Attendus |
|---|---|---|
| **Karim (Moi-même)** | Architecture, Auth, CRUD Métiers, Villes | Socle BD, `JdbcTradeService`, `JdbcAuthService`, `run.bat` |
| **Collègue 1** | Gestion des Demandes de Service | `JdbcRequestService.java`, cycle de vie des demandes (`RequestStatus`) |
| **Collègue 2** | Annuaire & Recherche Artisans | `JdbcArtisanService.java`, recherche multi-critères, statistiques |
| **Collègue 3** | Tests Unitaires & Messagerie | Tests JUnit 5 (`JdbcTradeServiceTest`, `JdbcAuthServiceTest`), `JdbcMessageService.java` |
| **Collègue 4** | Évaluations, Agenda & Documentation | `JdbcReviewService.java`, gestion des avis/notes, support rapport |

Un guide technique collaboratif détaillé a été mis à leur disposition dans le dépôt : `docs/GUIDE_EQUIPE_ITERATION_2.md`.

---

## 5. Synthèse des Livrables Atteints pour l'Itération 2

* [x] **Structure MVC opérationnelle** et découplée par interfaces.
* [x] **Connexion base de données fonctionnelle** avec gestion de configuration.
* [x] **Premières fonctionnalités CRUD terminées et persistantes** (Métiers, Inscription/Connexion, Villes).
* [x] **Dépôt Git structuré** avec branche `backend` et workflow de branches dédié pour chaque étudiant.
