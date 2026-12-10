# Rapport de bugs — Fixi

**Auteur :** Sabir — Testing & Quality Assurance
**Date :** 05/12/2026
**Environnement :** Windows 11, JDK 27 (cible Java 21), Maven 3.10.2, JUnit 5.10.2, MySQL 8.0 local ; services `mock` (mode démo) et `jdbc` (MySQL)

## Comment reproduire

Chaque bug est couvert par un test JUnit qui décrit le **comportement correct attendu**. Il échoue tant que le bug existe et passera une fois le bug corrigé.

```
mvn test "-Dgroups=known-bug"                                                  # tous les bugs (19 tests)
mvn test "-Dtest=KnownBugsTest#bug03_changeDateWithNull"                       # un seul bug
mvn test "-Dtest=JdbcRequestIntegrationTest" "-Dgroups=known-bug"              # bugs confirmés sur MySQL
```

Les bugs confirmés sur MySQL (BUG-01 JDBC, BUG-17, BUG-18) nécessitent la base `fixi` complète et un fichier `config.properties` local (voir `TEST_RESULTS.md`).

Gravité : **Haute** = donnée incorrecte, fonctionnalité cassée ou faille de contrôle d'accès · **Moyenne** = règle métier contournable · **Basse** = robustesse / cohérence.

## Synthèse

| ID | Gravité | Module | Résumé |
|---|---|---|---|
| BUG-01 | Haute | Demandes (mock + JDBC) | `create` accepte une date souhaitée dans le passé |
| BUG-02 | Moyenne | Demandes (mock) | `create` accepte un titre vide |
| BUG-03 | Basse | Demandes | `changePreferredDate(null)` lève une `NullPointerException` |
| BUG-04 | Basse | Auth (mock) | `login(null, …)` lève une `NullPointerException` |
| BUG-05 | Haute | Artisans | Les rendez-vous d'un artisan sont renvoyés à un autre artisan |
| BUG-06 | Haute | Artisans | Le compteur d'interventions planifiées n'est pas filtré par artisan |
| BUG-07 | Moyenne | Messagerie | Envoi accepté vers une conversation inexistante |
| BUG-08 | Basse | Validation | `Validators.parseAmount("1e3")` accepte la notation scientifique |
| BUG-09 | Moyenne | Validation | Montant supérieur à la capacité de la colonne `DECIMAL(12,2)` accepté |
| BUG-10 | Haute | Auth | `register` accepte un mot de passe de moins de 8 caractères |
| BUG-11 | Moyenne | Auth (mock) | `register` accepte un numéro de téléphone déjà utilisé |
| BUG-12 | Basse | Validation | `Validators.password` accepte 8 espaces |
| BUG-13 | Haute | Demandes (démo) | Une demande ciblée vers un artisan n'apparaît jamais dans sa liste |
| BUG-14 | Haute | Messagerie | Un tiers qui ouvre une conversation marque les messages comme lus |
| BUG-15 | Haute | Base de données | `user_role.role_code` n'accepte pas le rôle `OPERATOR` |
| BUG-16 | Haute | Base de données | `schema.sql` ne crée que 4 tables sur 15 |
| BUG-17 | Moyenne | Demandes (JDBC) | L'annulation n'écrit aucun événement dans `status_event` |
| BUG-18 | Haute | Demandes (JDBC) | `cancel(requestId)` ne contrôle pas le propriétaire de la demande |

**Total : 18 bugs confirmés par exécution — 9 hauts, 5 moyens, 4 bas.**

---

## Détail des bugs

### BUG-01 — Date souhaitée passée acceptée à la création
- **Étapes :** créer une demande avec une date souhaitée dans le passé (hier en mode démo, 30 jours avant sur MySQL).
- **Attendu :** `ServiceException` (comme `changePreferredDate`, qui refuse déjà les dates passées).
- **Obtenu :** aucune exception ; la demande est enregistrée, y compris en base MySQL.
- **Tests :** `KnownBugsTest.bug01_createRefusesPastPreferredDate` (mock), `JdbcRequestIntegrationTest.bug01_createRefusesPastDate` (MySQL)

### BUG-02 — Titre vide accepté (mode démo)
- **Étapes :** `MockRequestService.create` avec un titre vide ou composé d'espaces.
- **Attendu :** `ServiceException` (le service JDBC refuse déjà ce cas).
- **Obtenu :** demande créée. Comportement différent entre mock et JDBC.
- **Test :** `KnownBugsTest.bug02_createRefusesBlankTitle`

### BUG-03 — `changePreferredDate(null)`
- **Étapes :** appeler `changePreferredDate(id, null)`.
- **Attendu :** `ServiceException` avec message en français.
- **Obtenu :** `java.lang.NullPointerException`.
- **Test :** `bug03_changeDateWithNull`

### BUG-04 — `login` avec e-mail null
- **Étapes :** `MockAuthService.login(null, "motdepasse")`.
- **Attendu :** `ServiceException`.
- **Obtenu :** `java.lang.NullPointerException`. (Le service JDBC se comporte correctement : message « E-mail ou mot de passe incorrect. »)
- **Test :** `bug04_loginWithNullEmail`

### BUG-05 — Rendez-vous non filtrés par artisan
- **Étapes :** appeler `findUpcomingAppointments` avec l'identifiant d'un autre artisan.
- **Attendu :** uniquement les rendez-vous de cet artisan.
- **Obtenu :** les rendez-vous d'Ahmed sont renvoyés à une autre artisane.
- **Test :** `bug05_appointmentsAreNotFilteredByArtisan`

### BUG-06 — Statistiques : interventions planifiées globales
- **Étapes :** `getStats` pour un artisan sans aucune intervention planifiée.
- **Attendu :** `plannedInterventions = 0`.
- **Obtenu :** `3` (valeur globale, non filtrée par artisan).
- **Test :** `bug06_plannedCountIsNotPerArtisan`

### BUG-07 — Message vers une conversation inexistante
- **Étapes :** `send(conversationInconnue, expéditeur, "texte")`.
- **Attendu :** `ServiceException`.
- **Obtenu :** aucune exception, le message est accepté.
- **Test :** `bug07_sendToUnknownConversation`

### BUG-08 — Montant en notation scientifique
- **Étapes :** `Validators.parseAmount("1e3")`.
- **Attendu :** `null` (saisie invalide).
- **Obtenu :** `1E+3` accepté.
- **Test :** `bug08_amountScientificNotation`

### BUG-09 — Montant au-delà de `DECIMAL(12,2)`
- **Étapes :** saisir un budget supérieur à 9 999 999 999,99.
- **Attendu :** refus à la validation.
- **Obtenu :** accepté ; l'`INSERT` échouera côté MySQL (colonne `budget DECIMAL(12,2)`).
- **Test :** `bug09_amountExceedsColumnCapacity`

### BUG-10 — Mot de passe court accepté au niveau service
- **Étapes :** `register` avec un mot de passe de moins de 8 caractères (sans passer par l'écran).
- **Attendu :** `ServiceException`.
- **Obtenu :** compte créé. La règle n'est vérifiée que dans l'interface.
- **Test :** `bug10_registerAcceptsWeakPassword`

### BUG-11 — Téléphone en double accepté (mode démo)
- **Étapes :** inscrire deux comptes avec le même numéro.
- **Attendu :** `ServiceException` (le service JDBC le refuse : confirmé par `JdbcAuthIntegrationTest`).
- **Obtenu :** deuxième compte créé en mode démo.
- **Test :** `bug11_registerAcceptsDuplicatePhone`

### BUG-12 — Mot de passe de 8 espaces
- **Étapes :** `Validators.password("        ")`.
- **Attendu :** refusé.
- **Obtenu :** accepté (`true`).
- **Test :** `bug12_passwordOfSpacesIsAccepted`

### BUG-13 — Demande ciblée jamais reçue par l'artisan (démo)
- **Étapes :** un client crée une demande destinée à un artisan précis, puis on liste les demandes entrantes de cet artisan.
- **Attendu :** 4 demandes (3 initiales + 1 nouvelle).
- **Obtenu :** 3 demandes. (Le service JDBC fonctionne : confirmé par `JdbcRequestIntegrationTest.targetedRequestReachesOnlyChosenArtisan`.)
- **Test :** `bug13_targetedRequestNeverReachesArtisan`

### BUG-14 — Lecture par un tiers
- **Étapes :** un utilisateur qui n'est pas participant ouvre la conversation.
- **Attendu :** le message de l'artisan reste non lu (1 non lu).
- **Obtenu :** 0 non lu, marqué comme lu par un tiers.
- **Test :** `bug14_strangerMarksMessagesAsRead`

### BUG-15 — Rôle `OPERATOR` absent du schéma SQL
- **Étapes :** comparer l'enum Java `Role` à `user_role.role_code ENUM(...)` dans `src/main/resources/db/schema.sql`.
- **Attendu :** tous les rôles Java présents.
- **Obtenu :** `OPERATOR` absent. L'`INSERT` d'un opérateur échouera.
- **Test :** `DatabaseSchemaConsistencyTest.bug15_roleEnumMatchesSchema`

### BUG-16 — `schema.sql` incomplet
- **Étapes :** comparer `schema.sql` aux tables utilisées par les services JDBC.
- **Attendu :** 15 tables.
- **Obtenu :** 4 tables seulement (`user`, `user_role`, `trade`, `city`). Manquent : `artisan_profile`, `artisan_trade`, `artisan_coverage`, `service_request`, `request_recipient`, `request_attachment`, `status_event`, `review`, `appointment`, `conversation`, `message`. Leur SQL n'existe que dans `docs/INTEGRATION_BACKEND.md` (section 8). Constaté aussi en pratique : après `schema.sql` seul, la base ne contient que 4 tables.
- **Test :** `DatabaseSchemaConsistencyTest.bug16_schemaDefinesAllTables`

### BUG-17 — L'annulation n'est pas tracée dans `status_event`
- **Étapes :** créer une demande, l'annuler avec `JdbcRequestService.cancel`, compter les lignes `status_event` de cette demande.
- **Attendu :** 2 événements (« → SENT » puis « SENT → CANCELLED »).
- **Obtenu :** 1 seul événement (celui de la création). L'historique est incomplet ; la même lacune est probable pour `confirmCompletion` (non couverte par un test dédié).
- **Test :** `JdbcRequestIntegrationTest.bug17_cancelShouldRecordStatusEvent`

### BUG-18 — Aucun contrôle du propriétaire à l'annulation
- **Étapes :** inspecter la signature de `RequestService.cancel`.
- **Attendu :** une méthode qui reçoit l'identité de l'appelant (au moins 2 paramètres) pour vérifier qu'il est le propriétaire.
- **Obtenu :** `cancel(requestId)` seul : n'importe quel utilisateur connecté qui connaît l'identifiant peut annuler la demande d'un autre client.
- **Test :** `JdbcRequestIntegrationTest.bug18_cancelDoesNotCheckOwner`

---

## Observations issues de la lecture du code (non confirmées par un test)

| ID | Observation |
|---|---|
| OBS-01 | `updateStatus` n'est pas atomique (lecture puis écriture) et la référence est générée par `MAX+1` : risque de doublon en accès concurrent. |
| OBS-02 | `create` JDBC remplace une date souhaitée absente par la date du jour, alors que le mock la laisse à `null`. |

## Fonctionnalité manquante

Aucun service de devis : `RequestService` ne propose ni envoi de devis, ni sélection, ni planification. Le workflow « devis artisan → choix du client » ne peut pas être testé de bout en bout (test `requestServiceExposesQuoteOperations`, tag `pending-feature`). La sélection de devis est vérifiée uniquement à travers les données de démonstration.

## Remarque d'environnement

Les tests `Jdbc*Test` (existants et nouveaux) exigent MySQL, le schéma complet (voir BUG-16), les fichiers de données et un `config.properties` local. Sans `config.properties`, la connexion échoue avec « Access denied … (using password: NO) » car `config.example.properties` contient un mot de passe vide.