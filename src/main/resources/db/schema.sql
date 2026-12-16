-- =============================================================================
-- Fixi - Consolidated MySQL / MariaDB Schema (v2 Hardened)
-- Charset: utf8mb4 / utf8mb4_unicode_ci
-- =============================================================================

CREATE DATABASE IF NOT EXISTS fixi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE fixi;

-- -----------------------------------------------------------------------------
-- 1. Core Identity & Reference Tables
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS user (
    id              CHAR(36)     PRIMARY KEY,
    full_name       VARCHAR(150) NOT NULL,
    client_type     ENUM('PARTICULIER', 'SYNDIC') NULL,
    email           VARCHAR(190) NULL UNIQUE,
    phone           VARCHAR(20)  NULL UNIQUE,
    password_hash   VARCHAR(100) NOT NULL,
    account_status  ENUM('PENDING', 'ACTIVE', 'SUSPENDED') NOT NULL DEFAULT 'PENDING',
    created_at      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_contact CHECK (email IS NOT NULL OR phone IS NOT NULL),
    INDEX idx_user_status (account_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS user_role (
    user_id     CHAR(36) NOT NULL,
    role_code   ENUM('CLIENT', 'ARTISAN', 'ADMINISTRATOR', 'OPERATOR', 'SUPPORT') NOT NULL,
    assigned_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, role_code),
    CONSTRAINT fk_user_role_user FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS trade (
    id        CHAR(36)     PRIMARY KEY,
    name_fr   VARCHAR(100) NOT NULL,
    name_ar   VARCHAR(100) NOT NULL,
    is_active BOOLEAN      NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_trade_name_fr UNIQUE (name_fr),
    INDEX idx_trade_active_name (is_active, name_fr)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS city (
    id        CHAR(36)      PRIMARY KEY,
    name_fr   VARCHAR(100)  NOT NULL,
    name_ar   VARCHAR(100)  NOT NULL,
    latitude  DECIMAL(9, 6) NOT NULL,
    longitude DECIMAL(9, 6) NOT NULL,
    is_active BOOLEAN       NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_city_name_fr UNIQUE (name_fr),
    INDEX idx_city_active_name (is_active, name_fr)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- 2. Artisan Directory & Capabilities
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS artisan_profile (
    user_id             CHAR(36)     PRIMARY KEY,
    display_name        VARCHAR(150) NOT NULL,
    description         TEXT         NULL,
    city_id             CHAR(36)     NOT NULL,
    years_of_experience INT          NOT NULL DEFAULT 0,
    verification_status ENUM('PENDING', 'VERIFIED', 'REJECTED', 'SUSPENDED') NOT NULL DEFAULT 'PENDING',
    average_rating      DECIMAL(3,2) NOT NULL DEFAULT 0.00,
    review_count        INT          NOT NULL DEFAULT 0,
    next_available_on   DATE         NULL,
    created_at          DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_artisan_user FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE,
    CONSTRAINT fk_artisan_city FOREIGN KEY (city_id) REFERENCES city(id),
    CONSTRAINT chk_artisan_exp CHECK (years_of_experience >= 0),
    CONSTRAINT chk_artisan_rating CHECK (average_rating BETWEEN 0.00 AND 5.00),
    CONSTRAINT chk_artisan_rev_cnt CHECK (review_count >= 0),
    INDEX idx_artisan_city (city_id),
    INDEX idx_artisan_verif_rating (verification_status, average_rating),
    INDEX idx_artisan_avail (next_available_on)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS artisan_trade (
    artisan_id          CHAR(36)      NOT NULL,
    trade_id            CHAR(36)      NOT NULL,
    indicative_rate_min DECIMAL(12,2) NULL,
    indicative_rate_max DECIMAL(12,2) NULL,
    PRIMARY KEY (artisan_id, trade_id),
    CONSTRAINT fk_artisan_trade_artisan FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_artisan_trade_trade   FOREIGN KEY (trade_id)   REFERENCES trade(id),
    CONSTRAINT chk_rate_min CHECK (indicative_rate_min IS NULL OR indicative_rate_min >= 0),
    CONSTRAINT chk_rate_range CHECK (indicative_rate_min IS NULL OR indicative_rate_max IS NULL OR indicative_rate_max >= indicative_rate_min),
    INDEX idx_artisan_trade_lookup (trade_id, indicative_rate_min)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS artisan_coverage (
    artisan_id CHAR(36) NOT NULL,
    city_id    CHAR(36) NOT NULL,
    PRIMARY KEY (artisan_id, city_id),
    CONSTRAINT fk_coverage_artisan FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_coverage_city    FOREIGN KEY (city_id)    REFERENCES city(id),
    INDEX idx_coverage_city (city_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- 3. Service Requests, Recipients, Attachments & Lifecycle Audit
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS service_request (
    id                   CHAR(36)      PRIMARY KEY,
    reference            VARCHAR(20)   NOT NULL UNIQUE,
    client_id            CHAR(36)      NOT NULL,
    trade_id             CHAR(36)      NOT NULL,
    city_id              CHAR(36)      NOT NULL,
    title                VARCHAR(150)  NOT NULL,
    description          TEXT          NOT NULL,
    address_line         VARCHAR(255)  NULL,
    urgency              ENUM('NORMAL', 'URGENT') NOT NULL DEFAULT 'NORMAL',
    budget               DECIMAL(12,2) NULL,
    preferred_date       DATE          NOT NULL,
    status               ENUM('SENT', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', 'SCHEDULED', 'IN_PROGRESS',
                              'DONE_BY_ARTISAN', 'VALIDATED', 'CLOSED', 'EXPIRED', 'CANCELLED', 'DISPUTED')
                         NOT NULL DEFAULT 'SENT',
    assigned_artisan_id  CHAR(36)      NULL,
    accepted_quote_total DECIMAL(12,2) NULL,
    created_at           DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_request_client   FOREIGN KEY (client_id) REFERENCES user(id),
    CONSTRAINT fk_request_trade    FOREIGN KEY (trade_id)  REFERENCES trade(id),
    CONSTRAINT fk_request_city     FOREIGN KEY (city_id)   REFERENCES city(id),
    CONSTRAINT fk_request_artisan  FOREIGN KEY (assigned_artisan_id) REFERENCES artisan_profile(user_id) ON DELETE SET NULL,
    CONSTRAINT chk_request_budget  CHECK (budget IS NULL OR budget > 0),
    CONSTRAINT chk_request_quote   CHECK (accepted_quote_total IS NULL OR accepted_quote_total > 0),
    INDEX idx_request_client (client_id, created_at),
    INDEX idx_request_artisan_status (assigned_artisan_id, status),
    INDEX idx_request_trade_city_status (trade_id, city_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS request_recipient (
    request_id      CHAR(36) NOT NULL,
    artisan_id      CHAR(36) NOT NULL,
    sent_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    seen_at         DATETIME NULL,
    response_status ENUM('PENDING', 'QUOTED', 'DECLINED') NOT NULL DEFAULT 'PENDING',
    PRIMARY KEY (request_id, artisan_id),
    CONSTRAINT fk_recipient_request FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE,
    CONSTRAINT fk_recipient_artisan FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE,
    INDEX idx_recipient_artisan_status (artisan_id, response_status, sent_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS request_attachment (
    request_id  CHAR(36)     NOT NULL,
    file_path   VARCHAR(255) NOT NULL,
    file_name   VARCHAR(255) NOT NULL,
    sort_order  INT          NOT NULL DEFAULT 0,
    PRIMARY KEY (request_id, file_path),
    CONSTRAINT fk_attachment_request FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE,
    INDEX idx_attachment_order (request_id, sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS status_event (
    id          CHAR(36)    PRIMARY KEY,
    request_id  CHAR(36)    NOT NULL,
    actor_id    CHAR(36)    NULL,
    from_status VARCHAR(30) NULL,
    to_status   VARCHAR(30) NOT NULL,
    occurred_at DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_status_event_request FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE,
    CONSTRAINT fk_status_event_actor   FOREIGN KEY (actor_id)   REFERENCES user(id) ON DELETE SET NULL,
    INDEX idx_status_event_req_time (request_id, occurred_at),
    INDEX idx_status_event_actor (actor_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- 4. Reviews & Appointments
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS review (
    id           CHAR(36) PRIMARY KEY,
    artisan_id   CHAR(36) NOT NULL,
    request_id   CHAR(36) NOT NULL UNIQUE,
    author_id    CHAR(36) NOT NULL,
    rating       TINYINT  NOT NULL,
    comment      TEXT     NULL,
    published_on DATE     NOT NULL,
    CONSTRAINT chk_review_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT fk_review_artisan FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id),
    CONSTRAINT fk_review_request FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE,
    CONSTRAINT fk_review_author  FOREIGN KEY (author_id)  REFERENCES user(id),
    INDEX idx_review_artisan_date (artisan_id, published_on)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS appointment (
    id         CHAR(36) PRIMARY KEY,
    artisan_id CHAR(36) NOT NULL,
    request_id CHAR(36) NOT NULL,
    starts_at  DATETIME NOT NULL,
    ends_at    DATETIME NULL,
    CONSTRAINT chk_appointment_range CHECK (ends_at IS NULL OR ends_at > starts_at),
    CONSTRAINT fk_appointment_artisan FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_appointment_request FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE,
    INDEX idx_appointment_artisan_start (artisan_id, starts_at),
    INDEX idx_appointment_request (request_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- 5. Private Messaging (Client <-> Artisan)
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS conversation (
    id         CHAR(36) PRIMARY KEY,
    request_id CHAR(36) NULL,
    client_id  CHAR(36) NOT NULL,
    artisan_id CHAR(36) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_conv_participants UNIQUE (client_id, artisan_id),
    CONSTRAINT fk_conv_request FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE SET NULL,
    CONSTRAINT fk_conv_client  FOREIGN KEY (client_id)  REFERENCES user(id),
    CONSTRAINT fk_conv_artisan FOREIGN KEY (artisan_id) REFERENCES user(id),
    INDEX idx_conv_artisan (artisan_id),
    INDEX idx_conv_request (request_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS message (
    id              CHAR(36)     PRIMARY KEY,
    conversation_id CHAR(36)     NOT NULL,
    sender_id       CHAR(36)     NOT NULL,
    body            TEXT         NOT NULL,
    attachment_name VARCHAR(255) NULL,
    sent_at         DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    read_at         DATETIME     NULL,
    CONSTRAINT fk_msg_conv   FOREIGN KEY (conversation_id) REFERENCES conversation(id) ON DELETE CASCADE,
    CONSTRAINT fk_msg_sender FOREIGN KEY (sender_id)       REFERENCES user(id),
    INDEX idx_message_conv (conversation_id, sent_at),
    INDEX idx_message_unread (conversation_id, sender_id, read_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
