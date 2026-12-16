-- =============================================================================
-- Fixi - Migration v2: Schema Hardening, Missing FKs, Constraints & Indexes
-- Target: MariaDB 10.4+ / MySQL 8.0+ (safe & idempotent on existing `fixi` DB)
-- =============================================================================

SET NAMES utf8mb4;
USE `fixi`;

-- Helper procedure to add indexes/constraints safely only if they do not exist
DROP PROCEDURE IF EXISTS `fixi_apply_v2_migration`;
DELIMITER $$

CREATE PROCEDURE `fixi_apply_v2_migration`()
BEGIN
    -- -------------------------------------------------------------------------
    -- 1. Clean up any orphaned optional references before adding missing FKs
    -- -------------------------------------------------------------------------
    UPDATE `status_event` se
    LEFT JOIN `user` u ON se.`actor_id` = u.`id`
    SET se.`actor_id` = NULL
    WHERE se.`actor_id` IS NOT NULL AND u.`id` IS NULL;

    UPDATE `conversation` c
    LEFT JOIN `service_request` sr ON c.`request_id` = sr.`id`
    SET c.`request_id` = NULL
    WHERE c.`request_id` IS NOT NULL AND sr.`id` IS NULL;

    -- -------------------------------------------------------------------------
    -- 2. Add missing audit timestamps on artisan_profile & OPERATOR role_code
    -- -------------------------------------------------------------------------
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_role'
          AND COLUMN_NAME = 'role_code' AND COLUMN_TYPE LIKE '%''OPERATOR''%'
    ) THEN
        ALTER TABLE `user_role`
            MODIFY COLUMN `role_code` ENUM('CLIENT', 'ARTISAN', 'ADMINISTRATOR', 'OPERATOR', 'SUPPORT') NOT NULL;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'artisan_profile' AND COLUMN_NAME = 'created_at'
    ) THEN
        ALTER TABLE `artisan_profile`
            ADD COLUMN `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
            ADD COLUMN `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;
    END IF;

    -- -------------------------------------------------------------------------
    -- 3. Add missing Foreign Keys
    -- -------------------------------------------------------------------------
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.KEY_COLUMN_USAGE
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'status_event'
          AND COLUMN_NAME = 'actor_id' AND REFERENCED_TABLE_NAME = 'user'
    ) THEN
        ALTER TABLE `status_event`
            ADD CONSTRAINT `fk_status_event_actor`
            FOREIGN KEY (`actor_id`) REFERENCES `user`(`id`) ON DELETE SET NULL;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM information_schema.KEY_COLUMN_USAGE
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'conversation'
          AND COLUMN_NAME = 'request_id' AND REFERENCED_TABLE_NAME = 'service_request'
    ) THEN
        ALTER TABLE `conversation`
            ADD CONSTRAINT `fk_conv_request`
            FOREIGN KEY (`request_id`) REFERENCES `service_request`(`id`) ON DELETE SET NULL;
    END IF;

    -- -------------------------------------------------------------------------
    -- 4. Add UNIQUE constraints on trade.name_fr and city.name_fr (if clean)
    -- -------------------------------------------------------------------------
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.STATISTICS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'trade'
          AND COLUMN_NAME = 'name_fr' AND NON_UNIQUE = 0
    ) THEN
        ALTER TABLE `trade` ADD CONSTRAINT `uq_trade_name_fr` UNIQUE (`name_fr`);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM information_schema.STATISTICS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'city'
          AND COLUMN_NAME = 'name_fr' AND NON_UNIQUE = 0
    ) THEN
        ALTER TABLE `city` ADD CONSTRAINT `uq_city_name_fr` UNIQUE (`name_fr`);
    END IF;

    -- -------------------------------------------------------------------------
    -- 5. Add CHECK constraints for domain integrity
    -- -------------------------------------------------------------------------
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.TABLE_CONSTRAINTS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'artisan_profile' AND CONSTRAINT_NAME = 'chk_artisan_exp'
    ) THEN
        ALTER TABLE `artisan_profile`
            ADD CONSTRAINT `chk_artisan_exp` CHECK (`years_of_experience` >= 0),
            ADD CONSTRAINT `chk_artisan_rating` CHECK (`average_rating` BETWEEN 0.00 AND 5.00),
            ADD CONSTRAINT `chk_artisan_rev_cnt` CHECK (`review_count` >= 0);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM information_schema.TABLE_CONSTRAINTS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'artisan_trade' AND CONSTRAINT_NAME = 'chk_rate_min'
    ) THEN
        ALTER TABLE `artisan_trade`
            ADD CONSTRAINT `chk_rate_min` CHECK (`indicative_rate_min` IS NULL OR `indicative_rate_min` >= 0),
            ADD CONSTRAINT `chk_rate_range` CHECK (`indicative_rate_min` IS NULL OR `indicative_rate_max` IS NULL OR `indicative_rate_max` >= `indicative_rate_min`);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM information_schema.TABLE_CONSTRAINTS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_request' AND CONSTRAINT_NAME = 'chk_request_budget'
    ) THEN
        ALTER TABLE `service_request`
            ADD CONSTRAINT `chk_request_budget` CHECK (`budget` IS NULL OR `budget` > 0),
            ADD CONSTRAINT `chk_request_quote` CHECK (`accepted_quote_total` IS NULL OR `accepted_quote_total` > 0);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM information_schema.TABLE_CONSTRAINTS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'appointment' AND CONSTRAINT_NAME = 'chk_appointment_range'
    ) THEN
        ALTER TABLE `appointment`
            ADD CONSTRAINT `chk_appointment_range` CHECK (`ends_at` IS NULL OR `ends_at` > `starts_at`);
    END IF;

    -- -------------------------------------------------------------------------
    -- 6. Add justified performance indexes for frequent queries
    -- -------------------------------------------------------------------------
    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND INDEX_NAME = 'idx_user_status') THEN
        CREATE INDEX `idx_user_status` ON `user` (`account_status`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'trade' AND INDEX_NAME = 'idx_trade_active_name') THEN
        CREATE INDEX `idx_trade_active_name` ON `trade` (`is_active`, `name_fr`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'city' AND INDEX_NAME = 'idx_city_active_name') THEN
        CREATE INDEX `idx_city_active_name` ON `city` (`is_active`, `name_fr`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'artisan_profile' AND INDEX_NAME = 'idx_artisan_verif_rating') THEN
        CREATE INDEX `idx_artisan_verif_rating` ON `artisan_profile` (`verification_status`, `average_rating`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'artisan_profile' AND INDEX_NAME = 'idx_artisan_avail') THEN
        CREATE INDEX `idx_artisan_avail` ON `artisan_profile` (`next_available_on`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'artisan_trade' AND INDEX_NAME = 'idx_artisan_trade_lookup') THEN
        CREATE INDEX `idx_artisan_trade_lookup` ON `artisan_trade` (`trade_id`, `indicative_rate_min`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_request' AND INDEX_NAME = 'idx_request_artisan_status') THEN
        CREATE INDEX `idx_request_artisan_status` ON `service_request` (`assigned_artisan_id`, `status`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_request' AND INDEX_NAME = 'idx_request_trade_city_status') THEN
        CREATE INDEX `idx_request_trade_city_status` ON `service_request` (`trade_id`, `city_id`, `status`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_recipient' AND INDEX_NAME = 'idx_recipient_artisan_status') THEN
        CREATE INDEX `idx_recipient_artisan_status` ON `request_recipient` (`artisan_id`, `response_status`, `sent_at`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_attachment' AND INDEX_NAME = 'idx_attachment_order') THEN
        CREATE INDEX `idx_attachment_order` ON `request_attachment` (`request_id`, `sort_order`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'status_event' AND INDEX_NAME = 'idx_status_event_req_time') THEN
        CREATE INDEX `idx_status_event_req_time` ON `status_event` (`request_id`, `occurred_at`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'status_event' AND INDEX_NAME = 'idx_status_event_actor') THEN
        CREATE INDEX `idx_status_event_actor` ON `status_event` (`actor_id`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'review' AND INDEX_NAME = 'idx_review_artisan_date') THEN
        CREATE INDEX `idx_review_artisan_date` ON `review` (`artisan_id`, `published_on`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'appointment' AND INDEX_NAME = 'idx_appointment_artisan_start') THEN
        CREATE INDEX `idx_appointment_artisan_start` ON `appointment` (`artisan_id`, `starts_at`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'conversation' AND INDEX_NAME = 'idx_conv_request') THEN
        CREATE INDEX `idx_conv_request` ON `conversation` (`request_id`);
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'message' AND INDEX_NAME = 'idx_message_unread') THEN
        CREATE INDEX `idx_message_unread` ON `message` (`conversation_id`, `sender_id`, `read_at`);
    END IF;
END$$

DELIMITER ;

CALL `fixi_apply_v2_migration`();
DROP PROCEDURE IF EXISTS `fixi_apply_v2_migration`;
