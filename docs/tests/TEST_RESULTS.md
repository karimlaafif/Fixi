# Résultats d'exécution des tests — Fixi

**Auteur :** Sabir — Testing & Quality Assurance
**Date d'exécution :** 05/12/2026
**Environnement :** Windows 11 · JDK 27.0.1 (compilation `release 21`) · Maven 3.10.2 · JUnit Jupiter 5.10.2 · Surefire 3.2.5
**Base de données :** MySQL 8.0 local, base `fixi` (15 tables : `schema.sql` + SQL de `docs/INTEGRATION_BACKEND.md` §8 + `seed.sql` + `seed_iteration2.sql`), compte de test dédié `fixi_test` configuré dans `config.properties` (fichier local, non versionné).

## 1. Tests ajoutés

| Classe de test | Domaine couvert | Tests |
|---|---|---|
| `util/ValidatorsEdgeCasesTest` | Validation : e-mail, téléphone, mot de passe, montant (cas limites) | 15 |
| `model/RequestStatusLifecycleTest` | Cycle de vie des statuts, permissions, chronologie, ENUM Java vs ENUM SQL | |
| `service/mock/MockAuthServiceTest` | Inscription, connexion, erreurs (mode démo) | |
| `service/mock/MockRequestServiceTest` | Création, modification, annulation, transitions (mode démo) | |
| `service/mock/MockArtisanServiceTest` | Recherche, profil, statistiques, rendez-vous (mode démo) | |
| `service/mock/MockMessageServiceTest` | Conversations, envoi, lecture (mode démo) | |
| `workflow/RequestWorkflowTest` | Parcours client, parcours artisan, sélection d'un devis (données de démo), suivi d'intervention, non-régression | 9 |
| `service/ServicesRegistryTest` | Refus des services `null` dans `Services.register` | 1 |
| `service/jdbc/JdbcAuthIntegrationTest` | **Intégration MySQL** : inscription, unicité e-mail/téléphone, hachage BCrypt, rôles, profil artisan, suspension, mise à jour du profil | 10 |
| `service/jdbc/JdbcRequestIntegrationTest` | **Intégration MySQL** : création, références, historique, destinataires, rollback, annulation, validation, changement de date, refus artisan | 14 + 3 bugs |
| `bugs/KnownBugsTest` | Bugs BUG-01 à BUG-14 exprimés comme comportement attendu | 14 (bugs) |
| `bugs/DatabaseSchemaConsistencyTest` | Cohérence code Java / `schema.sql` | 2 + 2 bugs |
| `service/jdbc/DbTestSupport` | Classe utilitaire : ignore les tests si la base est indisponible | — |

## 2. Commandes exécutées

| N° | Commande | But |
|---|---|---|
| 1 | `mvn clean test "-DexcludedGroups=known-bug,pending-feature"` | Suite de non-régression complète |
| 2 | `mvn test "-Dgroups=known-bug"` | Reproduction des bugs |

## 3. Résultats

### Exécution 1 — suite de non-régression (hors bugs connus)

| Total | Réussis | Échecs | Erreurs | Ignorés |
|---|---|---|---|---|
| 170 | **170** | 0 | 0 | 0 |

`BUILD SUCCESS` en 57 s. **Aucune régression détectée.**

Les 14 tests `Jdbc*Test` existants de l'équipe (`JdbcCityAndAuthServiceTest`, `JdbcIteration2ServicesTest`, `JdbcTradeServiceTest`) réussissent dès que la base est disponible. Lors d'une première exécution sans MySQL configuré, ils échouaient avec « Access denied for user 'root'@'localhost' (using password: NO) » : c'était un problème d'environnement (fichier `config.properties` absent), pas une régression.

### Exécution 2 — bugs connus

| Classe | Échecs attendus |
|---|---|
| `KnownBugsTest` | 14 |
| `DatabaseSchemaConsistencyTest` | 2 (BUG-15, BUG-16) |
| `JdbcRequestIntegrationTest` | 3 (BUG-01 JDBC, BUG-17, BUG-18) |
| **Total** | **19** |

Ces 19 échecs sont **voulus** : chaque test décrit le comportement correct et échoue parce que le bug est présent. Détail dans `BUG_REPORT.md`.

## 4. Tests non exécutés

| Élément | Raison |
|---|---|
| `RequestWorkflowTest.requestServiceExposesQuoteOperations` (tag `pending-feature`) | Exclu de l'exécution 1. Il vérifie que `RequestService` expose des opérations de devis, fonctionnalité absente du code. |

## 5. Conclusion

- Logique métier et services (mode démo et MySQL) : **170 tests réussis, aucune régression**.
- **18 bugs confirmés** par exécution (voir `BUG_REPORT.md`) : 9 de gravité haute, 5 moyenne, 4 basse.
- **Fonctionnalité manquante :** gestion des devis (envoi, sélection, planification).
- **Prérequis pour les tests d'intégration :** `schema.sql` est incomplet (BUG-16) ; il faut exécuter en plus le SQL de `docs/INTEGRATION_BACKEND.md` §8, puis les fichiers de données, et créer `config.properties`. Sans base, ces tests sont ignorés automatiquement.