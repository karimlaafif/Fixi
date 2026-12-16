# Fixi — QA Branch Evaluation (`tests/qa-sabir` vs `main`)

**Prepared by:** Khadija (Database / Persistence)  
**Reviewed Branch:** `tests/qa-sabir` (commit `6705b90`, Dec 5, 2026)  
**Compared Against:** `main` (commit `4acd7bd`, Dec 8, 2026)  

---

## 1. Summary of `tests/qa-sabir`

- **Scope of changes:** Purely additive — **15 new files** (`2,385` insertions) and **0 modifications** to `src/main/` Java source files or SQL scripts.
  - **13 test/support files** under `src/test/java/ma/fixi/` (unit edge cases, lifecycle tests, mock service tests, workflow tests, `DbTestSupport`, `JdbcAuthIntegrationTest`, `JdbcRequestIntegrationTest`, `DatabaseSchemaConsistencyTest`, `KnownBugsTest`).
  - **2 QA reports:** `docs/tests/BUG_REPORT.md` and `docs/tests/TEST_RESULTS.md`.
- **Overall assessment:** Great test structure — JDBC integration tests clean up created rows in `@AfterEach` and use `DbTestSupport.assumeDatabase()` so builds do not fail when MySQL is unavailable.

---

## 2. Triage of Reported Bugs (18 Bugs + 2 Observations)

### A. Already Fixed on `main` (commit `4acd7bd`)

These items were real at the time `tests/qa-sabir` was branched, and are **now resolved** on `main`:

| ID | Summary | Resolution on `main` |
|---|---|---|
| **BUG-16** | `schema.sql` only defined 4 of 15 tables | Consolidated all **15 tables** into `src/main/resources/db/schema.sql`, plus `src/main/resources/db/migration_v2_hardening.sql` for existing databases. |
| **BUG-17** | `JdbcRequestService.cancel()` did not write to `status_event` | `transitionStatus()` in `JdbcRequestService.java` now atomically updates `service_request.status` and inserts a `status_event` row for both `cancel()` and `confirmCompletion()`. |
| **BUG-03** | `changePreferredDate(id, null)` threw `NullPointerException` | `JdbcRequestService.changePreferredDate()` now validates `newDate == null` and throws `ServiceException`. *(Still present in `MockRequestService`.)* |
| **OBS-01** | Non-atomic `updateStatus` and `MAX+1` reference race condition | `transitionStatus()`, `changePreferredDate()`, and `generateNextReference()` now run inside transactions using `SELECT ... FOR UPDATE`. |

---

### B. Confirmed Open Bugs in DB / JDBC Scope (Action Needed)

| ID | Severity | Location | Details & Recommended Fix |
|---|---|---|---|
| **BUG-15** | **High** | `src/main/resources/db/schema.sql`, `migration_v2_hardening.sql` | `ma.fixi.model.Role` includes `OPERATOR`, but `user_role.role_code` `ENUM('CLIENT','ARTISAN','ADMINISTRATOR','SUPPORT')` is missing `'OPERATOR'`. Add `'OPERATOR'` to `schema.sql` and an `ALTER TABLE` in `migration_v2_hardening.sql`. |
| **BUG-01** | **High** | `src/main/java/ma/fixi/service/jdbc/JdbcRequestService.java` | `create()` still accepts a `preferredDate` in the past, whereas `changePreferredDate()` rejects dates before `LocalDate.now()`. Add the same past-date check in `create()`. |
| **BUG-14** | **High** | `src/main/java/ma/fixi/service/jdbc/JdbcMessageService.java` | `findMessages(conversationId, readerId)` marks messages as read (`read_at = NOW()`) without checking that `readerId` is `client_id` or `artisan_id` in `conversation`. Restrict the `UPDATE` (or reject non-participants) by checking conversation membership. |
| **BUG-10** | **High** | `src/main/java/ma/fixi/service/jdbc/JdbcAuthService.java` | `register()` checks `!password.isBlank()` but does not enforce `Validators.MIN_PASSWORD_LENGTH` (`8` chars) at the service layer. Enforce `Validators.password(form.password())` in `register()`. |
| **BUG-09** | **Medium** | `src/main/java/ma/fixi/util/Validators.java` | `optionalAmount()` accepts amounts exceeding `service_request.budget DECIMAL(12,2)` max (`9,999,999,999.99`), which causes a MySQL out-of-range error on `INSERT`. Cap max allowed amount in `Validators`. |

---

### C. Mock-Only Bugs (Already Handled in JDBC)

These 7 issues only affect `src/main/java/ma/fixi/service/mock/` (which `ServiceConfig` no longer uses in production/MySQL mode):

| ID | Summary | Status in `Jdbc*Service` |
|---|---|---|
| **BUG-02** | `MockRequestService.create` accepts blank title | Already rejected in `JdbcRequestService.create()`. |
| **BUG-04** | `MockAuthService.login(null, ...)` throws `NPE` | Already returns `"E-mail ou mot de passe incorrect."` in `JdbcAuthService.login()`. |
| **BUG-05** | `MockArtisanService.findUpcomingAppointments` ignores `artisanId` | Properly filtered by `WHERE ap.artisan_id = ?` in `JdbcArtisanService`. |
| **BUG-06** | `MockArtisanService.getStats` planned count is global | Properly filtered per `artisan_id` in `JdbcArtisanService.getStats()`. |
| **BUG-07** | `MockMessageService.send` accepts unknown `conversationId` | Rejected by `fk_msg_conv` and converted to `ServiceException` in `JdbcMessageService.send()`. |
| **BUG-11** | `MockAuthService.register` accepts duplicate phone | Rejected by `UNIQUE(phone)` and converted to `ServiceException` in `JdbcAuthService.register()`. |
| **BUG-13** | `MockRequestService` targeted request never reaches artisan | Properly inserted into `request_recipient` in `JdbcRequestService.create()`. |

---

### D. Minor Validator Edge Cases & Intentional Behavior

| ID | Severity | Location | Notes |
|---|---|---|---|
| **BUG-08** | Low | `Validators.java` | `parseAmount("1e3")` accepts scientific notation via `BigDecimal(String)`. |
| **BUG-12** | Low | `Validators.java` | `password("        ")` (8 spaces) passes length check because spaces aren't rejected. |
| **OBS-02** | Info | `JdbcRequestService.java` | `create()` defaults `null` `preferredDate` to `LocalDate.now()` — **intentional**, because `service_request.preferred_date` is `DATE NOT NULL`. |

---

### E. Architectural / Interface Decision (Needs Team Alignment)

- **BUG-18 — Owner check on `RequestService.cancel(requestId)`:**  
  Currently `RequestService.cancel(String requestId)` does not take an actor/client ID, so ownership cannot be verified inside `JdbcRequestService` without changing the `RequestService` interface and updating JavaFX callers (`RequestsController`). Needs team agreement before modifying the contract.

---

## 3. Recommended Next Steps Before Merging `tests/qa-sabir`

1. **Fix the open DB/JDBC bugs on `main`:** `BUG-15` (`OPERATOR` enum), `BUG-01` (past `preferredDate` in `create()`), `BUG-14` (participant check in `findMessages()`), and optionally `BUG-10` / `BUG-09`.
2. **Rebase `tests/qa-sabir` onto `main`** (instead of merging blind) so `BUG-16`, `BUG-17`, and fixed bugs turn green, and move fixed tests out of `@Tag("known-bug")` into standard regression tests.
3. **Align `DbTestSupport` / seed prerequisites:** Ensure `tests/qa-sabir` tests and `JdbcPersistenceAndCrudTest` share consistent DB fixtures (`seed_full_test.sql` + `migration_v2_hardening.sql`) and port configuration (`config.properties`).
