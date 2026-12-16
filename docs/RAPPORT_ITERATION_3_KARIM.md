# Rapport Individuel de Contributions — Itération 3
## Module : Programmation Orientée Objet Avancée (Java / JavaFX)
### Projet : Fixi — Améliorations et Fonctionnalités Avancées

* **Étudiant :** Karim Laafif (*Chef de Projet & Responsable Intégration / Backend*)
* **Équipe :** 5 étudiants
* **Encadrant :** Pr. Youssef ES-SAADY
* **Dépôt GitHub :** `https://github.com/karimlaafif/Fixi` (branche `main`)

---

## 1. Contexte et Positionnement dans l'Itération 3

Lors de l'Itération 3 (*Améliorations et fonctionnalités avancées*), notre équipe a fait évoluer **Fixi** d'un socle CRUD initial vers une application complète dotée d'un **Portail Opérateur analytique** (graphiques JavaFX, filtres multicritères, exports PDF/CSV), d'une **couche de persistance MySQL/MariaDB complète** et d'une **suite de tests de non-régression**.

En tant que chef de projet et responsable de l'intégration backend, mes contributions ont porté sur :
1. Le **câblage et le perfectionnement de l'architecture MVC / Services**.
2. La **fiabilisation de l'intégration avec la base de données** et la **correction des anomalies critiques JDBC/SQL** issues de la phase de QA.
3. La **coordination de l'intégration GitHub** et l'alignement des **tests unitaires et d'intégration**.

---

## 2. Contributions Individuelles & Fonctionnalités Développées ou Améliorées

### 2.1. Architecture MVC & Intégration des Services (`ServiceConfig.java`)
* **Séparation stricte des responsabilités :** Finalisation du câblage de l'ensemble des **6 services JDBC** (`JdbcAuthService`, `JdbcTradeService`, `JdbcCityService`, `JdbcArtisanService`, `JdbcRequestService`, `JdbcMessageService`) dans `ServiceConfig.java`, garantissant que les contrôleurs JavaFX ne dépendent que des interfaces de `ma.fixi.service`.
* **Support dual Production / Démonstration :** Maintien du mode `FIXI_MODE=demo` permettant d'exécuter les interfaces avancées (notamment les graphiques et exports du Portail Opérateur) sans dépendance serveur lors des démonstrations UI, tout en conservant le mode MySQL actif par défaut.
* **Intégration continue de l'équipe :** Fusion et validation de la branche QA (`Merge pull request #4 from karimlaafif/tests/qa-sabir` → commit `f196d29`) et synchronisation des travaux SQL/Backend sur `main`.

### 2.2. Fiabilisation Base de Données & Gestion des Erreurs JDBC
Suite à l'audit qualité (`QA_KARIM_REVIEW.md` et `docs/tests/BUG_REPORT.md`), j'ai corrigé les anomalies critiques liées à la persistance, à la sécurité et à la gestion des erreurs :

* **Alignement Modèle ↔ Base de données (`BUG-15`) :**
  * Ajout du rôle `OPERATOR` dans l'énumération `user_role.role_code` de `src/main/resources/db/schema.sql` pour correspondre exactement à l'enum Java `ma.fixi.model.Role`.
  * Ajout d'une instruction `ALTER TABLE` idempotente dans `src/main/resources/db/migration_v2_hardening.sql` afin de mettre à niveau les bases existantes sans perte de données.
* **Validation métier et prévention des erreurs SQL (`BUG-01`, `BUG-09`, `BUG-10`) :**
  * Dans `JdbcRequestService.create()` : blocage des demandes ayant une date souhaitée dans le passé et contrôle du plafond budgétaire (`9 999 999 999,99 MAD`, capacité de `DECIMAL(12,2)`) pour lever une `ServiceException` claire avant toute erreur SQL de troncature.
  * Dans `JdbcAuthService.register()` : application stricte de `Validators.password()` côté service (minimum 8 caractères et refus des mots de passe vides/espaces).
  * Dans `Validators.java` (`BUG-08`, `BUG-09`, `BUG-12`) : rejet de la notation scientifique (`1e3`), des montants hors capacité SQL et des mots de passe composés uniquement d'espaces.
* **Sécurisation des accès messagerie (`BUG-14`) :**
  * Dans `JdbcMessageService.findMessages()` : ajout d'une vérification transactionnelle vérifiant que `readerId` correspond bien au `client_id` ou à l'`artisan_id` de la conversation avant d'afficher les messages ou de mettre à jour `read_at = NOW()`.

### 2.3. Validation par Tests Unitaires & Tests d'Intégration
* **Revue et triage des anomalies :** Analyse et classification des 18 anomalies remontées par les tests QA dans `QA_KARIM_REVIEW.md`.
* **Consolidation de la suite de non-régression :**
  * Passage des tests `BUG-15`, `BUG-16`, `BUG-17` et `BUG-01 (JDBC)` hors du tag `@Tag("known-bug")` vers les tests standards dans `DatabaseSchemaConsistencyTest` et `JdbcRequestIntegrationTest`.
  * Ajout de tests de validation et d'intégration dans `ValidatorsEdgeCasesTest`, `JdbcAuthIntegrationTest` (rejet des mots de passe faibles) et `JdbcPersistenceAndCrudTest` (contrôle d'accès non-participant dans la messagerie).

---

## 3. Problèmes Rencontrés et Solutions Apportées

| Problème rencontré | Impact | Solution mise en œuvre |
|---|---|---|
| **Désynchronisation entre `Role.java` et `schema.sql` (`BUG-15`)** | L'ajout du rôle `OPERATOR` côté JavaFX provoquait une erreur SQL lors de l'insertion dans `user_role`. | Mise à jour de `schema.sql` et écriture d'une migration conditionnelle dans `migration_v2_hardening.sql`. |
| **Contournement possible des validations IHM au niveau des services (`BUG-01`, `BUG-09`, `BUG-10`)** | Des données invalides (date passée, budget hors `DECIMAL(12,2)`, mot de passe court) pouvaient atteindre la couche JDBC et provoquer des `SQLException`. | Duplication maîtrisée via la classe partagée `Validators` et contrôles systématiques en entrée des méthodes `Jdbc*Service`. |
| **Marquage non autorisé des messages lus (`BUG-14`)** | Un identifiant tiers appelant `findMessages()` pouvait marquer à tort les messages d'une conversation comme lus. | Vérification préalable des participants (`client_id`, `artisan_id`) à l'intérieur de la transaction JDBC. |
| **Hétérogénéité des postes de développement (JDK, Maven, encodage Windows)** | Erreurs de compilation UTF-8 sous Windows et différences de chemins JDK entre membres. | Standardisation de l'encodage UTF-8 et centralisation des dépendances via `pom.xml` et les scripts de lancement. |

---

## 4. Bilan Personnel

Cette troisième itération m'a permis de consolider la maîtrise de l'**architecture en couches (MVC + Services)**, de passer d'un développement individuel à une **intégration multi-contributeurs via GitHub (branches, revues de code, Pull Requests)**, et de mettre en pratique une démarche rigoureuse orientée **qualité logicielle** (audit schéma SQL, gestion transactionnelle des erreurs et tests de non-régression JUnit 5).

