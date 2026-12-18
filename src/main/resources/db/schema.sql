CREATE DATABASE IF NOT EXISTS fixi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE fixi;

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
    CONSTRAINT chk_contact CHECK (email IS NOT NULL OR phone IS NOT NULL)
);

CREATE TABLE IF NOT EXISTS user_role (
    user_id     CHAR(36) NOT NULL,
    role_code   ENUM('CLIENT', 'ARTISAN', 'ADMINISTRATOR', 'SUPPORT', 'OPERATOR') NOT NULL,
    assigned_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, role_code),
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS trade (
    id        CHAR(36)     PRIMARY KEY,
    name_fr   VARCHAR(100) NOT NULL,
    name_ar   VARCHAR(100) NOT NULL,
    is_active BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS city (
    id        CHAR(36)      PRIMARY KEY,
    name_fr   VARCHAR(100)  NOT NULL,
    name_ar   VARCHAR(100)  NOT NULL,
    latitude  DECIMAL(9, 6) NOT NULL,
    longitude DECIMAL(9, 6) NOT NULL,
    is_active BOOLEAN       NOT NULL DEFAULT TRUE
);

-- Bases créées avant l'ajout du portail opérateur : complète la liste des rôles (sans effet sinon).
ALTER TABLE user_role
    MODIFY role_code ENUM('CLIENT', 'ARTISAN', 'ADMINISTRATOR', 'SUPPORT', 'OPERATOR') NOT NULL;

-- ---------------------------------------------------------------------------
-- Artisans, demandes, messagerie
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS artisan_profile (
    user_id             CHAR(36)     PRIMARY KEY,
    display_name        VARCHAR(150) NOT NULL,
    description         TEXT         NULL,
    city_id             CHAR(36)     NOT NULL,
    years_of_experience INT          NOT NULL DEFAULT 0,
    verification_status ENUM('PENDING', 'VERIFIED', 'REJECTED', 'SUSPENDED') NOT NULL DEFAULT 'PENDING',
    average_rating      DECIMAL(3,2) NOT NULL DEFAULT 0,
    review_count        INT          NOT NULL DEFAULT 0,
    next_available_on   DATE         NULL,
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (city_id) REFERENCES city(id)
);

CREATE TABLE IF NOT EXISTS artisan_trade (
    artisan_id          CHAR(36)      NOT NULL,
    trade_id            CHAR(36)      NOT NULL,
    indicative_rate_min DECIMAL(12,2) NULL,
    indicative_rate_max DECIMAL(12,2) NULL,
    PRIMARY KEY (artisan_id, trade_id),
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE,
    FOREIGN KEY (trade_id)   REFERENCES trade(id)
);

CREATE TABLE IF NOT EXISTS artisan_coverage (
    artisan_id CHAR(36) NOT NULL,
    city_id    CHAR(36) NOT NULL,
    PRIMARY KEY (artisan_id, city_id),
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE,
    FOREIGN KEY (city_id)    REFERENCES city(id)
);

CREATE TABLE IF NOT EXISTS service_request (
    id                CHAR(36)      PRIMARY KEY,
    reference         VARCHAR(20)   NOT NULL UNIQUE,
    client_id         CHAR(36)      NOT NULL,
    trade_id          CHAR(36)      NOT NULL,
    city_id           CHAR(36)      NOT NULL,
    title             VARCHAR(150)  NOT NULL,
    description       TEXT          NOT NULL,
    address_line      VARCHAR(255)  NULL,
    urgency           ENUM('NORMAL', 'URGENT') NOT NULL DEFAULT 'NORMAL',
    budget            DECIMAL(12,2) NULL,
    preferred_date    DATE          NOT NULL,
    status            ENUM('SENT', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', 'SCHEDULED', 'IN_PROGRESS',
                           'DONE_BY_ARTISAN', 'VALIDATED', 'CLOSED', 'EXPIRED', 'CANCELLED', 'DISPUTED')
                      NOT NULL DEFAULT 'SENT',
    assigned_artisan_id   CHAR(36)      NULL,
    accepted_quote_total  DECIMAL(12,2) NULL,
    created_at        DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at        DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (client_id) REFERENCES user(id),
    FOREIGN KEY (trade_id)  REFERENCES trade(id),
    FOREIGN KEY (city_id)   REFERENCES city(id),
    FOREIGN KEY (assigned_artisan_id) REFERENCES artisan_profile(user_id),
    INDEX idx_request_client (client_id, created_at)
);

CREATE TABLE IF NOT EXISTS request_recipient (
    request_id      CHAR(36) NOT NULL,
    artisan_id      CHAR(36) NOT NULL,
    sent_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    seen_at         DATETIME NULL,
    response_status ENUM('PENDING', 'QUOTED', 'DECLINED') NOT NULL DEFAULT 'PENDING',
    PRIMARY KEY (request_id, artisan_id),
    FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE,
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id)
);

CREATE TABLE IF NOT EXISTS request_attachment (
    request_id  CHAR(36)     NOT NULL,
    file_path   VARCHAR(255) NOT NULL,
    file_name   VARCHAR(255) NOT NULL,
    sort_order  INT          NOT NULL DEFAULT 0,
    PRIMARY KEY (request_id, file_path),
    FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS status_event (
    id          CHAR(36)    PRIMARY KEY,
    request_id  CHAR(36)    NOT NULL,
    actor_id    CHAR(36)    NULL,
    from_status VARCHAR(30) NULL,
    to_status   VARCHAR(30) NOT NULL,
    occurred_at DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS review (
    id           CHAR(36) PRIMARY KEY,
    artisan_id   CHAR(36) NOT NULL,
    request_id   CHAR(36) NOT NULL UNIQUE,
    author_id    CHAR(36) NOT NULL,
    rating       TINYINT  NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment      TEXT     NULL,
    published_on DATE     NOT NULL,
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id),
    FOREIGN KEY (request_id) REFERENCES service_request(id),
    FOREIGN KEY (author_id)  REFERENCES user(id)
);

CREATE TABLE IF NOT EXISTS appointment (
    id         CHAR(36)     PRIMARY KEY,
    artisan_id CHAR(36)     NOT NULL,
    request_id CHAR(36)     NOT NULL,
    starts_at  DATETIME     NOT NULL,
    ends_at    DATETIME     NULL,
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id),
    FOREIGN KEY (request_id) REFERENCES service_request(id)
);

CREATE TABLE IF NOT EXISTS conversation (
    id         CHAR(36) PRIMARY KEY,
    request_id CHAR(36) NULL,
    client_id  CHAR(36) NOT NULL,
    artisan_id CHAR(36) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (client_id, artisan_id),
    FOREIGN KEY (client_id)  REFERENCES user(id),
    FOREIGN KEY (artisan_id) REFERENCES user(id)
);

CREATE TABLE IF NOT EXISTS message (
    id              CHAR(36)     PRIMARY KEY,
    conversation_id CHAR(36)     NOT NULL,
    sender_id       CHAR(36)     NOT NULL,
    body            TEXT         NOT NULL,
    attachment_name VARCHAR(255) NULL,
    sent_at         DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    read_at         DATETIME     NULL,
    FOREIGN KEY (conversation_id) REFERENCES conversation(id) ON DELETE CASCADE,
    FOREIGN KEY (sender_id)       REFERENCES user(id),
    INDEX idx_message_conv (conversation_id, sent_at)
);

CREATE TABLE IF NOT EXISTS message_attachment (
    message_id CHAR(36)     PRIMARY KEY,
    file_path  VARCHAR(500) NOT NULL,
    FOREIGN KEY (message_id) REFERENCES message(id) ON DELETE CASCADE
);

-- Justificatifs déposés par l'artisan et contrôlés par l'administrateur.
CREATE TABLE IF NOT EXISTS artisan_document (
    id            CHAR(36)     PRIMARY KEY,
    artisan_id    CHAR(36)     NOT NULL,
    document_type ENUM('IDENTITY', 'ICE', 'INSURANCE') NOT NULL,
    file_name     VARCHAR(255) NOT NULL,
    file_path     VARCHAR(500) NOT NULL,
    uploaded_at   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (artisan_id, document_type),
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE
);

-- Périodes pendant lesquelles l'artisan ne prend pas de rendez-vous (dates incluses).
CREATE TABLE IF NOT EXISTS artisan_time_off (
    id         CHAR(36)     PRIMARY KEY,
    artisan_id CHAR(36)     NOT NULL,
    starts_on  DATE         NOT NULL,
    ends_on    DATE         NOT NULL,
    reason     VARCHAR(150) NULL,
    CHECK (ends_on >= starts_on),
    INDEX idx_time_off (artisan_id, starts_on),
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id) ON DELETE CASCADE
);

-- ---------------------------------------------------------------------------
-- Devis versionnés, avenants, factures. Tous les montants sont en MAD TTC.
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS quote (
    id         CHAR(36) PRIMARY KEY,
    request_id CHAR(36) NOT NULL,
    artisan_id CHAR(36) NOT NULL,
    status     ENUM('SENT', 'ACCEPTED', 'REFUSED') NOT NULL DEFAULT 'SENT',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (request_id, artisan_id),
    INDEX idx_quote_artisan (artisan_id, created_at),
    FOREIGN KEY (request_id) REFERENCES service_request(id) ON DELETE CASCADE,
    FOREIGN KEY (artisan_id) REFERENCES artisan_profile(user_id)
);

-- Chaque révision crée une version ; la plus grande est la version en vigueur.
CREATE TABLE IF NOT EXISTS quote_version (
    id            CHAR(36)      PRIMARY KEY,
    quote_id      CHAR(36)      NOT NULL,
    version_no    INT           NOT NULL,
    total         DECIMAL(12,2) NOT NULL,
    duration_days INT           NOT NULL DEFAULT 1,
    note          VARCHAR(500)  NULL,
    created_at    DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (quote_id, version_no),
    FOREIGN KEY (quote_id) REFERENCES quote(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS quote_line (
    version_id CHAR(36)      NOT NULL,
    position   INT           NOT NULL,
    label      VARCHAR(200)  NOT NULL,
    quantity   DECIMAL(10,2) NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (version_id, position),
    FOREIGN KEY (version_id) REFERENCES quote_version(id) ON DELETE CASCADE
);

-- Avenant : modification du montant après acceptation, soumise à l'accord du client.
CREATE TABLE IF NOT EXISTS quote_amendment (
    id         CHAR(36)      PRIMARY KEY,
    quote_id   CHAR(36)      NOT NULL,
    label      VARCHAR(200)  NOT NULL,
    amount     DECIMAL(12,2) NOT NULL,
    status     ENUM('PENDING', 'ACCEPTED', 'REFUSED') NOT NULL DEFAULT 'PENDING',
    created_at DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    decided_at DATETIME      NULL,
    FOREIGN KEY (quote_id) REFERENCES quote(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS invoice (
    id         CHAR(36)      PRIMARY KEY,
    number     VARCHAR(20)   NOT NULL UNIQUE,
    request_id CHAR(36)      NOT NULL UNIQUE,
    total      DECIMAL(12,2) NOT NULL,
    issued_at  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (request_id) REFERENCES service_request(id)
);

CREATE TABLE IF NOT EXISTS notification (
    id         CHAR(36)     PRIMARY KEY,
    user_id    CHAR(36)     NOT NULL,
    title      VARCHAR(150) NOT NULL,
    body       VARCHAR(500) NOT NULL,
    created_at DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    read_at    DATETIME     NULL,
    INDEX idx_notification_user (user_id, created_at),
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE
);
