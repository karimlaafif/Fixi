# Rapport Individuel d'Avancement Personnel — Itération 2
**Module :** Programmation Orientée Objet Avancée (Java / JavaFX)  
**Projet :** Fixi (Plateforme de mise en relation clients-artisans)  
**Étudiant :** Karim Laafif (*Chef de Projet & Lead Backend*)  
**Équipe :** 5 étudiants  

---

## 1. Tâches Réalisées Personnellement (Mes Contributions)

Après la phase initiale de conception de l'IHM JavaFX par le groupe, j'ai pris en charge la transition vers la persistance réelle en base de données :

* **Socle d'Architecture & Connectivité Base de Données :**
  * Conception du module de connexion centralisé `DBConnection.java` via le fichier `config.properties`.
  * Prise en charge de la compatibilité multi-bases (**MySQL** et **PostgreSQL 18**), avec mise à jour du `pom.xml` et écriture des scripts d'initialisation (`schema.sql`, `seed.sql`, `schema_postgres.sql`, `seed_postgres.sql`).
* **Premier CRUD Fonctionnel et Persistant (Tâche 4 Professeur) :**
  * Développement complet de `JdbcTradeService.java` (CRUD des Métiers) : requêtes `PreparedStatement`, contrôle d'unicité insensible à la casse et gestion des contraintes d'intégrité référentielle (`SQLIntegrityConstraintViolationException`).
  * Connexion réussie à l'interface JavaFX d'administration des métiers (`admin-trades.fxml`).
* **Sécurité & Authentification :**
  * Développement de `JdbcAuthService.java` : hachage et vérification des mots de passe avec **BCrypt** (`jbcrypt`).
  * Gestion transactionnelle atomique (`setAutoCommit(false)` / `commit()` / `rollback()`) pour lier la création d'un utilisateur et de son rôle (`user` + `user_role`).
* **Référentiel & Outillage :**
  * Développement de `JdbcCityService.java` pour le chargement des villes actives.
  * Création des lanceurs automatisés `run.bat` et `run.ps1` et câblage transparent dans `ServiceConfig.java`.

---

## 2. Vue d'Ensemble des Contributions de l'Équipe (Coordination)

En tant que chef de projet, j'ai structuré le travail des 4 autres membres pour un développement parallèle sans conflit Git :

* **Membre 2 (Backend Dev) :** Implémentation du module Demandes de service (`JdbcRequestService.java`, table `service_request`, cycle de vie des statuts `RequestStatus`).
* **Membre 3 (Backend Dev) :** Implémentation du module Annuaire & Recherche multi-critères des artisans (`JdbcArtisanService.java`, filtres métier, ville et note).
* **Membre 4 (QA & Tests) :** Automatisation des tests unitaires JUnit 5 (`JdbcTradeServiceTest`, `JdbcAuthServiceTest`) et module Messagerie (`JdbcMessageService.java`).
* **Membre 5 (Backend & Documentation) :** Implémentation des avis/évaluations (`JdbcReviewService.java`), gestion des rendez-vous et support aux diagrammes MVC.

---

## 3. Difficultés Rencontrées et Solutions Apportées

1. **Compatibilité SQL et Mots-Clés Réservés (MySQL vs PostgreSQL) :**
   * *Problème :* Le mot `user` est un mot-clé réservé sous PostgreSQL (provoquant une erreur de syntaxe), alors qu'il est valide sans guillemets sous MySQL.
   * *Solution :* Implémentation d'une détection dynamique du SGBD via les métadonnées JDBC (`c.getMetaData().getDatabaseProductName()`) adaptant dynamiquement la table ciblée (`"user"` sous PostgreSQL, `user` sous MySQL).
2. **Encodage des Caractères sous Windows (UTF-8 vs Windows-1252) :**
   * *Problème :* Le compilateur Java sous Windows utilisait par défaut le jeu de caractères `windows-1252`, causant des erreurs sur les caractères accentués et arabes.
   * *Solution :* Forçage explicite de `-encoding UTF-8` lors de la compilation et standardisation dans les scripts `run.bat` et `run.ps1`.
3. **Maintien de la Réactivité de l'Interface Graphique (Thread Safety) :**
   * *Problème :* Risque de blocage de l'interface JavaFX lors des requêtes JDBC lentes.
   * *Solution :* Respect strict du patron asynchrone déjà en place (`Async.run`), interdisant l'usage direct de threads ou de `Platform.runLater` au sein de la couche service.
