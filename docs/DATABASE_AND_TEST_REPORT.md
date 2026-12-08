# Fixi — Database Hardening, Query Optimization & Persistence Test Report

**Author / Role:** Khadija — Database, SQL & Persistence  
**Target RDBMS:** MariaDB `10.4.32-MariaDB` (`utf8mb4` / `utf8mb4_unicode_ci`)  
**Date:** December 8, 2026  

---

## 1. Executive Summary & Deliverables

This report documents the database audit, schema hardening, migration scripts, indexing, JDBC query/transaction optimizations, and automated CRUD & persistence verification performed for the **Fixi** application.

### Deliverables Produced

| Deliverable | File | Purpose |
|---|---|---|
| Consolidated Schema | [schema.sql](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/resources/db/schema.sql) | Complete 15-table DDL with all foreign keys, `UNIQUE`/`CHECK` constraints, and indexes |
| Idempotent v2 Migration | [migration_v2_hardening.sql](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/resources/db/migration_v2_hardening.sql) | Safely upgrades an existing `fixi` database without wiping seeded data |
| Comprehensive Test Seed | [seed_full_test.sql](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/resources/db/seed_full_test.sql) | Idempotent realistic dataset covering all statuses, roles, and edge cases |
| JDBC Error/Tx Helper | [JdbcHelper.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/java/ma/fixi/service/jdbc/JdbcHelper.java) | Shared rollback, auto-commit restore, and MySQL/MariaDB error helpers |
| Hardened JDBC Services | `src/main/java/ma/fixi/service/jdbc/Jdbc*.java` | N+1 elimination, multi-trade deduplication, `FOR UPDATE` transactions, audit logging |
| Persistence & CRUD Tests | [JdbcPersistenceAndCrudTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/service/jdbc/JdbcPersistenceAndCrudTest.java) | Automated JUnit 5 integration tests for all entities, constraints, and transactions |

---

## 2. Schema Audit: Identified Gaps & Fixes

Reviewing the initial [schema.sql](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/resources/db/schema.sql), the live MariaDB dump, and the 6 `Jdbc*Service` implementations revealed the following gaps:

### 2.1 Incomplete DDL in `schema.sql`
- **Gap:** `schema.sql` only defined the 4 iteration-1 tables (`user`, `user_role`, `trade`, `city`), while the 11 iteration-2 tables (`artisan_profile`, `artisan_trade`, `artisan_coverage`, `service_request`, `request_recipient`, `request_attachment`, `status_event`, `review`, `appointment`, `conversation`, `message`) existed only in documentation and live dumps.
- **Fix:** Consolidated all **15 tables** into [schema.sql](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/resources/db/schema.sql) with consistent `InnoDB` engine and `utf8mb4_unicode_ci` collation.

### 2.2 Missing Foreign Keys & Cascading Policies
- `status_event.actor_id` lacked a foreign key to `user(id)` → added `fk_status_event_actor` (`ON DELETE SET NULL`).
- `conversation.request_id` lacked a foreign key to `service_request(id)` → added `fk_conv_request` (`ON DELETE SET NULL`).
- Standardized `ON DELETE CASCADE` / `ON DELETE SET NULL` across child tables (`request_recipient`, `appointment`, `review`, `service_request.assigned_artisan_id`) in `schema.sql`.

### 2.3 Missing Fields, `UNIQUE` & `CHECK` Constraints
- **Audit timestamps:** Added `created_at` and `updated_at` (`DEFAULT CURRENT_TIMESTAMP`) to `artisan_profile` without breaking existing inserts.
- **Uniqueness enforced at DB level:** Added `uq_trade_name_fr` on `trade(name_fr)` and `uq_city_name_fr` on `city(name_fr)` (previously enforced only via a racy `SELECT COUNT(*)` check in Java).
- **Domain `CHECK` constraints:**
  - `artisan_profile`: `chk_artisan_exp` (`years_of_experience >= 0`), `chk_artisan_rating` (`average_rating BETWEEN 0.00 AND 5.00`), `chk_artisan_rev_cnt` (`review_count >= 0`)
  - `artisan_trade`: `chk_rate_min` (`indicative_rate_min IS NULL OR indicative_rate_min >= 0`), `chk_rate_range` (`indicative_rate_max >= indicative_rate_min` when both are present)
  - `service_request`: `chk_request_budget` (`budget IS NULL OR budget > 0`), `chk_request_quote` (`accepted_quote_total IS NULL OR accepted_quote_total > 0`)
  - `appointment`: `chk_appointment_range` (`ends_at IS NULL OR ends_at > starts_at`)

---

## 3. Migration & Live Database State

[migration_v2_hardening.sql](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/resources/db/migration_v2_hardening.sql) was executed cleanly against the live `fixi` database (`10.4.32-MariaDB`, port `3307`). Before applying the new foreign keys, the migration cleans up any orphaned optional `status_event.actor_id` or `conversation.request_id` values and checks `information_schema` so it is safe to re-run.

### Observed Table Row Counts (`information_schema.tables`)

| Table | Approximate Rows | Table | Approximate Rows |
|---|---|---|---|
| `appointment` | 98 | `request_recipient` | 426 |
| `artisan_coverage` | 96 | `review` | 38 |
| `artisan_profile` | 46 | `service_request` | 204 |
| `artisan_trade` | 49 | `status_event` | 864 |
| `city` | 25 | `trade` | 18 |
| `conversation` | 82 | `user` | 117 |
| `message` | 398 | `user_role` | 119 |
| `request_attachment` | 338 | — | — |

---

## 4. Indexing Strategy & `EXPLAIN` Verification

Every new index maps directly to `WHERE`, `JOIN`, or `ORDER BY` clauses in the `Jdbc*Service` layer:

| Table | Index | Columns | Query / Service Justifying It |
|---|---|---|---|
| `user` | `idx_user_status` | `(account_status)` | Account status filtering / moderation |
| `trade` | `idx_trade_active_name` | `(is_active, name_fr)` | `JdbcTradeService.findActive()` |
| `city` | `idx_city_active_name` | `(is_active, name_fr)` | `JdbcCityService.findActive()` |
| `artisan_profile` | `idx_artisan_verif_rating` | `(verification_status, average_rating)` | `JdbcArtisanService.findTopRated()` & `search(verifiedOnly)` |
| `artisan_profile` | `idx_artisan_avail` | `(next_available_on)` | `JdbcArtisanService.search(availableBy)` |
| `artisan_trade` | `idx_artisan_trade_lookup` | `(trade_id, indicative_rate_min)` | `JdbcArtisanService.search(trade)` & price sorting |
| `service_request` | `idx_request_artisan_status` | `(assigned_artisan_id, status)` | `JdbcArtisanService.getStats()` completed count |
| `service_request` | `idx_request_trade_city_status` | `(trade_id, city_id, status)` | Regional/trade request filtering |
| `request_recipient` | `idx_recipient_artisan_status` | `(artisan_id, response_status, sent_at)` | `JdbcRequestService.findIncomingForArtisan()` & `getStats()` |
| `request_attachment` | `idx_attachment_order` | `(request_id, sort_order)` | `JdbcRequestService.loadAttachmentsBatch()` |
| `status_event` | `idx_status_event_req_time` | `(request_id, occurred_at)` | Chronological status history lookup |
| `status_event` | `idx_status_event_actor` | `(actor_id)` | `fk_status_event_actor` lookup |
| `review` | `idx_review_artisan_date` | `(artisan_id, published_on)` | `JdbcArtisanService.loadReviews()` (`LIMIT 5`) |
| `appointment` | `idx_appointment_artisan_start` | `(artisan_id, starts_at)` | `JdbcArtisanService.findUpcomingAppointments()` & `getStats()` |
| `conversation` | `idx_conv_request` | `(request_id)` | `fk_conv_request` lookup |
| `message` | `idx_message_unread` | `(conversation_id, sender_id, read_at)` | `JdbcMessageService` unread counts & mark-as-read `UPDATE` |

### Verified `EXPLAIN` Plans on Live MariaDB

| Query Target | `type` | Selected `key` | `Extra` |
|---|---|---|---|
| Top-rated verified artisans (`artisan_profile`) | `range` | `idx_artisan_verif_rating` | `Using where` |
| Incoming pending requests (`request_recipient`) | `ref` | `idx_recipient_artisan_status` | `Using where; Using index` (covering) |
| Upcoming appointments (`appointment`) | `range` | `idx_appointment_artisan_start` | `Using where; Using index` (covering) |
| Unread message count (`message`) | `range` | `idx_message_unread` | `Using where; Using index` (covering) |

---

## 5. Persistence, Query & Transaction Optimizations

### 5.1 Query Optimizations
- **[JdbcRequestService.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/java/ma/fixi/service/jdbc/JdbcRequestService.java):** Replaced the per-request `loadAttachments` N+1 loop inside `executeRequestList` with a single batched `WHERE request_id IN (...)` query (`loadAttachmentsBatch`), reducing 200+ queries per client list down to 2 queries. Removed silent `catch (SQLException ignored)`.
- **[JdbcMessageService.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/java/ma/fixi/service/jdbc/JdbcMessageService.java):** Replaced the `1 + 2N` query pattern (`findConversations` + `fillLastMessageAndUnread` per conversation) with **1 single SQL query**, and eliminated duplicate conversation rows caused by joining `artisan_trade` on multi-trade artisans.
- **[JdbcArtisanService.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/java/ma/fixi/service/jdbc/JdbcArtisanService.java):**
  - Consolidated `getStats(artisanId)` from 4 separate sequential SQL round-trips into **1 single aggregated query**.
  - Pushed `availableBy` date filtering and `ORDER BY` sorting (`RATING`, `PRICE`, `EXPERIENCE`) into SQL so MariaDB leverages the new indexes.
  - Deduplicated multi-trade artisans in `search()` (`LinkedHashMap`) and `findTopRated()` (derived primary-trade subquery), and switched `artisan_coverage` filtering to `EXISTS (...)`.
- **[JdbcTradeService.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/java/ma/fixi/service/jdbc/JdbcTradeService.java):** Merged `isTradeInUse()` into a single `SELECT EXISTS(...) OR EXISTS(...)` query and stopped silently swallowing `SQLException`.

### 5.2 Transaction Management & Exception Handling
- **[JdbcHelper.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/main/java/ma/fixi/service/jdbc/JdbcHelper.java):** Extracted shared `rollbackQuietly()` and `restoreAutoCommit()` helpers.
- **`JdbcRequestService`:**
  - Wrapped `cancel()`, `confirmCompletion()`, and `changePreferredDate()` in explicit transactions using `SELECT ... FOR UPDATE` to prevent race conditions between status reads and updates.
  - `cancel()` and `confirmCompletion()` now atomically insert an audit record into `status_event` (`from_status`, `to_status`, `actor_id`).
  - Added `FOR UPDATE` locking to `generateNextReference()` inside `create()` and budget `> 0` validation.
- **`JdbcAuthService`:**
  - `createInitialArtisanProfile()` inside `register(ARTISAN)` no longer swallows `SQLException`; failures roll back the entire user/role/profile transaction cleanly.
  - Blank phone numbers are normalized to `NULL` to avoid `UNIQUE(phone)` collisions.
  - `updateProfile()` now catches `SQLIntegrityConstraintViolationException` and differentiates duplicate `phone` vs duplicate `email` with clear `ServiceException` messages.
- **`JdbcMessageService`:**
  - Wrapped `findMessages()` (`SELECT` + `UPDATE read_at = NOW()`) in an explicit transaction.
  - Handled concurrent `UNIQUE(client_id, artisan_id)` collisions in `openWithArtisan()` and FK violations in `send()`.

---

## 6. Automated Test Results & CRUD Verification

All tests were executed after the final code edit using Maven Surefire (`mvn test`) against the live migrated & seeded MariaDB `fixi` database.

### 6.1 Suite Summary

**Result:** **49 tests run, 0 failures, 0 errors, 0 skipped** — `BUILD SUCCESS` in **6.586 s**.

| Test Class | Scope | Tests | Failures | Errors | Skipped | Elapsed |
|---|---|---|---|---|---|---|
| [RequestStatusTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/model/RequestStatusTest.java) | Lifecycle rules & timeline steps | 4 | 0 | 0 | 0 | 0.060 s |
| [ValidatorsTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/util/ValidatorsTest.java) | Input validation & amounts | 6 | 0 | 0 | 0 | 0.009 s |
| [ImagesTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/view/component/ImagesTest.java) | Trade image asset resolution | 2 | 0 | 0 | 0 | 0.013 s |
| [TradeServiceContractTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/service/TradeServiceContractTest.java) | Trade service contract (Mock) | 7 | 0 | 0 | 0 | 1.289 s |
| [AuthAndRequestServiceContractTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/service/AuthAndRequestServiceContractTest.java) | Auth & request contract (Mock) | 8 | 0 | 0 | 0 | 1.815 s |
| [JdbcTradeServiceTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/service/jdbc/JdbcTradeServiceTest.java) | Trade JDBC CRUD & French sorting | 5 | 0 | 0 | 0 | 0.078 s |
| [JdbcCityAndAuthServiceTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/service/jdbc/JdbcCityAndAuthServiceTest.java) | City read & Auth JDBC login/register | 4 | 0 | 0 | 0 | 0.586 s |
| [JdbcIteration2ServicesTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/service/jdbc/JdbcIteration2ServicesTest.java) | Artisan, Request & Message JDBC smoke | 5 | 0 | 0 | 0 | 0.122 s |
| [JdbcPersistenceAndCrudTest.java](file:///c:/Users/dell/Downloads/Fixi-main/Fixi-main/src/test/java/ma/fixi/service/jdbc/JdbcPersistenceAndCrudTest.java) | Full JDBC CRUD, Tx, FKs & SLA | 8 | 0 | 0 | 0 | 0.549 s |
| **Total** | **Full Suite (Unit + Contract + JDBC)** | **49** | **0** | **0** | **0** | **6.586 s** |

### 6.2 Verified Persistence & CRUD Scenarios (`JdbcPersistenceAndCrudTest`)

1. **`tradeFullCrudAndConstraints`** — Verified `create`, `findActive`, case-insensitive duplicate rejection, `update` (`is_active = false` hides from `findActive` while keeping in `findAll`), `delete` on unused trade, and `ServiceException` protection on in-use trade (`Plomberie`).
2. **`cityFindActiveExcludesInactiveCities`** — Verified `findActive()` excludes inactive cities (`Dakhla`) and returns active Moroccan cities sorted in French.
3. **`authLoginMultiRoleAndSuspendedAccount`** — Verified multi-role loading (`CLIENT` + `ARTISAN` on `hamza.multi@fixi.ma`) and `SUSPENDED` account rejection (`client059@fixi.ma`).
4. **`authRegisterArtisanCreatesProfileAndUpdateProfileHandlesConflicts`** — Verified transactional creation of `user` + `user_role` + `artisan_profile`, `updateProfile` persistence, and clean `ServiceException` handling for duplicate email and duplicate phone.
5. **`artisanSearchFiltersDeduplicationSortingAndLatency`** — Verified `verifiedOnly`, multi-trade artisan deduplication, `artisan_coverage` city matching (`Témara` → `u-art-ahmed`), `Availability.TODAY` filtering, `RATING` & `PRICE` sorting, `findTopRated(5)` uniqueness, and search latency `< 2000 ms`.
6. **`artisanProfileReviewsLimitStatsAndAppointments`** — Verified `findById` covered areas, `LIMIT 5` reviews cap, `getStats` single-query counts, and `findUpcomingAppointments`.
7. **`requestLifecycleCreateDateChangeCancelConfirmAndDecline`** — Verified `budget <= 0` rejection, transactional request creation (`SENT`, `D-XXXX` reference, recipient, `status_event`), `decline`, `changePreferredDate` (valid + past-date rejection), `cancel` (`SENT → CANCELLED` + `status_event` row), and `confirmCompletion` (`DONE_BY_ARTISAN → VALIDATED` + `status_event` row).
8. **`messageOpenSendReadAndUnreadCounts`** — Verified `openWithArtisan` creation & idempotent reuse, blank-message rejection, `send` with attachment, per-user `unreadCount`, and transactional mark-as-read inside `findMessages`.
