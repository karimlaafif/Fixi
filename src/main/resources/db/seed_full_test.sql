-- =============================================================================
-- Fixi - Jeu de donnees complet et volumineux pour tests unitaires & integration
-- =============================================================================
-- Mot de passe de tous les comptes : fixi1234 (BCrypt cout 10)
-- Compatible avec une base existante (dump phpMyAdmin) OU une base vierge.
-- Execution : mysql -u root -p fixi < src/main/resources/db/seed_full_test.sql
-- =============================================================================

SET NAMES utf8mb4;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
USE `fixi`;

START TRANSACTION;

-- 1. METIERS (trade)
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a94a4a5c-e456-11f1-abd1-3448ed14828d', 'Plomberie', 'سباكة', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Plomberie'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a9523dee-e456-11f1-abd1-3448ed14828d', 'Électricité', 'كهرباء', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Électricité'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a95242f4-e456-11f1-abd1-3448ed14828d', 'Peinture', 'صباغة', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Peinture'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a952441e-e456-11f1-abd1-3448ed14828d', 'Menuiserie', 'نجارة', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Menuiserie'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a952450a-e456-11f1-abd1-3448ed14828d', 'Informatique', 'إعلاميات', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Informatique'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a95245fb-e456-11f1-abd1-3448ed14828d', 'Climatisation', 'تكييف', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Climatisation'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a95246e5-e456-11f1-abd1-3448ed14828d', 'Serrurerie', 'أقفال', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Serrurerie'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'a95247b8-e456-11f1-abd1-3448ed14828d', 'Bricolage', 'إصلاحات منزلية', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Bricolage'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-carrelage-0000-0000-000000000009', 'Carrelage', 'زليج', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Carrelage'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-demenagement-000-000000000010', 'Déménagement', 'نقل الأثاث', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Déménagement'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-etancheite-0000-0000-000000000011', 'Étanchéité', 'عزل مائي', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Étanchéité'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-maconnerie-0000-0000-000000000013', 'Maçonnerie', 'بناء', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Maçonnerie'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-miroiterie-0000-0000-000000000015', 'Miroiterie', 'زجاج ومرايا', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Miroiterie'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-nettoyage-0000-0000-000000000014', 'Nettoyage', 'تنظيف', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Nettoyage'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-paysagisme-0000-0000-000000000012', 'Paysagisme', 'بستنة', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Paysagisme'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-piscine-0000-0000-000000000016', 'Piscine', 'مسابح', 1 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Piscine'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-domotique-0000-0000-000000000017', 'Domotique', 'أتمتة المنزل', 0 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Domotique'));
INSERT INTO `trade` (`id`, `name_fr`, `name_ar`, `is_active`) SELECT 'tr-ferronnerie-0000-0000-000000000018', 'Ferronnerie', 'حدادة', 0 WHERE NOT EXISTS (SELECT 1 FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Ferronnerie'));

SET @tr_1 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Plomberie') LIMIT 1);
SET @tr_2 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Électricité') LIMIT 1);
SET @tr_3 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Peinture') LIMIT 1);
SET @tr_4 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Menuiserie') LIMIT 1);
SET @tr_5 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Informatique') LIMIT 1);
SET @tr_6 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Climatisation') LIMIT 1);
SET @tr_7 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Serrurerie') LIMIT 1);
SET @tr_8 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Bricolage') LIMIT 1);
SET @tr_9 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Carrelage') LIMIT 1);
SET @tr_10 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Déménagement') LIMIT 1);
SET @tr_11 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Étanchéité') LIMIT 1);
SET @tr_12 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Maçonnerie') LIMIT 1);
SET @tr_13 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Miroiterie') LIMIT 1);
SET @tr_14 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Nettoyage') LIMIT 1);
SET @tr_15 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Paysagisme') LIMIT 1);
SET @tr_16 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Piscine') LIMIT 1);
SET @tr_17 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Domotique') LIMIT 1);
SET @tr_18 = (SELECT `id` FROM `trade` WHERE LOWER(`name_fr`) = LOWER('Ferronnerie') LIMIT 1);

-- 2. VILLES (city)
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa91b535-e456-11f1-abd1-3448ed14828d', 'Agadir', 'أكادير', 30.427800, -9.598100, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Agadir'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa9a6a45-e456-11f1-abd1-3448ed14828d', 'Casablanca', 'الدار البيضاء', 33.573100, -7.589800, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Casablanca'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa9a6d11-e456-11f1-abd1-3448ed14828d', 'Fès', 'فاس', 34.018100, -5.007800, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Fès'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa9a6e24-e456-11f1-abd1-3448ed14828d', 'Marrakech', 'مراكش', 31.629500, -7.981100, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Marrakech'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa9a6f0f-e456-11f1-abd1-3448ed14828d', 'Rabat', 'الرباط', 34.020900, -6.841600, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Rabat'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa9a6ff9-e456-11f1-abd1-3448ed14828d', 'Salé', 'سلا', 34.033100, -6.798500, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Salé'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa9a70df-e456-11f1-abd1-3448ed14828d', 'Tanger', 'طنجة', 35.759500, -5.834000, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Tanger'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'aa9a7171-e456-11f1-abd1-3448ed14828d', 'Témara', 'تمارة', 33.928700, -6.906300, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Témara'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-benimellal-0000-000000000009', 'Beni Mellal', 'بني ملال', 32.337250, -6.349830, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Beni Mellal'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-chefchaouen-000-000000000010', 'Chefchaouen', 'شفشاون', 35.168796, -5.268360, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Chefchaouen'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-eljadida-000000-000000000011', 'El Jadida', 'الجديدة', 33.231633, -8.500712, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('El Jadida'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-essaouira-00000-000000000012', 'Essaouira', 'الصويرة', 31.508493, -9.759504, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Essaouira'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-kenitra-0000000-000000000013', 'Kénitra', 'القنيطرة', 34.261010, -6.580200, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Kénitra'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-laayoune-000000-000000000014', 'Laâyoune', 'العيون', 27.125287, -13.162500, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Laâyoune'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-meknes-00000000-000000000015', 'Meknès', 'مكناس', 33.873016, -5.540730, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Meknès'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-mohammedia-0000-000000000016', 'Mohammédia', 'المحمدية', 33.686070, -7.382980, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Mohammédia'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-nador-000000000-000000000017', 'Nador', 'الناظور', 35.168130, -2.933520, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Nador'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-ouarzazate-0000-000000000018', 'Ouarzazate', 'ورزازات', 30.933544, -6.937016, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Ouarzazate'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-oujda-000000000-000000000019', 'Oujda', 'وجدة', 34.681389, -1.908583, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Oujda'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-safi-0000000000-000000000020', 'Safi', 'آسفي', 32.299390, -9.237180, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Safi'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-settat-00000000-000000000021', 'Settat', 'سطات', 33.001030, -7.616620, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Settat'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-tetouan-0000000-000000000022', 'Tétouan', 'تطوان', 35.588900, -5.362552, 1 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Tétouan'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-dakhla-00000000-000000000023', 'Dakhla', 'الداخلة', 23.684774, -15.957977, 0 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Dakhla'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-errachidia-0000-000000000024', 'Errachidia', 'الرشيدية', 31.931400, -4.426630, 0 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Errachidia'));
INSERT INTO `city` (`id`, `name_fr`, `name_ar`, `latitude`, `longitude`, `is_active`) SELECT 'ct-ifrane-00000000-000000000025', 'Ifrane', 'إفران', 33.522806, -5.110955, 0 WHERE NOT EXISTS (SELECT 1 FROM `city` WHERE LOWER(`name_fr`) = LOWER('Ifrane'));

SET @ct_1 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Agadir') LIMIT 1);
SET @ct_2 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Casablanca') LIMIT 1);
SET @ct_3 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Fès') LIMIT 1);
SET @ct_4 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Marrakech') LIMIT 1);
SET @ct_5 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Rabat') LIMIT 1);
SET @ct_6 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Salé') LIMIT 1);
SET @ct_7 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Tanger') LIMIT 1);
SET @ct_8 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Témara') LIMIT 1);
SET @ct_9 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Beni Mellal') LIMIT 1);
SET @ct_10 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Chefchaouen') LIMIT 1);
SET @ct_11 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('El Jadida') LIMIT 1);
SET @ct_12 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Essaouira') LIMIT 1);
SET @ct_13 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Kénitra') LIMIT 1);
SET @ct_14 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Laâyoune') LIMIT 1);
SET @ct_15 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Meknès') LIMIT 1);
SET @ct_16 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Mohammédia') LIMIT 1);
SET @ct_17 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Nador') LIMIT 1);
SET @ct_18 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Ouarzazate') LIMIT 1);
SET @ct_19 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Oujda') LIMIT 1);
SET @ct_20 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Safi') LIMIT 1);
SET @ct_21 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Settat') LIMIT 1);
SET @ct_22 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Tétouan') LIMIT 1);
SET @ct_23 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Dakhla') LIMIT 1);
SET @ct_24 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Errachidia') LIMIT 1);
SET @ct_25 = (SELECT `id` FROM `city` WHERE LOWER(`name_fr`) = LOWER('Ifrane') LIMIT 1);

-- 3. UTILISATEURS (user)
INSERT INTO `user` (`id`, `full_name`, `client_type`, `email`, `phone`, `password_hash`, `account_status`, `created_at`) VALUES
('u-admin', 'Équipe Fixi', NULL, 'admin@fixi.ma', NULL, '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-08 12:00:00'),
('u-client-sarah', 'Sarah Benali', 'PARTICULIER', 'client@fixi.ma', '+212612345678', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-08 12:00:00'),
('u-art-ahmed', 'Ahmed El Amine', NULL, 'artisan@fixi.ma', '+212661234567', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-08 12:00:00'),
('u-art-fatima', 'Fatima Zahra Alaoui', NULL, 'fatima@fixi.ma', '+212662000001', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-youssef', 'Youssef Bensli', NULL, 'youssef@fixi.ma', '+212662000002', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-omar', 'Omar Idrissi', NULL, 'omar@fixi.ma', '+212662000003', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-hicham', 'Hicham Tazi', NULL, 'hicham@fixi.ma', '+212662000004', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-nadia', 'Nadia Chraibi', NULL, 'nadia@fixi.ma', '+212662000005', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-rachid', 'Rachid Ouazzani', NULL, 'rachid@fixi.ma', '+212662000006', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-said', 'Saïd Amrani', NULL, 'said@fixi.ma', '+212662000007', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-imane', 'Imane Berrada', NULL, 'imane@fixi.ma', '+212662000008', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-khalid', 'Khalid Naciri', NULL, 'khalid@fixi.ma', '+212662000009', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-mehdi', 'Mehdi Fassi', NULL, 'mehdi@fixi.ma', '+212662000010', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-amina', 'Amina Kettani', NULL, 'amina@fixi.ma', '+212662000011', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-admin-2', 'Karim Bennani', NULL, 'admin2@fixi.ma', '+212660000001', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-16 12:00:00'),
('u-support-1', 'Salma El Fassi', NULL, 'support@fixi.ma', '+212660000002', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-16 12:00:00'),
('u-support-2', 'Yassine Moussaoui', NULL, 'support2@fixi.ma', '+212660000003', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-16 12:00:00'),
('u-multi-1', 'Hamza Bouazza', 'PARTICULIER', 'hamza.multi@fixi.ma', '+212660000004', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-16 12:00:00'),
('u-client-001', 'Karim Chraibi', 'PARTICULIER', 'client001@fixi.ma', '+212610000001', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-09 09:00:00'),
('u-client-002', 'Meryem Guessous', 'PARTICULIER', 'client002@fixi.ma', '+212610000002', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-26 00:00:00'),
('u-client-003', 'Amine Kettani', 'PARTICULIER', 'client003@fixi.ma', '+212610000003', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-23 06:00:00'),
('u-client-004', 'Zineb Naciri', 'PARTICULIER', 'client004@fixi.ma', '+212610000004', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-04 01:00:00'),
('u-client-005', 'Résidence Razi 5', 'SYNDIC', 'client005@fixi.ma', '+212610000005', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-21 19:00:00'),
('u-client-006', 'Ines Zemmouri', 'PARTICULIER', 'client006@fixi.ma', '+212610000006', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-17 07:00:00'),
('u-client-007', 'Bilal Benjelloun', 'PARTICULIER', 'client007@fixi.ma', '+212610000007', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-24 05:00:00')
ON DUPLICATE KEY UPDATE `full_name` = VALUES(`full_name`), `account_status` = VALUES(`account_status`);

INSERT INTO `user` (`id`, `full_name`, `client_type`, `email`, `phone`, `password_hash`, `account_status`, `created_at`) VALUES
('u-client-008', 'Nour El Fassi', 'PARTICULIER', 'client008@fixi.ma', '+212610000008', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-04 07:00:00'),
('u-client-009', 'Ismail Hakimi', 'PARTICULIER', 'client009@fixi.ma', '+212610000009', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-22 12:00:00'),
('u-client-010', 'Résidence Lahlou 10', 'SYNDIC', 'client010@fixi.ma', '+212610000010', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-25 23:00:00'),
('u-client-011', 'Oussama Ouazzani', 'PARTICULIER', 'client011@fixi.ma', '+212610000011', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-02 09:00:00'),
('u-client-012', 'Chaimae Sefrioui', 'PARTICULIER', 'client012@fixi.ma', '+212610000012', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-28 20:00:00'),
('u-client-013', 'Taha Bennani', 'PARTICULIER', 'client013@fixi.ma', '+212610000013', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-26 00:00:00'),
('u-client-014', 'Wiam Berrada', 'PARTICULIER', 'client014@fixi.ma', '+212610000014', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-03 20:00:00'),
('u-client-015', 'Résidence Filali 15', 'SYNDIC', 'client015@fixi.ma', '+212610000015', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-23 16:00:00'),
('u-client-016', 'Bouchra Idrissi', 'PARTICULIER', 'client016@fixi.ma', '+212610000016', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-07 01:00:00'),
('u-client-017', 'Zakaria Mansouri', 'PARTICULIER', 'client017@fixi.ma', '+212610000017', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-21 12:00:00'),
('u-client-018', 'Samira Qadiri', 'PARTICULIER', 'client018@fixi.ma', '+212610000018', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-09 23:00:00'),
('u-client-019', 'Driss Tazi', 'PARTICULIER', 'client019@fixi.ma', '+212610000019', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-25 12:00:00'),
('u-client-020', 'Résidence Alami 20', 'SYNDIC', 'client020@fixi.ma', '+212610000020', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-20 18:00:00'),
('u-client-021', 'Karim Chraibi', 'PARTICULIER', 'client021@fixi.ma', '+212610000021', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-02 04:00:00'),
('u-client-022', 'Meryem Guessous', 'PARTICULIER', 'client022@fixi.ma', '+212610000022', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-24 12:00:00'),
('u-client-023', 'Amine Kettani', 'PARTICULIER', 'client023@fixi.ma', '+212610000023', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-02 19:00:00'),
('u-client-024', 'Zineb Naciri', 'PARTICULIER', 'client024@fixi.ma', '+212610000024', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-13 10:00:00'),
('u-client-025', 'Résidence Razi 25', 'SYNDIC', 'client025@fixi.ma', '+212610000025', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-14 19:00:00'),
('u-client-026', 'Ines Zemmouri', 'PARTICULIER', 'client026@fixi.ma', '+212610000026', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-11 22:00:00'),
('u-client-027', 'Bilal Benjelloun', 'PARTICULIER', 'client027@fixi.ma', '+212610000027', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-25 11:00:00'),
('u-client-028', 'Nour El Fassi', 'PARTICULIER', 'client028@fixi.ma', '+212610000028', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-15 01:00:00'),
('u-client-029', 'Ismail Hakimi', 'PARTICULIER', 'client029@fixi.ma', '+212610000029', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-03 03:00:00'),
('u-client-030', 'Résidence Lahlou 30', 'SYNDIC', 'client030@fixi.ma', '+212610000030', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-05 22:00:00'),
('u-client-031', 'Oussama Ouazzani', 'PARTICULIER', 'client031@fixi.ma', '+212610000031', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-18 12:00:00'),
('u-client-032', 'Chaimae Sefrioui', 'PARTICULIER', 'client032@fixi.ma', '+212610000032', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-05 06:00:00')
ON DUPLICATE KEY UPDATE `full_name` = VALUES(`full_name`), `account_status` = VALUES(`account_status`);

INSERT INTO `user` (`id`, `full_name`, `client_type`, `email`, `phone`, `password_hash`, `account_status`, `created_at`) VALUES
('u-client-033', 'Taha Bennani', 'PARTICULIER', 'client033@fixi.ma', '+212610000033', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-30 20:00:00'),
('u-client-034', 'Wiam Berrada', 'PARTICULIER', 'client034@fixi.ma', '+212610000034', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-01 02:00:00'),
('u-client-035', 'Résidence Filali 35', 'SYNDIC', 'client035@fixi.ma', '+212610000035', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-05 18:00:00'),
('u-client-036', 'Bouchra Idrissi', 'PARTICULIER', 'client036@fixi.ma', '+212610000036', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-29 01:00:00'),
('u-client-037', 'Zakaria Mansouri', 'PARTICULIER', 'client037@fixi.ma', '+212610000037', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-24 12:00:00'),
('u-client-038', 'Samira Qadiri', 'PARTICULIER', 'client038@fixi.ma', '+212610000038', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-25 12:00:00'),
('u-client-039', 'Driss Tazi', 'PARTICULIER', 'client039@fixi.ma', '+212610000039', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-07 11:00:00'),
('u-client-040', 'Résidence Alami 40', 'SYNDIC', 'client040@fixi.ma', '+212610000040', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-10 12:00:00'),
('u-client-041', 'Karim Chraibi', 'PARTICULIER', 'client041@fixi.ma', '+212610000041', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-16 15:00:00'),
('u-client-042', 'Meryem Guessous', 'PARTICULIER', 'client042@fixi.ma', '+212610000042', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-27 04:00:00'),
('u-client-043', 'Amine Kettani', 'PARTICULIER', 'client043@fixi.ma', '+212610000043', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-14 11:00:00'),
('u-client-044', 'Zineb Naciri', 'PARTICULIER', 'client044@fixi.ma', '+212610000044', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-04 09:00:00'),
('u-client-045', 'Résidence Razi 45', 'SYNDIC', 'client045@fixi.ma', '+212610000045', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-29 18:00:00'),
('u-client-046', 'Ines Zemmouri', 'PARTICULIER', 'client046@fixi.ma', '+212610000046', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-21 03:00:00'),
('u-client-047', 'Bilal Benjelloun', 'PARTICULIER', 'client047@fixi.ma', '+212610000047', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-10 16:00:00'),
('u-client-048', 'Nour El Fassi', 'PARTICULIER', 'client048@fixi.ma', '+212610000048', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-15 20:00:00'),
('u-client-049', 'Ismail Hakimi', 'PARTICULIER', 'client049@fixi.ma', '+212610000049', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-05 16:00:00'),
('u-client-050', 'Résidence Lahlou 50', 'SYNDIC', 'client050@fixi.ma', '+212610000050', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-13 05:00:00'),
('u-client-051', 'Oussama Ouazzani', 'PARTICULIER', 'client051@fixi.ma', '+212610000051', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-05 09:00:00'),
('u-client-052', 'Chaimae Sefrioui', 'PARTICULIER', 'client052@fixi.ma', '+212610000052', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-28 02:00:00'),
('u-client-053', 'Taha Bennani', 'PARTICULIER', 'client053@fixi.ma', '+212610000053', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-07 19:00:00'),
('u-client-054', 'Wiam Berrada', 'PARTICULIER', 'client054@fixi.ma', '+212610000054', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-24 09:00:00'),
('u-client-055', 'Résidence Filali 55', 'SYNDIC', 'client055@fixi.ma', '+212610000055', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'PENDING', '2026-11-17 23:00:00'),
('u-client-056', 'Bouchra Idrissi', 'PARTICULIER', 'client056@fixi.ma', '+212610000056', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'PENDING', '2026-10-22 14:00:00'),
('u-client-057', 'Zakaria Mansouri', 'PARTICULIER', NULL, '+212610000057', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-29 21:00:00')
ON DUPLICATE KEY UPDATE `full_name` = VALUES(`full_name`), `account_status` = VALUES(`account_status`);

INSERT INTO `user` (`id`, `full_name`, `client_type`, `email`, `phone`, `password_hash`, `account_status`, `created_at`) VALUES
('u-client-058', 'Samira Qadiri', 'PARTICULIER', 'client058@fixi.ma', NULL, '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-05 06:00:00'),
('u-client-059', 'Driss Tazi', 'PARTICULIER', 'client059@fixi.ma', '+212610000059', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'SUSPENDED', '2026-10-18 14:00:00'),
('u-client-060', 'Résidence Alami 60', 'SYNDIC', 'client060@fixi.ma', '+212610000060', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'SUSPENDED', '2026-10-11 12:00:00'),
('u-art-012', 'Chaimae Alami', NULL, 'artisan012@fixi.ma', '+212662000012', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-08 12:00:00'),
('u-art-013', 'Taha Filali', NULL, 'artisan013@fixi.ma', '+212662000013', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-25 12:00:00'),
('u-art-014', 'Soufiane Lahlou', NULL, 'artisan014@fixi.ma', '+212662000014', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-01 12:00:00'),
('u-art-015', 'Asmae Razi', NULL, 'artisan015@fixi.ma', '+212662000015', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-17 12:00:00'),
('u-art-016', 'Ayoub Alami', NULL, 'artisan016@fixi.ma', '+212662000016', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-14 12:00:00'),
('u-art-017', 'Zakaria Filali', NULL, 'artisan017@fixi.ma', '+212662000017', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-01 12:00:00'),
('u-art-018', 'Samira Lahlou', NULL, 'artisan018@fixi.ma', '+212662000018', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-17 12:00:00'),
('u-art-019', 'Driss Razi', NULL, 'artisan019@fixi.ma', '+212662000019', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-20 12:00:00'),
('u-art-020', 'Youssef Alami', NULL, 'artisan020@fixi.ma', '+212662000020', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-02 12:00:00'),
('u-art-021', 'Kenza Filali', NULL, 'artisan021@fixi.ma', '+212662000021', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-26 12:00:00'),
('u-art-022', 'Hamza Lahlou', NULL, 'artisan022@fixi.ma', '+212662000022', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-20 12:00:00'),
('u-art-023', 'Amine Razi', NULL, 'artisan023@fixi.ma', '+212662000023', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-24 12:00:00'),
('u-art-024', 'Zineb Alami', NULL, 'artisan024@fixi.ma', '+212662000024', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-26 12:00:00'),
('u-art-025', 'Tariq Filali', NULL, 'artisan025@fixi.ma', '+212662000025', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-09 12:00:00'),
('u-art-026', 'Anas Lahlou', NULL, 'artisan026@fixi.ma', '+212662000026', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-09 12:00:00'),
('u-art-027', 'Ghita Razi', NULL, 'artisan027@fixi.ma', '+212662000027', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-08 12:00:00'),
('u-art-028', 'Adil Alami', NULL, 'artisan028@fixi.ma', '+212662000028', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-03 12:00:00'),
('u-art-029', 'Ismail Filali', NULL, 'artisan029@fixi.ma', '+212662000029', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-12-03 12:00:00'),
('u-art-030', 'Rania Lahlou', NULL, 'artisan030@fixi.ma', '+212662000030', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-30 12:00:00'),
('u-art-031', 'Oussama Razi', NULL, 'artisan031@fixi.ma', '+212662000031', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-01 12:00:00'),
('u-art-032', 'Rida Alami', NULL, 'artisan032@fixi.ma', '+212662000032', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-27 12:00:00'),
('u-art-033', 'Soukaina Filali', NULL, 'artisan033@fixi.ma', '+212662000033', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-16 12:00:00')
ON DUPLICATE KEY UPDATE `full_name` = VALUES(`full_name`), `account_status` = VALUES(`account_status`);

INSERT INTO `user` (`id`, `full_name`, `client_type`, `email`, `phone`, `password_hash`, `account_status`, `created_at`) VALUES
('u-art-034', 'Soufiane Lahlou', NULL, 'artisan034@fixi.ma', '+212662000034', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-09-25 12:00:00'),
('u-art-035', 'Reda Razi', NULL, 'artisan035@fixi.ma', '+212662000035', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-01 12:00:00'),
('u-art-036', 'Bouchra Alami', NULL, 'artisan036@fixi.ma', '+212662000036', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-13 12:00:00'),
('u-art-037', 'Zakaria Filali', NULL, 'artisan037@fixi.ma', '+212662000037', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-24 12:00:00'),
('u-art-038', 'Nabil Lahlou', NULL, 'artisan038@fixi.ma', '+212662000038', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-17 12:00:00'),
('u-art-039', 'Naima Razi', NULL, 'artisan039@fixi.ma', '+212662000039', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-10-18 12:00:00'),
('u-art-040', 'Youssef Alami', NULL, 'artisan040@fixi.ma', '+212662000040', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'PENDING', '2026-11-19 12:00:00'),
('u-art-041', 'Karim Filali', NULL, 'artisan041@fixi.ma', '+212662000041', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-11 12:00:00'),
('u-art-042', 'Meryem Lahlou', NULL, 'artisan042@fixi.ma', '+212662000042', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-20 12:00:00'),
('u-art-043', 'Amine Razi', NULL, 'artisan043@fixi.ma', '+212662000043', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'SUSPENDED', '2026-12-01 12:00:00'),
('u-art-044', 'Mehdi Alami', NULL, 'artisan044@fixi.ma', '+212662000044', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE', '2026-11-16 12:00:00')
ON DUPLICATE KEY UPDATE `full_name` = VALUES(`full_name`), `account_status` = VALUES(`account_status`);

-- 4. ROLES UTILISATEURS (user_role)
INSERT IGNORE INTO `user_role` (`user_id`, `role_code`, `assigned_at`) VALUES
('u-admin', 'ADMINISTRATOR', '2026-11-08 12:00:00'),
('u-client-sarah', 'CLIENT', '2026-11-08 12:00:00'),
('u-art-ahmed', 'ARTISAN', '2026-11-08 12:00:00'),
('u-art-fatima', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-youssef', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-omar', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-hicham', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-nadia', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-rachid', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-said', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-imane', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-khalid', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-mehdi', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-amina', 'ARTISAN', '2026-11-13 12:00:00'),
('u-admin-2', 'ADMINISTRATOR', '2026-11-16 12:00:00'),
('u-support-1', 'SUPPORT', '2026-11-16 12:00:00'),
('u-support-2', 'SUPPORT', '2026-11-16 12:00:00'),
('u-support-2', 'ADMINISTRATOR', '2026-11-16 12:00:00'),
('u-multi-1', 'CLIENT', '2026-11-16 12:00:00'),
('u-multi-1', 'ARTISAN', '2026-11-16 12:00:00'),
('u-client-001', 'CLIENT', '2026-10-09 09:00:00'),
('u-client-002', 'CLIENT', '2026-11-26 00:00:00'),
('u-client-003', 'CLIENT', '2026-11-23 06:00:00'),
('u-client-004', 'CLIENT', '2026-10-04 01:00:00'),
('u-client-005', 'CLIENT', '2026-11-21 19:00:00'),
('u-client-006', 'CLIENT', '2026-11-17 07:00:00'),
('u-client-007', 'CLIENT', '2026-10-24 05:00:00'),
('u-client-008', 'CLIENT', '2026-11-04 07:00:00'),
('u-client-009', 'CLIENT', '2026-10-22 12:00:00'),
('u-client-010', 'CLIENT', '2026-09-25 23:00:00'),
('u-client-011', 'CLIENT', '2026-11-02 09:00:00'),
('u-client-012', 'CLIENT', '2026-11-28 20:00:00'),
('u-client-013', 'CLIENT', '2026-09-26 00:00:00'),
('u-client-014', 'CLIENT', '2026-12-03 20:00:00'),
('u-client-015', 'CLIENT', '2026-11-23 16:00:00'),
('u-client-016', 'CLIENT', '2026-10-07 01:00:00'),
('u-client-017', 'CLIENT', '2026-11-21 12:00:00'),
('u-client-018', 'CLIENT', '2026-11-09 23:00:00'),
('u-client-019', 'CLIENT', '2026-09-25 12:00:00'),
('u-client-020', 'CLIENT', '2026-10-20 18:00:00');

INSERT IGNORE INTO `user_role` (`user_id`, `role_code`, `assigned_at`) VALUES
('u-client-021', 'CLIENT', '2026-10-02 04:00:00'),
('u-client-022', 'CLIENT', '2026-11-24 12:00:00'),
('u-client-023', 'CLIENT', '2026-12-02 19:00:00'),
('u-client-024', 'CLIENT', '2026-10-13 10:00:00'),
('u-client-025', 'CLIENT', '2026-11-14 19:00:00'),
('u-client-026', 'CLIENT', '2026-11-11 22:00:00'),
('u-client-027', 'CLIENT', '2026-11-25 11:00:00'),
('u-client-028', 'CLIENT', '2026-10-15 01:00:00'),
('u-client-029', 'CLIENT', '2026-12-03 03:00:00'),
('u-client-030', 'CLIENT', '2026-10-05 22:00:00'),
('u-client-031', 'CLIENT', '2026-11-18 12:00:00'),
('u-client-032', 'CLIENT', '2026-11-05 06:00:00'),
('u-client-033', 'CLIENT', '2026-11-30 20:00:00'),
('u-client-034', 'CLIENT', '2026-12-01 02:00:00'),
('u-client-035', 'CLIENT', '2026-12-05 18:00:00'),
('u-client-036', 'CLIENT', '2026-10-29 01:00:00'),
('u-client-037', 'CLIENT', '2026-10-24 12:00:00'),
('u-client-038', 'CLIENT', '2026-09-25 12:00:00'),
('u-client-039', 'CLIENT', '2026-12-07 11:00:00'),
('u-client-040', 'CLIENT', '2026-10-10 12:00:00'),
('u-client-041', 'CLIENT', '2026-09-16 15:00:00'),
('u-client-042', 'CLIENT', '2026-10-27 04:00:00'),
('u-client-043', 'CLIENT', '2026-10-14 11:00:00'),
('u-client-044', 'CLIENT', '2026-11-04 09:00:00'),
('u-client-045', 'CLIENT', '2026-10-29 18:00:00'),
('u-client-046', 'CLIENT', '2026-10-21 03:00:00'),
('u-client-047', 'CLIENT', '2026-11-10 16:00:00'),
('u-client-048', 'CLIENT', '2026-10-15 20:00:00'),
('u-client-049', 'CLIENT', '2026-12-05 16:00:00'),
('u-client-050', 'CLIENT', '2026-09-13 05:00:00'),
('u-client-051', 'CLIENT', '2026-10-05 09:00:00'),
('u-client-052', 'CLIENT', '2026-11-28 02:00:00'),
('u-client-053', 'CLIENT', '2026-11-07 19:00:00'),
('u-client-054', 'CLIENT', '2026-11-24 09:00:00'),
('u-client-055', 'CLIENT', '2026-11-17 23:00:00'),
('u-client-056', 'CLIENT', '2026-10-22 14:00:00'),
('u-client-057', 'CLIENT', '2026-09-29 21:00:00'),
('u-client-058', 'CLIENT', '2026-10-05 06:00:00'),
('u-client-059', 'CLIENT', '2026-10-18 14:00:00'),
('u-client-060', 'CLIENT', '2026-10-11 12:00:00');

INSERT IGNORE INTO `user_role` (`user_id`, `role_code`, `assigned_at`) VALUES
('u-art-012', 'ARTISAN', '2026-11-08 12:00:00'),
('u-art-013', 'ARTISAN', '2026-09-25 12:00:00'),
('u-art-014', 'ARTISAN', '2026-12-01 12:00:00'),
('u-art-015', 'ARTISAN', '2026-11-17 12:00:00'),
('u-art-016', 'ARTISAN', '2026-11-14 12:00:00'),
('u-art-017', 'ARTISAN', '2026-12-01 12:00:00'),
('u-art-018', 'ARTISAN', '2026-11-17 12:00:00'),
('u-art-019', 'ARTISAN', '2026-10-20 12:00:00'),
('u-art-020', 'ARTISAN', '2026-11-02 12:00:00'),
('u-art-021', 'ARTISAN', '2026-11-26 12:00:00'),
('u-art-022', 'ARTISAN', '2026-09-20 12:00:00'),
('u-art-023', 'ARTISAN', '2026-11-24 12:00:00'),
('u-art-024', 'ARTISAN', '2026-11-26 12:00:00'),
('u-art-025', 'ARTISAN', '2026-11-09 12:00:00'),
('u-art-026', 'ARTISAN', '2026-11-09 12:00:00'),
('u-art-027', 'ARTISAN', '2026-10-08 12:00:00'),
('u-art-028', 'ARTISAN', '2026-10-03 12:00:00'),
('u-art-029', 'ARTISAN', '2026-12-03 12:00:00'),
('u-art-030', 'ARTISAN', '2026-11-30 12:00:00'),
('u-art-031', 'ARTISAN', '2026-10-01 12:00:00'),
('u-art-032', 'ARTISAN', '2026-09-27 12:00:00'),
('u-art-033', 'ARTISAN', '2026-11-16 12:00:00'),
('u-art-034', 'ARTISAN', '2026-09-25 12:00:00'),
('u-art-035', 'ARTISAN', '2026-10-01 12:00:00'),
('u-art-036', 'ARTISAN', '2026-11-13 12:00:00'),
('u-art-037', 'ARTISAN', '2026-10-24 12:00:00'),
('u-art-038', 'ARTISAN', '2026-10-17 12:00:00'),
('u-art-039', 'ARTISAN', '2026-10-18 12:00:00'),
('u-art-040', 'ARTISAN', '2026-11-19 12:00:00'),
('u-art-041', 'ARTISAN', '2026-11-11 12:00:00'),
('u-art-042', 'ARTISAN', '2026-11-20 12:00:00'),
('u-art-043', 'ARTISAN', '2026-12-01 12:00:00'),
('u-art-044', 'ARTISAN', '2026-11-16 12:00:00');

-- 5. PROFILS ARTISANS (artisan_profile)
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-ahmed', 'Ahmed El Amine', 'Plombier depuis 5 ans. Fuites, chauffe-eau, sanitaires et installations neuves. Devis gratuit et détaillé avant chaque intervention.', @ct_5, 5, 'VERIFIED', 4.80, 120, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-fatima', 'Fatima Zahra Alaoui', 'Électricienne certifiée : mise aux normes, tableaux électriques, éclairage et dépannage.', @ct_2, 4, 'VERIFIED', 4.70, 98, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-youssef', 'Youssef Bensli', 'Peinture intérieure et extérieure, enduits décoratifs et ravalement de façades.', @ct_6, 7, 'VERIFIED', 4.90, 170, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-omar', 'Omar Idrissi', 'Réparation d\'ordinateurs, installation de réseaux et récupération de données.', @ct_5, 6, 'VERIFIED', 4.60, 54, DATE_ADD(CURDATE(), INTERVAL 3 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-hicham', 'Hicham Tazi', 'Dépannage plomberie 7j/7, débouchage et recherche de fuites.', @ct_2, 9, 'VERIFIED', 4.50, 63, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-nadia', 'Nadia Chraibi', 'Installation et entretien de climatiseurs et pompes à chaleur, toutes marques.', @ct_4, 8, 'VERIFIED', 4.80, 41, DATE_ADD(CURDATE(), INTERVAL 4 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-rachid', 'Rachid Ouazzani', 'Menuiserie bois et aluminium, portes, placards sur mesure et fenêtres.', @ct_7, 11, 'VERIFIED', 4.75, 82, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-said', 'Saïd Amrani', 'Ouverture de portes sans dégâts, changement de serrures et blindage.', @ct_3, 12, 'VERIFIED', 4.85, 110, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-imane', 'Imane Berrada', 'Nettoyage complet d\'appartements, villas et fin de chantier.', @ct_1, 5, 'VERIFIED', 4.65, 47, DATE_ADD(CURDATE(), INTERVAL 2 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-khalid', 'Khalid Naciri', 'Petits travaux de bricolage, fixation TV, montage de meubles et joints.', @ct_5, 6, 'VERIFIED', 4.40, 35, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-mehdi', 'Mehdi Fassi', 'Pose de zellige traditionnel, faïence salle de bain et carrelage grand format.', @ct_15, 14, 'VERIFIED', 4.92, 93, DATE_ADD(CURDATE(), INTERVAL 5 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-amina', 'Amina Kettani', 'Aménagement d\'espaces verts, taille de haies et arrosage automatique.', @ct_13, 7, 'VERIFIED', 4.55, 29, DATE_ADD(CURDATE(), INTERVAL 3 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-multi-1', 'Hamza Bouazza', 'Technicien polyvalent en informatique et électricité domestique.', @ct_2, 4, 'VERIFIED', 4.60, 18, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-012', 'Chaimae Alami', 'Artisan spécialisé en plomberie à Casablanca avec 10 ans d\'expérience. Travail soigné et garanti.', @ct_2, 10, 'VERIFIED', 4.95, 88, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-013', 'Taha Filali', 'Artisan spécialisé en peinture à Casablanca avec 6 ans d\'expérience. Travail soigné et garanti.', @ct_2, 6, 'VERIFIED', 4.70, 45, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-014', 'Soufiane Lahlou', 'Artisan spécialisé en climatisation à Casablanca avec 8 ans d\'expérience. Travail soigné et garanti.', @ct_2, 8, 'VERIFIED', 4.85, 64, DATE_ADD(CURDATE(), INTERVAL 2 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-015', 'Asmae Razi', 'Artisan spécialisé en électricité à Rabat avec 12 ans d\'expérience. Travail soigné et garanti.', @ct_5, 12, 'VERIFIED', 4.90, 130, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-016', 'Ayoub Alami', 'Artisan spécialisé en menuiserie à Rabat avec 3 ans d\'expérience. Travail soigné et garanti.', @ct_5, 3, 'VERIFIED', 4.20, 19, DATE_ADD(CURDATE(), INTERVAL 4 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-017', 'Zakaria Filali', 'Artisan spécialisé en serrurerie à Rabat avec 7 ans d\'expérience. Travail soigné et garanti.', @ct_5, 7, 'VERIFIED', 4.65, 51, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-018', 'Samira Lahlou', 'Artisan spécialisé en plomberie à Marrakech avec 15 ans d\'expérience. Travail soigné et garanti.', @ct_4, 15, 'VERIFIED', 4.88, 102, DATE_ADD(CURDATE(), INTERVAL 14 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-019', 'Driss Razi', 'Artisan spécialisé en peinture à Marrakech avec 5 ans d\'expérience. Travail soigné et garanti.', @ct_4, 5, 'VERIFIED', 4.45, 33, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-020', 'Youssef Alami', 'Artisan spécialisé en électricité à Marrakech avec 9 ans d\'expérience. Travail soigné et garanti.', @ct_4, 9, 'VERIFIED', 4.78, 72, DATE_ADD(CURDATE(), INTERVAL 3 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-021', 'Kenza Filali', 'Artisan spécialisé en plomberie à Tanger avec 11 ans d\'expérience. Travail soigné et garanti.', @ct_7, 11, 'VERIFIED', 4.82, 67, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-022', 'Hamza Lahlou', 'Artisan spécialisé en climatisation à Tanger avec 6 ans d\'expérience. Travail soigné et garanti.', @ct_7, 6, 'VERIFIED', 4.55, 38, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-023', 'Amine Razi', 'Artisan spécialisé en informatique à Tanger avec 4 ans d\'expérience. Travail soigné et garanti.', @ct_7, 4, 'VERIFIED', 4.30, 21, DATE_ADD(CURDATE(), INTERVAL 5 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-024', 'Zineb Alami', 'Artisan spécialisé en plomberie à Fès avec 13 ans d\'expérience. Travail soigné et garanti.', @ct_3, 13, 'VERIFIED', 4.91, 95, DATE_ADD(CURDATE(), INTERVAL 2 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-025', 'Tariq Filali', 'Artisan spécialisé en électricité à Fès avec 8 ans d\'expérience. Travail soigné et garanti.', @ct_3, 8, 'VERIFIED', 4.60, 44, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-026', 'Anas Lahlou', 'Artisan spécialisé en climatisation à Agadir avec 16 ans d\'expérience. Travail soigné et garanti.', @ct_1, 16, 'VERIFIED', 4.87, 115, DATE_ADD(CURDATE(), INTERVAL 10 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-027', 'Ghita Razi', 'Artisan spécialisé en plomberie à Agadir avec 5 ans d\'expérience. Travail soigné et garanti.', @ct_1, 5, 'VERIFIED', 4.40, 27, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-028', 'Adil Alami', 'Artisan spécialisé en électricité à Salé avec 7 ans d\'expérience. Travail soigné et garanti.', @ct_6, 7, 'VERIFIED', 4.72, 58, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-029', 'Ismail Filali', 'Artisan spécialisé en maçonnerie à Témara avec 9 ans d\'expérience. Travail soigné et garanti.', @ct_8, 9, 'VERIFIED', 4.68, 49, DATE_ADD(CURDATE(), INTERVAL 2 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-030', 'Rania Lahlou', 'Artisan spécialisé en plomberie à Oujda avec 11 ans d\'expérience. Travail soigné et garanti.', @ct_19, 11, 'VERIFIED', 4.84, 76, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-031', 'Oussama Razi', 'Artisan spécialisé en peinture à Meknès avec 6 ans d\'expérience. Travail soigné et garanti.', @ct_15, 6, 'VERIFIED', 4.50, 31, DATE_ADD(CURDATE(), INTERVAL 3 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-032', 'Rida Alami', 'Artisan spécialisé en étanchéité à El Jadida avec 8 ans d\'expérience. Travail soigné et garanti.', @ct_11, 8, 'VERIFIED', 4.74, 53, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-033', 'Soukaina Filali', 'Artisan spécialisé en déménagement à Mohammédia avec 10 ans d\'expérience. Travail soigné et garanti.', @ct_16, 10, 'VERIFIED', 4.79, 62, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-034', 'Soufiane Lahlou', 'Artisan spécialisé en miroiterie à Safi avec 4 ans d\'expérience. Travail soigné et garanti.', @ct_20, 4, 'VERIFIED', 4.35, 16, DATE_ADD(CURDATE(), INTERVAL 6 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-035', 'Reda Razi', 'Artisan spécialisé en bricolage à Tétouan avec 7 ans d\'expérience. Travail soigné et garanti.', @ct_22, 7, 'VERIFIED', 4.62, 40, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-036', 'Bouchra Alami', 'Artisan spécialisé en maçonnerie à Casablanca avec 20 ans d\'expérience. Travail soigné et garanti.', @ct_2, 20, 'VERIFIED', 4.96, 145, NULL) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-037', 'Zakaria Filali', 'Artisan spécialisé en serrurerie à Settat avec 3 ans d\'expérience. Travail soigné et garanti.', @ct_21, 3, 'VERIFIED', 3.85, 14, DATE_ADD(CURDATE(), INTERVAL 2 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-038', 'Nabil Lahlou', 'Artisan spécialisé en informatique à Nador avec 2 ans d\'expérience. Travail soigné et garanti.', @ct_17, 2, 'VERIFIED', 2.90, 8, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-039', 'Naima Razi', 'Artisan spécialisé en plomberie à Rabat avec 2 ans d\'expérience. Travail soigné et garanti.', @ct_5, 2, 'PENDING', 0.00, 0, CURDATE()) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-040', 'Youssef Alami', 'Artisan spécialisé en électricité à Casablanca avec 3 ans d\'expérience. Travail soigné et garanti.', @ct_2, 3, 'PENDING', 0.00, 0, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-041', 'Karim Filali', 'Artisan spécialisé en carrelage à Fès avec 1 ans d\'expérience. Travail soigné et garanti.', @ct_3, 1, 'PENDING', 0.00, 0, DATE_ADD(CURDATE(), INTERVAL 5 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-042', 'Meryem Lahlou', 'Artisan spécialisé en bricolage à Agadir avec 1 ans d\'expérience. Travail soigné et garanti.', @ct_1, 1, 'REJECTED', 2.10, 3, DATE_ADD(CURDATE(), INTERVAL 14 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-043', 'Amine Razi', 'Artisan spécialisé en serrurerie à Tanger avec 6 ans d\'expérience. Travail soigné et garanti.', @ct_7, 6, 'SUSPENDED', 3.10, 12, DATE_ADD(CURDATE(), INTERVAL 14 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);
INSERT INTO `artisan_profile` (`user_id`, `display_name`, `description`, `city_id`, `years_of_experience`, `verification_status`, `average_rating`, `review_count`, `next_available_on`) VALUES ('u-art-044', 'Mehdi Alami', 'Artisan polyvalent basé à Essaouira, disponible pour divers chantiers.', @ct_12, 4, 'VERIFIED', 4.10, 5, DATE_ADD(CURDATE(), INTERVAL 1 DAY)) ON DUPLICATE KEY UPDATE `display_name` = VALUES(`display_name`), `description` = VALUES(`description`), `next_available_on` = VALUES(`next_available_on`);

-- 6. METIERS PAR ARTISAN (artisan_trade)
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-ahmed', @tr_1, 150.00, 300.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-fatima', @tr_2, 200.00, 400.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-youssef', @tr_3, 120.00, 250.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-omar', @tr_5, 180.00, 350.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-hicham', @tr_1, 130.00, 280.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-nadia', @tr_6, 300.00, 600.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-rachid', @tr_4, 220.00, 500.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-said', @tr_7, 150.00, 350.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-imane', @tr_14, 140.00, 320.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-khalid', @tr_8, 100.00, 220.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-mehdi', @tr_9, 160.00, 380.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-amina', @tr_15, 180.00, 420.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-multi-1', @tr_5, 150.00, 300.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-multi-1', @tr_2, 180.00, 350.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-012', @tr_1, 140.00, 290.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-012', @tr_8, 100.00, 220.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-013', @tr_3, 110.00, 240.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-014', @tr_6, 250.00, 550.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-015', @tr_2, 180.00, 380.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-015', @tr_8, 100.00, 220.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-016', @tr_4, 200.00, 450.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-017', @tr_7, 150.00, 320.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-018', @tr_1, 150.00, 350.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-018', @tr_8, 100.00, 220.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-019', @tr_3, 130.00, 260.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-020', @tr_2, 190.00, 410.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-021', @tr_1, 140.00, 300.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-022', @tr_6, 280.00, 580.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-023', @tr_5, 160.00, 320.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-024', @tr_1, 120.00, 260.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-025', @tr_2, 160.00, 340.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-026', @tr_6, 260.00, 520.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-027', @tr_1, 130.00, 270.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-028', @tr_2, 170.00, 360.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-029', @tr_12, 200.00, 500.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-030', @tr_1, 110.00, 240.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-031', @tr_3, 100.00, 220.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-032', @tr_11, 250.00, 600.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-033', @tr_10, 400.00, 1200.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-034', @tr_13, 150.00, 350.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-035', @tr_8, 100.00, 200.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-036', @tr_12, 300.00, 800.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-037', @tr_7, NULL, NULL);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-038', @tr_5, 150.00, 300.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-039', @tr_1, 120.00, 250.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-040', @tr_2, 160.00, 320.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-041', @tr_9, 150.00, 300.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-042', @tr_8, 90.00, 180.00);
INSERT IGNORE INTO `artisan_trade` (`artisan_id`, `trade_id`, `indicative_rate_min`, `indicative_rate_max`) VALUES ('u-art-043', @tr_7, 140.00, 280.00);

-- 7. ZONES COUVERTES (artisan_coverage)
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-ahmed', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-ahmed', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-ahmed', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-fatima', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-youssef', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-omar', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-hicham', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-nadia', @ct_4);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-rachid', @ct_7);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-said', @ct_3);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-imane', @ct_1);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-khalid', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-mehdi', @ct_15);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-amina', @ct_13);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-youssef', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-fatima', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-fatima', @ct_21);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-hicham', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-omar', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-omar', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-khalid', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-rachid', @ct_22);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-said', @ct_15);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-multi-1', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-multi-1', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-012', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-012', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-012', @ct_21);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-013', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-013', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-013', @ct_21);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-014', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-014', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-014', @ct_21);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-015', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-015', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-015', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-016', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-016', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-016', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-017', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-017', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-017', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-018', @ct_4);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-019', @ct_4);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-020', @ct_4);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-021', @ct_7);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-021', @ct_22);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-021', @ct_10);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-022', @ct_7);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-022', @ct_22);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-022', @ct_10);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-023', @ct_7);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-023', @ct_22);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-023', @ct_10);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-024', @ct_3);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-024', @ct_15);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-025', @ct_3);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-025', @ct_15);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-026', @ct_1);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-027', @ct_1);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-028', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-028', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-028', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-029', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-029', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-029', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-030', @ct_19);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-031', @ct_15);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-031', @ct_3);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-032', @ct_11);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-033', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-033', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-033', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-034', @ct_20);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-035', @ct_22);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-035', @ct_7);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-035', @ct_10);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-036', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-036', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-036', @ct_21);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-037', @ct_21);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-038', @ct_17);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-039', @ct_5);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-039', @ct_6);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-039', @ct_8);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-040', @ct_2);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-040', @ct_16);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-040', @ct_21);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-041', @ct_3);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-041', @ct_15);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-042', @ct_1);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-043', @ct_7);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-043', @ct_22);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-043', @ct_10);
INSERT IGNORE INTO `artisan_coverage` (`artisan_id`, `city_id`) VALUES ('u-art-044', @ct_12);

-- 8. DEMANDES DE SERVICE (service_request)
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`) VALUES
('req-fuite-evier', 'D-4587', 'u-client-sarah', @tr_1, @ct_6, 'Fuite d\'eau sous l\'évier', 'Une fuite au niveau du siphon de l\'évier de la cuisine, l\'eau coule en continu.', NULL, 'NORMAL', 400.00, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'DONE_BY_ARTISAN', 'u-art-ahmed', 350.00, DATE_SUB(NOW(), INTERVAL 6 DAY)),
('req-peinture-salon', 'D-4588', 'u-client-sarah', @tr_3, @ct_5, 'Peinture salon', 'Repeindre un salon de 25 m², murs et plafond, couleur blanc cassé.', NULL, 'NORMAL', 2500.00, DATE_ADD(CURDATE(), INTERVAL 5 DAY), 'SCHEDULED', 'u-art-youssef', 2400.00, DATE_SUB(NOW(), INTERVAL 9 DAY)),
('req-pc-panne', 'D-4589', 'u-client-sarah', @tr_5, @ct_5, 'Réparation ordinateur', 'L\'ordinateur portable ne s\'allume plus depuis hier, le voyant de charge reste éteint.', NULL, 'NORMAL', 500.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), 'IN_PROGRESS', 'u-art-omar', 450.00, DATE_SUB(NOW(), INTERVAL 3 DAY));

INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-001', 'D-4591', 'u-client-sarah', @tr_1, @ct_6, 'Remplacement chauffe-eau', 'Installation d\'un chauffe-eau électrique 80L avec dépose de l\'ancien appareil.', '11 Boulevard Zerktouni, Salé', 'NORMAL', 275.00, '2026-12-11', 'SENT', NULL, NULL, '2026-10-12 13:14:00', '2026-10-15 04:14:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-002', 'D-4592', 'u-client-sarah', @tr_1, @ct_8, 'Débouchage canalisation douche', 'Évacuation très lente dans la salle de bain principale malgré l\'utilisation d\'un furet.', '12 Rue de la Liberté, Témara', 'NORMAL', 350.00, '2026-12-19', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-26 05:27:00', '2026-11-28 08:27:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-003', 'D-4593', 'u-client-sarah', @tr_3, @ct_16, 'Peinture chambres enfants', 'Peinture acrylique sans odeur deux couleurs pastel dans deux chambres.', '13 Quartier Agdal, Mohammédia', 'NORMAL', 425.00, '2026-12-25', 'QUOTE_ACCEPTED', 'u-art-031', 417.98, '2026-11-29 22:37:00', '2026-12-01 00:37:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-004', 'D-4594', 'u-client-sarah', @tr_4, @ct_21, 'Réparation porte d\'entrée bois (Settat)', 'La porte frotte sur le carrelage et ferme difficilement, rabotage nécessaire.', '14 Hay Riad, Settat', 'URGENT', 500.00, '2026-12-27', 'SCHEDULED', 'u-art-rachid', 546.55, '2026-10-12 01:28:00', '2026-10-12 11:28:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-005', 'D-4595', 'u-client-sarah', @tr_5, @ct_4, 'Installation réseau Wi-Fi', 'Configuration d\'un routeur et de deux répéteurs mesh pour couvrir 3 étages.', NULL, 'NORMAL', 575.00, '2026-12-26', 'IN_PROGRESS', 'u-multi-1', 612.97, '2026-12-01 11:50:00', '2026-12-02 17:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-006', 'D-4596', 'u-client-sarah', @tr_6, @ct_9, 'Climatiseur ne refroidit plus', 'L\'unité intérieure souffle de l\'air tiède et affiche un code erreur E4.', '16 Avenue Hassan II, Beni Mellal', 'NORMAL', NULL, '2026-11-16', 'DONE_BY_ARTISAN', 'u-art-022', 512.63, '2026-11-03 02:53:00', '2026-11-05 18:53:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-007', 'D-4597', 'u-client-sarah', @tr_7, @ct_14, 'Réparation poignée baie vitrée', 'Le mécanisme de fermeture de la baie vitrée tourne dans le vide.', '17 Quartier Guéliz, Laâyoune', 'NORMAL', 725.00, '2026-11-15', 'VALIDATED', 'u-art-017', 795.11, '2026-11-17 23:24:00', '2026-11-20 05:24:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-008', 'D-4598', 'u-client-sarah', @tr_8, @ct_19, 'Montage meubles IKEA (Oujda)', 'Assemblage d\'une armoire 3 portes, d\'un lit double et de deux commodes.', '18 Résidence Al Amal, Oujda', 'URGENT', 800.00, '2026-12-02', 'CLOSED', 'u-art-018', 893.12, '2026-11-16 23:13:00', '2026-11-18 23:13:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-009', 'D-4599', 'u-client-sarah', @tr_9, @ct_2, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '19 Rue Oued Ziz, Casablanca', 'NORMAL', 875.00, '2026-11-16', 'EXPIRED', NULL, NULL, '2026-11-21 06:11:00', '2026-11-21 13:11:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-010', 'D-4600', 'u-client-sarah', @tr_10, @ct_7, 'Déménagement appartement 3 pièces', 'Transport de meubles et cartons avec protection et démontage lit/armoire.', NULL, 'NORMAL', 950.00, '2026-11-19', 'CANCELLED', NULL, NULL, '2026-11-12 17:09:00', '2026-11-15 13:09:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-011', 'D-4601', 'u-client-sarah', @tr_11, @ct_12, 'Étanchéité balcon', 'Application d\'une résine d\'étanchéité transparente sur carrelage.', '21 Boulevard Zerktouni, Essaouira', 'NORMAL', 1025.00, '2026-11-14', 'DISPUTED', 'u-art-032', 919.28, '2026-10-13 01:08:00', '2026-10-14 20:08:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-012', 'D-4602', 'u-client-sarah', @tr_1, @ct_5, 'Fuite robinet cuisine (Rabat)', 'Le mitigeur de la cuisine fuit au niveau de la base dès qu\'on ouvre l\'eau chaude.', '22 Rue de la Liberté, Rabat', 'URGENT', NULL, '2026-12-22', 'SENT', NULL, NULL, '2026-11-24 21:31:00', '2026-11-25 06:31:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-013', 'D-4603', 'u-client-sarah', @tr_1, @ct_6, 'Remplacement chauffe-eau', 'Installation d\'un chauffe-eau électrique 80L avec dépose de l\'ancien appareil.', '23 Quartier Agdal, Salé', 'NORMAL', 1175.00, '2026-12-22', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-21 03:30:00', '2026-10-21 19:30:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-014', 'D-4604', 'u-client-sarah', @tr_14, @ct_5, 'Grand ménage après travaux', 'Nettoyage complet vitres, sols, poussière de plâtre avant emménagement.', '24 Hay Riad, Rabat', 'NORMAL', 1250.00, '2026-12-12', 'QUOTE_ACCEPTED', 'u-art-imane', 1413.03, '2026-11-05 17:26:00', '2026-11-05 22:26:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-015', 'D-4605', 'u-client-sarah', @tr_15, @ct_10, 'Création pelouse et arrosage', 'Préparation du sol, gazon en rouleau et programmation goutte-à-goutte.', NULL, 'NORMAL', 1325.00, '2026-12-12', 'SCHEDULED', 'u-art-amina', 1242.05, '2026-12-04 07:42:00', '2026-12-05 03:42:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-016', 'D-4606', 'u-client-sarah', @tr_1, @ct_15, 'Fuite robinet cuisine (Meknès)', 'Le mitigeur de la cuisine fuit au niveau de la base dès qu\'on ouvre l\'eau chaude.', '26 Avenue Hassan II, Meknès', 'URGENT', 1400.00, '2026-12-17', 'IN_PROGRESS', 'u-art-ahmed', 1510.63, '2026-10-16 01:39:00', '2026-10-18 01:39:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-017', 'D-4607', 'u-client-sarah', @tr_2, @ct_20, 'Pose luminaires salon', 'Installation de 6 spots encastrables et d\'un lustre central dans le séjour.', '27 Quartier Guéliz, Safi', 'NORMAL', 1475.00, '2026-11-30', 'DONE_BY_ARTISAN', 'u-art-028', 1334.95, '2026-10-10 03:10:00', '2026-10-12 22:10:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-018', 'D-4608', 'u-client-sarah', @tr_1, @ct_5, 'Débouchage canalisation douche', 'Évacuation très lente dans la salle de bain principale malgré l\'utilisation d\'un furet.', '28 Résidence Al Amal, Rabat', 'NORMAL', NULL, '2026-12-06', 'VALIDATED', 'u-art-ahmed', 446.10, '2026-11-01 03:04:00', '2026-11-03 18:04:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-019', 'D-4609', 'u-client-sarah', @tr_1, @ct_6, 'Installation WC suspendu', 'Pose complète d\'un bâti-support et raccordement à l\'évacuation existante.', '29 Rue Oued Ziz, Salé', 'NORMAL', 1625.00, '2026-12-07', 'CLOSED', 'u-art-ahmed', 1526.70, '2026-10-13 15:08:00', '2026-10-15 09:08:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-020', 'D-4610', 'u-client-sarah', @tr_5, @ct_13, 'PC portable très lent (Kénitra)', 'Nettoyage complet, remplacement disque dur par SSD et réinstallation Windows.', NULL, 'URGENT', 1700.00, '2026-11-15', 'EXPIRED', NULL, NULL, '2026-10-16 02:21:00', '2026-10-19 00:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-021', 'D-4611', 'u-client-sarah', @tr_6, @ct_18, 'Installation clim inverter 12000 BTU', 'Pose d\'un climatiseur mural avec perçage et raccordement électrique.', '31 Boulevard Zerktouni, Ouarzazate', 'NORMAL', 1775.00, '2026-12-07', 'CANCELLED', NULL, NULL, '2026-11-19 14:16:00', '2026-11-20 15:16:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-022', 'D-4612', 'u-client-sarah', @tr_7, @ct_1, 'Installation verrou supplémentaire', 'Pose d\'un verrou haute sécurité sur la porte de service.', '32 Rue de la Liberté, Agadir', 'NORMAL', 1850.00, '2026-11-25', 'DISPUTED', 'u-art-017', 1775.05, '2026-10-30 11:20:00', '2026-10-31 13:20:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-023', 'D-4613', 'u-client-047', @tr_8, @ct_6, 'Refaire joints silicone salle de bain', 'Retrait des anciens joints noircis et pose de silicone sanitaire anti-moisissure.', '33 Quartier Agdal, Salé', 'NORMAL', 1925.00, '2026-12-20', 'SCHEDULED', 'u-art-018', 1822.15, '2026-11-24 22:23:00', '2026-11-26 22:23:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-024', 'D-4614', 'u-client-054', @tr_1, @ct_5, 'Fuite robinet cuisine (Rabat)', 'Le mitigeur de la cuisine fuit au niveau de la base dès qu\'on ouvre l\'eau chaude.', '34 Hay Riad, Rabat', 'URGENT', NULL, '2026-12-01', 'VALIDATED', 'u-art-ahmed', 514.66, '2026-12-02 08:11:00', '2026-12-03 10:11:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-025', 'D-4615', 'u-client-004', @tr_10, @ct_16, 'Transport canapé et électroménager', 'Déplacement d\'un salon complet vers un nouveau logement à 15 km.', NULL, 'NORMAL', 2075.00, '2026-12-03', 'CANCELLED', NULL, NULL, '2026-11-03 03:51:00', '2026-11-05 02:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-026', 'D-4616', 'u-client-011', @tr_11, @ct_21, 'Infiltration toiture terrasse', 'Apparition de traces d\'humidité au plafond après les dernières pluies.', '36 Avenue Hassan II, Settat', 'NORMAL', 2150.00, '2026-12-21', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-30 14:50:00', '2026-12-01 05:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-027', 'D-4617', 'u-client-018', @tr_12, @ct_4, 'Construction muret jardin', 'Montage d\'un muret en parpaings de 12 mètres avec enduit ciment.', '37 Quartier Guéliz, Marrakech', 'NORMAL', 2225.00, '2026-12-15', 'IN_PROGRESS', 'u-art-036', 2301.98, '2026-10-30 20:10:00', '2026-11-01 03:10:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-028', 'D-4618', 'u-client-025', @tr_1, @ct_6, 'Fuite robinet cuisine (Salé)', 'Le mitigeur de la cuisine fuit au niveau de la base dès qu\'on ouvre l\'eau chaude.', '38 Résidence Al Amal, Salé', 'URGENT', 2300.00, '2026-11-24', 'CLOSED', 'u-art-ahmed', 2325.90, '2026-11-12 07:14:00', '2026-11-14 08:14:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-029', 'D-4619', 'u-client-032', @tr_14, @ct_14, 'Nettoyage canapé et tapis', 'Injection-extraction sur un canapé d\'angle et deux grands tapis.', '39 Rue Oued Ziz, Laâyoune', 'NORMAL', 2375.00, '2026-12-02', 'DISPUTED', 'u-art-imane', 2240.60, '2026-10-29 13:19:00', '2026-10-31 04:19:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-030', 'D-4620', 'u-client-039', @tr_15, @ct_19, 'Taille haies et palmiers', 'Élagage de 4 palmiers et taille de la haie de clôture sur 40 mètres.', NULL, 'NORMAL', NULL, '2026-12-20', 'QUOTE_ACCEPTED', 'u-art-amina', 483.96, '2026-10-20 20:42:00', '2026-10-22 05:42:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-031', 'D-4621', 'u-client-046', @tr_1, @ct_2, 'Installation WC suspendu', 'Pose complète d\'un bâti-support et raccordement à l\'évacuation existante.', '41 Boulevard Zerktouni, Casablanca', 'NORMAL', 2525.00, '2026-12-07', 'DONE_BY_ARTISAN', 'u-art-ahmed', 2459.35, '2026-10-10 00:10:00', '2026-10-11 07:10:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-032', 'D-4622', 'u-client-053', @tr_2, @ct_7, 'Disjoncteur qui saute (Tanger)', 'Le différentiel se déclenche dès que le four et le chauffe-eau fonctionnent ensemble.', '42 Rue de la Liberté, Tanger', 'URGENT', 2600.00, '2026-11-09', 'EXPIRED', NULL, NULL, '2026-11-04 03:00:00', '2026-11-05 13:00:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-033', 'D-4623', 'u-client-003', @tr_3, @ct_12, 'Enduit décoratif entrée', 'Application d\'un enduit Stucco effet marbré sur le mur principal du hall.', '43 Quartier Agdal, Essaouira', 'NORMAL', 2675.00, '2026-12-16', 'SENT', NULL, NULL, '2026-11-19 00:18:00', '2026-11-19 08:18:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-034', 'D-4624', 'u-client-010', @tr_4, @ct_17, 'Pose fenêtres aluminium', 'Remplacement de deux anciennes fenêtres par du double vitrage aluminium.', '44 Hay Riad, Nador', 'NORMAL', 2750.00, '2026-12-26', 'SCHEDULED', 'u-art-rachid', 3112.69, '2026-11-25 17:33:00', '2026-11-27 06:33:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-035', 'D-4625', 'u-client-017', @tr_1, @ct_8, 'Installation WC suspendu', 'Pose complète d\'un bâti-support et raccordement à l\'évacuation existante.', NULL, 'NORMAL', 2825.00, '2026-11-22', 'VALIDATED', 'u-art-ahmed', 2943.50, '2026-11-24 14:08:00', '2026-11-27 02:08:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-036', 'D-4626', 'u-client-024', @tr_6, @ct_5, 'Entretien climatiseur split (Rabat)', 'Nettoyage des filtres, désinfection et contrôle de pression du gaz réfrigérant.', '46 Avenue Hassan II, Rabat', 'URGENT', NULL, '2026-11-16', 'CANCELLED', NULL, NULL, '2026-11-18 10:54:00', '2026-11-20 07:54:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-037', 'D-4627', 'u-client-031', @tr_7, @ct_10, 'Porte claquée sans clé', 'Ouverture rapide d\'une porte d\'appartement fermée au verrou simple.', '47 Quartier Guéliz, Chefchaouen', 'NORMAL', 2975.00, '2026-12-16', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-13 22:51:00', '2026-10-14 09:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-038', 'D-4628', 'u-client-038', @tr_8, @ct_15, 'Pose tringles à rideaux', 'Installation de 5 tringles doubles avec chevilles adaptées.', '48 Résidence Al Amal, Meknès', 'NORMAL', 250.00, '2026-12-21', 'IN_PROGRESS', 'u-art-018', 214.13, '2026-11-15 10:00:00', '2026-11-16 04:00:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-039', 'D-4629', 'u-client-045', @tr_9, @ct_20, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '49 Rue Oued Ziz, Safi', 'NORMAL', 325.00, '2026-11-28', 'CLOSED', 'u-art-mehdi', 334.58, '2026-10-13 16:12:00', '2026-10-14 03:12:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-040', 'D-4630', 'u-client-052', @tr_10, @ct_3, 'Déménagement appartement 3 pièces (Fès)', 'Transport de meubles et cartons avec protection et démontage lit/armoire.', NULL, 'URGENT', 400.00, '2026-12-07', 'DISPUTED', 'u-art-033', 418.12, '2026-11-19 23:58:00', '2026-11-20 07:58:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-041', 'D-4631', 'u-client-002', @tr_11, @ct_8, 'Étanchéité balcon', 'Application d\'une résine d\'étanchéité transparente sur carrelage.', '51 Boulevard Zerktouni, Témara', 'NORMAL', 475.00, '2026-12-22', 'QUOTE_ACCEPTED', 'u-art-032', 532.18, '2026-11-05 17:30:00', '2026-11-07 18:30:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-042', 'D-4632', 'u-client-009', @tr_12, @ct_13, 'Ouverture cloison brique', 'Démolition d\'une cloison non porteuse et évacuation des gravats.', '52 Rue de la Liberté, Kénitra', 'NORMAL', NULL, '2026-11-17', 'DONE_BY_ARTISAN', 'u-art-029', 489.84, '2026-10-16 03:37:00', '2026-10-18 16:37:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-043', 'D-4633', 'u-client-016', @tr_13, @ct_18, 'Pose paroi de douche en verre', 'Installation d\'une paroi vitrée sécurit 8mm avec profilé noir.', '53 Quartier Agdal, Ouarzazate', 'NORMAL', 625.00, '2026-11-13', 'EXPIRED', NULL, NULL, '2026-10-20 20:55:00', '2026-10-23 15:55:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-044', 'D-4634', 'u-client-023', @tr_14, @ct_1, 'Grand ménage après travaux (Agadir)', 'Nettoyage complet vitres, sols, poussière de plâtre avant emménagement.', '54 Hay Riad, Agadir', 'URGENT', 700.00, '2026-12-27', 'SENT', NULL, NULL, '2026-10-18 07:19:00', '2026-10-20 17:19:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-045', 'D-4635', 'u-client-030', @tr_15, @ct_6, 'Création pelouse et arrosage', 'Préparation du sol, gazon en rouleau et programmation goutte-à-goutte.', NULL, 'NORMAL', 775.00, '2026-12-12', 'SCHEDULED', 'u-art-amina', 721.73, '2026-10-20 01:07:00', '2026-10-22 12:07:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-046', 'D-4636', 'u-client-037', @tr_1, @ct_11, 'Débouchage canalisation douche', 'Évacuation très lente dans la salle de bain principale malgré l\'utilisation d\'un furet.', '56 Avenue Hassan II, El Jadida', 'NORMAL', 850.00, '2026-11-15', 'VALIDATED', 'u-art-ahmed', 737.77, '2026-11-15 22:06:00', '2026-11-18 11:06:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-047', 'D-4637', 'u-client-044', @tr_2, @ct_16, 'Prise murale défectueuse', 'Trois prises de la chambre ne sont plus alimentées suite à un court-circuit.', '57 Quartier Guéliz, Mohammédia', 'NORMAL', 925.00, '2026-11-14', 'CANCELLED', NULL, NULL, '2026-10-18 03:54:00', '2026-10-18 14:54:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-048', 'D-4638', 'u-client-051', @tr_3, @ct_21, 'Peinture complète appartement 80m² (Settat)', 'Rafraîchissement murs et plafonds en blanc mat lessivable, rebouchage fissures.', '58 Résidence Al Amal, Settat', 'URGENT', NULL, '2026-12-09', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-16 00:03:00', '2026-10-17 16:03:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-049', 'D-4639', 'u-client-001', @tr_4, @ct_4, 'Fabrication placard dressing', 'Dressing sur mesure en MDF stratifié avec portes coulissantes.', '59 Rue Oued Ziz, Marrakech', 'NORMAL', 1075.00, '2026-12-12', 'IN_PROGRESS', 'u-art-016', 1154.53, '2026-10-30 04:53:00', '2026-10-30 14:53:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-050', 'D-4640', 'u-client-008', @tr_5, @ct_9, 'Récupération données disque externe', 'Disque dur externe 1To non reconnu après une chute légère.', NULL, 'NORMAL', 1150.00, '2026-11-24', 'CLOSED', 'u-art-023', 1315.74, '2026-11-28 01:38:00', '2026-11-30 04:38:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-051', 'D-4641', 'u-client-015', @tr_6, @ct_14, 'Déplacement unité extérieure', 'Déplacer le bloc extérieur sur le balcon voisin avec rallonge cuivre.', '61 Boulevard Zerktouni, Laâyoune', 'NORMAL', 1225.00, '2026-11-25', 'DISPUTED', 'u-art-026', 1057.38, '2026-10-10 00:24:00', '2026-10-10 21:24:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-052', 'D-4642', 'u-client-022', @tr_7, @ct_19, 'Changement serrure porte blindée (Oujda)', 'Remplacement du cylindre suite à une perte de clés, besoin de 4 clés.', '62 Rue de la Liberté, Oujda', 'URGENT', 1300.00, '2026-12-27', 'QUOTE_ACCEPTED', 'u-art-017', 1227.92, '2026-10-16 14:08:00', '2026-10-17 08:08:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-053', 'D-4643', 'u-client-029', @tr_8, @ct_2, 'Fixation support TV mural', 'Perçage dans mur en béton et fixation d\'un téléviseur 65 pouces.', '63 Quartier Agdal, Casablanca', 'NORMAL', 1375.00, '2026-12-06', 'DONE_BY_ARTISAN', 'u-art-018', 1510.56, '2026-11-12 16:09:00', '2026-11-14 01:09:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-054', 'D-4644', 'u-client-036', @tr_9, @ct_7, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '64 Hay Riad, Tanger', 'NORMAL', NULL, '2026-11-11', 'EXPIRED', NULL, NULL, '2026-10-21 15:46:00', '2026-10-22 02:46:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-055', 'D-4645', 'u-client-043', @tr_10, @ct_12, 'Transport canapé et électroménager', 'Déplacement d\'un salon complet vers un nouveau logement à 15 km.', NULL, 'NORMAL', 1525.00, '2026-12-23', 'SENT', NULL, NULL, '2026-10-31 21:33:00', '2026-11-02 06:33:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-056', 'D-4646', 'u-client-050', @tr_11, @ct_17, 'Infiltration toiture terrasse (Nador)', 'Apparition de traces d\'humidité au plafond après les dernières pluies.', '66 Avenue Hassan II, Nador', 'URGENT', 1600.00, '2026-12-11', 'SCHEDULED', 'u-art-032', 1414.49, '2026-10-29 05:39:00', '2026-10-29 14:39:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-057', 'D-4647', 'u-client-sarah', @tr_12, @ct_22, 'Construction muret jardin', 'Montage d\'un muret en parpaings de 12 mètres avec enduit ciment.', '67 Quartier Guéliz, Tétouan', 'NORMAL', 1675.00, '2026-11-26', 'VALIDATED', 'u-art-036', 1767.96, '2026-11-08 00:40:00', '2026-11-08 12:40:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-058', 'D-4648', 'u-client-007', @tr_13, @ct_5, 'Remplacement vitre cassée', 'Vitrage simple 4mm fissuré sur une fenêtre de cuisine.', '68 Résidence Al Amal, Rabat', 'NORMAL', 1750.00, '2026-11-14', 'CANCELLED', NULL, NULL, '2026-10-23 03:12:00', '2026-10-24 04:12:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-059', 'D-4649', 'u-client-014', @tr_14, @ct_10, 'Nettoyage canapé et tapis', 'Injection-extraction sur un canapé d\'angle et deux grands tapis.', '69 Rue Oued Ziz, Chefchaouen', 'NORMAL', 1825.00, '2026-12-19', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-21 05:36:00', '2026-11-21 14:36:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-060', 'D-4650', 'u-client-021', @tr_15, @ct_15, 'Taille haies et palmiers (Meknès)', 'Élagage de 4 palmiers et taille de la haie de clôture sur 40 mètres.', NULL, 'URGENT', NULL, '2026-12-23', 'IN_PROGRESS', 'u-art-amina', 463.96, '2026-11-28 14:38:00', '2026-11-30 01:38:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-061', 'D-4651', 'u-client-028', @tr_1, @ct_20, 'Remplacement chauffe-eau', 'Installation d\'un chauffe-eau électrique 80L avec dépose de l\'ancien appareil.', '71 Boulevard Zerktouni, Safi', 'NORMAL', 1975.00, '2026-12-05', 'CLOSED', 'u-art-ahmed', 1959.03, '2026-10-15 02:12:00', '2026-10-15 18:12:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-062', 'D-4652', 'u-client-035', @tr_2, @ct_3, 'Mise aux normes tableau électrique', 'Remplacement d\'un vieux tableau à fusibles par un tableau modulaire neuf.', '72 Rue de la Liberté, Fès', 'NORMAL', 2050.00, '2026-11-20', 'DISPUTED', 'u-art-015', 1975.00, '2026-10-13 09:43:00', '2026-10-15 00:43:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-063', 'D-4653', 'u-client-042', @tr_3, @ct_8, 'Peinture chambres enfants', 'Peinture acrylique sans odeur deux couleurs pastel dans deux chambres.', '73 Quartier Agdal, Témara', 'NORMAL', 2125.00, '2026-12-20', 'QUOTE_ACCEPTED', 'u-art-031', 1973.66, '2026-11-08 13:51:00', '2026-11-10 00:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-064', 'D-4654', 'u-client-049', @tr_4, @ct_13, 'Réparation porte d\'entrée bois (Kénitra)', 'La porte frotte sur le carrelage et ferme difficilement, rabotage nécessaire.', '74 Hay Riad, Kénitra', 'URGENT', 2200.00, '2026-12-01', 'DONE_BY_ARTISAN', 'u-art-rachid', 1985.37, '2026-11-07 04:21:00', '2026-11-08 15:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-065', 'D-4655', 'u-client-058', @tr_5, @ct_18, 'Installation réseau Wi-Fi', 'Configuration d\'un routeur et de deux répéteurs mesh pour couvrir 3 étages.', NULL, 'NORMAL', 2275.00, '2026-11-24', 'EXPIRED', NULL, NULL, '2026-11-30 08:47:00', '2026-12-02 12:47:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-066', 'D-4656', 'u-client-006', @tr_6, @ct_1, 'Climatiseur ne refroidit plus', 'L\'unité intérieure souffle de l\'air tiède et affiche un code erreur E4.', '76 Avenue Hassan II, Agadir', 'NORMAL', NULL, '2026-12-17', 'SENT', NULL, NULL, '2026-11-15 15:58:00', '2026-11-15 19:58:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-067', 'D-4657', 'u-client-013', @tr_7, @ct_6, 'Réparation poignée baie vitrée', 'Le mécanisme de fermeture de la baie vitrée tourne dans le vide.', '77 Quartier Guéliz, Salé', 'NORMAL', 2425.00, '2026-12-19', 'SCHEDULED', 'u-art-017', 2549.79, '2026-10-18 11:51:00', '2026-10-21 01:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-068', 'D-4658', 'u-client-020', @tr_8, @ct_11, 'Montage meubles IKEA (El Jadida)', 'Assemblage d\'une armoire 3 portes, d\'un lit double et de deux commodes.', '78 Résidence Al Amal, El Jadida', 'URGENT', 2500.00, '2026-11-16', 'VALIDATED', 'u-art-018', 2775.73, '2026-10-18 10:27:00', '2026-10-18 17:27:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-069', 'D-4659', 'u-client-027', @tr_9, @ct_16, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '79 Rue Oued Ziz, Mohammédia', 'NORMAL', 2575.00, '2026-12-01', 'CANCELLED', NULL, NULL, '2026-10-10 05:53:00', '2026-10-10 12:53:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-070', 'D-4660', 'u-client-034', @tr_10, @ct_21, 'Déménagement appartement 3 pièces', 'Transport de meubles et cartons avec protection et démontage lit/armoire.', NULL, 'NORMAL', 2650.00, '2026-12-21', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-29 06:51:00', '2026-12-01 03:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-071', 'D-4661', 'u-client-041', @tr_11, @ct_4, 'Étanchéité balcon', 'Application d\'une résine d\'étanchéité transparente sur carrelage.', '81 Boulevard Zerktouni, Marrakech', 'NORMAL', 2725.00, '2026-12-22', 'IN_PROGRESS', 'u-art-032', 3039.72, '2026-11-12 10:30:00', '2026-11-14 03:30:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-072', 'D-4662', 'u-client-048', @tr_12, @ct_9, 'Ouverture cloison brique (Beni Mellal)', 'Démolition d\'une cloison non porteuse et évacuation des gravats.', '82 Rue de la Liberté, Beni Mellal', 'URGENT', NULL, '2026-12-07', 'CLOSED', 'u-art-029', 510.36, '2026-11-16 00:31:00', '2026-11-16 22:31:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-073', 'D-4663', 'u-client-057', @tr_13, @ct_14, 'Pose paroi de douche en verre', 'Installation d\'une paroi vitrée sécurit 8mm avec profilé noir.', '83 Quartier Agdal, Laâyoune', 'NORMAL', 2875.00, '2026-11-26', 'DISPUTED', 'u-art-034', 3133.91, '2026-11-30 15:10:00', '2026-12-01 09:10:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-074', 'D-4664', 'u-client-005', @tr_14, @ct_19, 'Grand ménage après travaux', 'Nettoyage complet vitres, sols, poussière de plâtre avant emménagement.', '84 Hay Riad, Oujda', 'NORMAL', 2950.00, '2026-12-09', 'QUOTE_ACCEPTED', 'u-art-imane', 2549.89, '2026-10-31 22:50:00', '2026-11-01 16:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-075', 'D-4665', 'u-client-012', @tr_15, @ct_2, 'Création pelouse et arrosage', 'Préparation du sol, gazon en rouleau et programmation goutte-à-goutte.', NULL, 'NORMAL', 225.00, '2026-11-18', 'DONE_BY_ARTISAN', 'u-art-amina', 250.94, '2026-10-13 22:55:00', '2026-10-14 13:55:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-076', 'D-4666', 'u-client-019', @tr_1, @ct_7, 'Fuite robinet cuisine (Tanger)', 'Le mitigeur de la cuisine fuit au niveau de la base dès qu\'on ouvre l\'eau chaude.', '86 Avenue Hassan II, Tanger', 'URGENT', 300.00, '2026-11-19', 'EXPIRED', NULL, NULL, '2026-11-25 02:18:00', '2026-11-25 15:18:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-077', 'D-4667', 'u-client-026', @tr_2, @ct_12, 'Pose luminaires salon', 'Installation de 6 spots encastrables et d\'un lustre central dans le séjour.', '87 Quartier Guéliz, Essaouira', 'NORMAL', 375.00, '2026-12-12', 'SENT', NULL, NULL, '2026-11-28 13:32:00', '2026-11-29 20:32:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-078', 'D-4668', 'u-client-033', @tr_3, @ct_17, 'Ravalement façade villa', 'Nettoyage haute pression et application peinture extérieure anti-humidité.', '88 Résidence Al Amal, Nador', 'NORMAL', NULL, '2026-12-22', 'SCHEDULED', 'u-art-019', 478.33, '2026-11-16 11:50:00', '2026-11-16 14:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-079', 'D-4669', 'u-client-040', @tr_4, @ct_22, 'Réglage charnières cuisine', 'Plusieurs portes de meubles hauts de cuisine sont décalées.', '89 Rue Oued Ziz, Tétouan', 'NORMAL', 525.00, '2026-11-27', 'VALIDATED', 'u-art-016', 591.68, '2026-11-16 06:20:00', '2026-11-16 10:20:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-080', 'D-4670', 'u-client-047', @tr_5, @ct_5, 'PC portable très lent (Rabat)', 'Nettoyage complet, remplacement disque dur par SSD et réinstallation Windows.', NULL, 'URGENT', 600.00, '2026-11-26', 'CANCELLED', NULL, NULL, '2026-11-23 11:33:00', '2026-11-26 08:33:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-081', 'D-4671', 'u-client-054', @tr_6, @ct_10, 'Installation clim inverter 12000 BTU', 'Pose d\'un climatiseur mural avec perçage et raccordement électrique.', '91 Boulevard Zerktouni, Chefchaouen', 'NORMAL', 675.00, '2026-12-20', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-12 06:21:00', '2026-10-14 19:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-082', 'D-4672', 'u-client-004', @tr_7, @ct_15, 'Installation verrou supplémentaire', 'Pose d\'un verrou haute sécurité sur la porte de service.', '92 Rue de la Liberté, Meknès', 'NORMAL', 750.00, '2026-12-16', 'IN_PROGRESS', 'u-art-017', 730.51, '2026-12-04 10:50:00', '2026-12-06 12:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-083', 'D-4673', 'u-client-011', @tr_8, @ct_20, 'Refaire joints silicone salle de bain', 'Retrait des anciens joints noircis et pose de silicone sanitaire anti-moisissure.', '93 Quartier Agdal, Safi', 'NORMAL', 825.00, '2026-11-28', 'CLOSED', 'u-art-018', 742.29, '2026-11-18 17:16:00', '2026-11-21 04:16:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-084', 'D-4674', 'u-client-018', @tr_9, @ct_3, 'Pose carrelage terrasse (Fès)', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '94 Hay Riad, Fès', 'URGENT', NULL, '2026-11-23', 'DISPUTED', 'u-art-mehdi', 481.11, '2026-10-16 23:48:00', '2026-10-18 18:48:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-085', 'D-4675', 'u-client-025', @tr_10, @ct_8, 'Transport canapé et électroménager', 'Déplacement d\'un salon complet vers un nouveau logement à 15 km.', NULL, 'NORMAL', 975.00, '2026-12-12', 'QUOTE_ACCEPTED', 'u-art-033', 936.90, '2026-11-25 18:04:00', '2026-11-27 05:04:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-086', 'D-4676', 'u-client-032', @tr_11, @ct_13, 'Infiltration toiture terrasse', 'Apparition de traces d\'humidité au plafond après les dernières pluies.', '96 Avenue Hassan II, Kénitra', 'NORMAL', 1050.00, '2026-12-07', 'DONE_BY_ARTISAN', 'u-art-032', 1054.03, '2026-11-09 19:22:00', '2026-11-12 15:22:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-087', 'D-4677', 'u-client-039', @tr_12, @ct_18, 'Construction muret jardin', 'Montage d\'un muret en parpaings de 12 mètres avec enduit ciment.', '97 Quartier Guéliz, Ouarzazate', 'NORMAL', 1125.00, '2026-11-16', 'EXPIRED', NULL, NULL, '2026-10-25 07:54:00', '2026-10-26 22:54:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-088', 'D-4678', 'u-client-046', @tr_13, @ct_1, 'Remplacement vitre cassée (Agadir)', 'Vitrage simple 4mm fissuré sur une fenêtre de cuisine.', '98 Résidence Al Amal, Agadir', 'URGENT', 1200.00, '2026-12-16', 'SENT', NULL, NULL, '2026-10-30 14:29:00', '2026-11-01 11:29:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-089', 'D-4679', 'u-client-053', @tr_14, @ct_6, 'Nettoyage canapé et tapis', 'Injection-extraction sur un canapé d\'angle et deux grands tapis.', '99 Rue Oued Ziz, Salé', 'NORMAL', 1275.00, '2026-12-17', 'SCHEDULED', 'u-art-imane', 1093.87, '2026-11-27 21:09:00', '2026-11-29 16:09:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-090', 'D-4680', 'u-client-003', @tr_15, @ct_11, 'Taille haies et palmiers', 'Élagage de 4 palmiers et taille de la haie de clôture sur 40 mètres.', NULL, 'NORMAL', NULL, '2026-11-25', 'VALIDATED', 'u-art-amina', 394.37, '2026-10-11 18:38:00', '2026-10-13 01:38:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-091', 'D-4681', 'u-client-010', @tr_1, @ct_16, 'Installation WC suspendu', 'Pose complète d\'un bâti-support et raccordement à l\'évacuation existante.', '11 Boulevard Zerktouni, Mohammédia', 'NORMAL', 1425.00, '2026-11-16', 'CANCELLED', NULL, NULL, '2026-11-30 15:13:00', '2026-12-03 11:13:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-092', 'D-4682', 'u-client-017', @tr_2, @ct_21, 'Disjoncteur qui saute (Settat)', 'Le différentiel se déclenche dès que le four et le chauffe-eau fonctionnent ensemble.', '12 Rue de la Liberté, Settat', 'URGENT', 1500.00, '2026-12-13', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-09 20:12:00', '2026-10-11 06:12:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-093', 'D-4683', 'u-client-024', @tr_3, @ct_4, 'Enduit décoratif entrée', 'Application d\'un enduit Stucco effet marbré sur le mur principal du hall.', '13 Quartier Agdal, Marrakech', 'NORMAL', 1575.00, '2026-12-23', 'IN_PROGRESS', 'u-art-013', 1772.59, '2026-11-12 10:13:00', '2026-11-14 10:13:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-094', 'D-4684', 'u-client-031', @tr_4, @ct_9, 'Pose fenêtres aluminium', 'Remplacement de deux anciennes fenêtres par du double vitrage aluminium.', '14 Hay Riad, Beni Mellal', 'NORMAL', 1650.00, '2026-11-18', 'CLOSED', 'u-art-rachid', 1461.42, '2026-10-11 18:57:00', '2026-10-14 03:57:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-095', 'D-4685', 'u-client-038', @tr_5, @ct_14, 'Montage PC bureau', 'Assemblage de composants neufs et installation des pilotes.', NULL, 'NORMAL', 1725.00, '2026-12-05', 'DISPUTED', 'u-art-038', 1830.06, '2026-11-09 11:35:00', '2026-11-10 06:35:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-096', 'D-4686', 'u-client-045', @tr_6, @ct_19, 'Entretien climatiseur split (Oujda)', 'Nettoyage des filtres, désinfection et contrôle de pression du gaz réfrigérant.', '16 Avenue Hassan II, Oujda', 'URGENT', NULL, '2026-12-14', 'QUOTE_ACCEPTED', 'u-art-nadia', 395.73, '2026-11-29 02:22:00', '2026-11-29 04:22:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-097', 'D-4687', 'u-client-052', @tr_7, @ct_2, 'Porte claquée sans clé', 'Ouverture rapide d\'une porte d\'appartement fermée au verrou simple.', '17 Quartier Guéliz, Casablanca', 'NORMAL', 1875.00, '2026-11-14', 'DONE_BY_ARTISAN', 'u-art-017', 1900.12, '2026-10-25 19:18:00', '2026-10-27 22:18:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-098', 'D-4688', 'u-client-002', @tr_8, @ct_7, 'Pose tringles à rideaux', 'Installation de 5 tringles doubles avec chevilles adaptées.', '18 Résidence Al Amal, Tanger', 'NORMAL', 1950.00, '2026-11-21', 'EXPIRED', NULL, NULL, '2026-10-14 07:34:00', '2026-10-15 00:34:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-099', 'D-4689', 'u-client-009', @tr_9, @ct_12, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '19 Rue Oued Ziz, Essaouira', 'NORMAL', 2025.00, '2026-12-16', 'SENT', NULL, NULL, '2026-10-19 11:55:00', '2026-10-21 17:55:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-100', 'D-4690', 'u-client-016', @tr_10, @ct_17, 'Déménagement appartement 3 pièces (Nador)', 'Transport de meubles et cartons avec protection et démontage lit/armoire.', NULL, 'URGENT', 2100.00, '2026-12-14', 'SCHEDULED', 'u-art-033', 2013.72, '2026-12-04 22:03:00', '2026-12-05 21:03:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-101', 'D-4691', 'u-client-023', @tr_11, @ct_22, 'Étanchéité balcon', 'Application d\'une résine d\'étanchéité transparente sur carrelage.', '21 Boulevard Zerktouni, Tétouan', 'NORMAL', 2175.00, '2026-11-14', 'VALIDATED', 'u-art-032', 2219.61, '2026-10-16 23:09:00', '2026-10-17 08:09:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-102', 'D-4692', 'u-client-030', @tr_12, @ct_5, 'Ouverture cloison brique', 'Démolition d\'une cloison non porteuse et évacuation des gravats.', '22 Rue de la Liberté, Rabat', 'NORMAL', NULL, '2026-11-20', 'CANCELLED', NULL, NULL, '2026-10-22 18:19:00', '2026-10-23 10:19:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-103', 'D-4693', 'u-client-037', @tr_13, @ct_10, 'Pose paroi de douche en verre', 'Installation d\'une paroi vitrée sécurit 8mm avec profilé noir.', '23 Quartier Agdal, Chefchaouen', 'NORMAL', 2325.00, '2026-12-18', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-13 06:14:00', '2026-10-13 15:14:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-104', 'D-4694', 'u-client-044', @tr_14, @ct_15, 'Grand ménage après travaux (Meknès)', 'Nettoyage complet vitres, sols, poussière de plâtre avant emménagement.', '24 Hay Riad, Meknès', 'URGENT', 2400.00, '2026-12-09', 'IN_PROGRESS', 'u-art-imane', 2527.60, '2026-11-18 16:39:00', '2026-11-19 08:39:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-105', 'D-4695', 'u-client-051', @tr_15, @ct_20, 'Création pelouse et arrosage', 'Préparation du sol, gazon en rouleau et programmation goutte-à-goutte.', NULL, 'NORMAL', 2475.00, '2026-11-20', 'CLOSED', 'u-art-amina', 2597.18, '2026-11-20 20:51:00', '2026-11-22 17:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-106', 'D-4696', 'u-client-001', @tr_1, @ct_3, 'Débouchage canalisation douche', 'Évacuation très lente dans la salle de bain principale malgré l\'utilisation d\'un furet.', '26 Avenue Hassan II, Fès', 'NORMAL', 2550.00, '2026-11-27', 'DISPUTED', 'u-art-ahmed', 2817.46, '2026-11-30 19:40:00', '2026-12-02 06:40:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-107', 'D-4697', 'u-client-008', @tr_2, @ct_8, 'Prise murale défectueuse', 'Trois prises de la chambre ne sont plus alimentées suite à un court-circuit.', '27 Quartier Guéliz, Témara', 'NORMAL', 2625.00, '2026-12-24', 'QUOTE_ACCEPTED', 'u-art-028', 2337.31, '2026-10-28 18:46:00', '2026-10-30 19:46:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-108', 'D-4698', 'u-client-015', @tr_3, @ct_13, 'Peinture complète appartement 80m² (Kénitra)', 'Rafraîchissement murs et plafonds en blanc mat lessivable, rebouchage fissures.', '28 Résidence Al Amal, Kénitra', 'URGENT', NULL, '2026-11-18', 'DONE_BY_ARTISAN', 'u-art-youssef', 404.03, '2026-11-03 00:55:00', '2026-11-03 14:55:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-109', 'D-4699', 'u-client-022', @tr_4, @ct_18, 'Fabrication placard dressing', 'Dressing sur mesure en MDF stratifié avec portes coulissantes.', '29 Rue Oued Ziz, Ouarzazate', 'NORMAL', 2775.00, '2026-11-20', 'EXPIRED', NULL, NULL, '2026-11-06 00:21:00', '2026-11-08 23:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-110', 'D-4700', 'u-client-029', @tr_5, @ct_1, 'Récupération données disque externe', 'Disque dur externe 1To non reconnu après une chute légère.', NULL, 'NORMAL', 2850.00, '2026-12-20', 'SENT', NULL, NULL, '2026-11-21 07:42:00', '2026-11-22 05:42:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-111', 'D-4701', 'u-client-036', @tr_6, @ct_6, 'Déplacement unité extérieure', 'Déplacer le bloc extérieur sur le balcon voisin avec rallonge cuivre.', '31 Boulevard Zerktouni, Salé', 'NORMAL', 2925.00, '2026-12-11', 'SCHEDULED', 'u-art-026', 2542.44, '2026-11-13 03:38:00', '2026-11-14 22:38:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-112', 'D-4702', 'u-client-043', @tr_7, @ct_11, 'Changement serrure porte blindée (El Jadida)', 'Remplacement du cylindre suite à une perte de clés, besoin de 4 clés.', '32 Rue de la Liberté, El Jadida', 'URGENT', 200.00, '2026-11-28', 'VALIDATED', 'u-art-017', 188.61, '2026-12-04 16:31:00', '2026-12-07 04:31:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-113', 'D-4703', 'u-client-050', @tr_8, @ct_16, 'Fixation support TV mural', 'Perçage dans mur en béton et fixation d\'un téléviseur 65 pouces.', '33 Quartier Agdal, Mohammédia', 'NORMAL', 275.00, '2026-11-29', 'CANCELLED', NULL, NULL, '2026-12-03 10:47:00', '2026-12-03 17:47:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-114', 'D-4704', 'u-client-sarah', @tr_9, @ct_21, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '34 Hay Riad, Settat', 'NORMAL', NULL, '2026-12-27', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-27 07:11:00', '2026-10-28 22:11:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-115', 'D-4705', 'u-client-007', @tr_10, @ct_4, 'Transport canapé et électroménager', 'Déplacement d\'un salon complet vers un nouveau logement à 15 km.', NULL, 'NORMAL', 425.00, '2026-12-17', 'IN_PROGRESS', 'u-art-033', 393.60, '2026-10-27 09:48:00', '2026-10-28 11:48:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-116', 'D-4706', 'u-client-014', @tr_11, @ct_9, 'Infiltration toiture terrasse (Beni Mellal)', 'Apparition de traces d\'humidité au plafond après les dernières pluies.', '36 Avenue Hassan II, Beni Mellal', 'URGENT', 500.00, '2026-12-06', 'CLOSED', 'u-art-032', 493.95, '2026-11-28 20:51:00', '2026-12-01 07:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-117', 'D-4707', 'u-client-021', @tr_12, @ct_14, 'Construction muret jardin', 'Montage d\'un muret en parpaings de 12 mètres avec enduit ciment.', '37 Quartier Guéliz, Laâyoune', 'NORMAL', 575.00, '2026-11-16', 'DISPUTED', 'u-art-036', 496.17, '2026-10-23 23:29:00', '2026-10-26 21:29:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-118', 'D-4708', 'u-client-028', @tr_13, @ct_19, 'Remplacement vitre cassée', 'Vitrage simple 4mm fissuré sur une fenêtre de cuisine.', '38 Résidence Al Amal, Oujda', 'NORMAL', 650.00, '2026-12-22', 'QUOTE_ACCEPTED', 'u-art-034', 579.01, '2026-10-29 17:22:00', '2026-10-31 13:22:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-119', 'D-4709', 'u-client-035', @tr_14, @ct_2, 'Nettoyage canapé et tapis', 'Injection-extraction sur un canapé d\'angle et deux grands tapis.', '39 Rue Oued Ziz, Casablanca', 'NORMAL', 725.00, '2026-12-05', 'DONE_BY_ARTISAN', 'u-art-imane', 747.47, '2026-11-13 18:06:00', '2026-11-15 01:06:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-120', 'D-4710', 'u-client-042', @tr_15, @ct_7, 'Taille haies et palmiers (Tanger)', 'Élagage de 4 palmiers et taille de la haie de clôture sur 40 mètres.', NULL, 'URGENT', NULL, '2026-11-27', 'EXPIRED', NULL, NULL, '2026-11-12 16:20:00', '2026-11-15 06:20:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-121', 'D-4711', 'u-client-049', @tr_1, @ct_12, 'Remplacement chauffe-eau', 'Installation d\'un chauffe-eau électrique 80L avec dépose de l\'ancien appareil.', '41 Boulevard Zerktouni, Essaouira', 'NORMAL', 875.00, '2026-12-15', 'SENT', NULL, NULL, '2026-11-28 17:31:00', '2026-11-30 22:31:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-122', 'D-4712', 'u-client-058', @tr_2, @ct_17, 'Mise aux normes tableau électrique', 'Remplacement d\'un vieux tableau à fusibles par un tableau modulaire neuf.', '42 Rue de la Liberté, Nador', 'NORMAL', 950.00, '2026-12-13', 'SCHEDULED', 'u-art-015', 980.96, '2026-11-28 18:07:00', '2026-11-30 05:07:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-123', 'D-4713', 'u-client-006', @tr_3, @ct_22, 'Peinture chambres enfants', 'Peinture acrylique sans odeur deux couleurs pastel dans deux chambres.', '43 Quartier Agdal, Tétouan', 'NORMAL', 1025.00, '2026-12-04', 'VALIDATED', 'u-art-031', 1136.58, '2026-10-19 23:14:00', '2026-10-21 01:14:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-124', 'D-4714', 'u-client-013', @tr_4, @ct_5, 'Réparation porte d\'entrée bois (Rabat)', 'La porte frotte sur le carrelage et ferme difficilement, rabotage nécessaire.', '44 Hay Riad, Rabat', 'URGENT', 1100.00, '2026-11-17', 'CANCELLED', NULL, NULL, '2026-12-05 02:56:00', '2026-12-07 15:56:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-125', 'D-4715', 'u-client-020', @tr_5, @ct_10, 'Installation réseau Wi-Fi', 'Configuration d\'un routeur et de deux répéteurs mesh pour couvrir 3 étages.', NULL, 'NORMAL', 1175.00, '2026-12-19', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-03 06:28:00', '2026-11-05 05:28:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-126', 'D-4716', 'u-client-027', @tr_6, @ct_15, 'Climatiseur ne refroidit plus', 'L\'unité intérieure souffle de l\'air tiède et affiche un code erreur E4.', '46 Avenue Hassan II, Meknès', 'NORMAL', NULL, '2026-12-10', 'IN_PROGRESS', 'u-art-022', 445.10, '2026-12-07 02:26:00', '2026-12-09 02:26:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-127', 'D-4717', 'u-client-034', @tr_7, @ct_20, 'Réparation poignée baie vitrée', 'Le mécanisme de fermeture de la baie vitrée tourne dans le vide.', '47 Quartier Guéliz, Safi', 'NORMAL', 1325.00, '2026-12-01', 'CLOSED', 'u-art-017', 1154.20, '2026-10-23 06:32:00', '2026-10-24 19:32:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-128', 'D-4718', 'u-client-041', @tr_8, @ct_3, 'Montage meubles IKEA (Fès)', 'Assemblage d\'une armoire 3 portes, d\'un lit double et de deux commodes.', '48 Résidence Al Amal, Fès', 'URGENT', 1400.00, '2026-11-30', 'DISPUTED', 'u-art-018', 1231.52, '2026-11-24 03:14:00', '2026-11-25 19:14:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-129', 'D-4719', 'u-client-048', @tr_9, @ct_8, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '49 Rue Oued Ziz, Témara', 'NORMAL', 1475.00, '2026-12-10', 'QUOTE_ACCEPTED', 'u-art-mehdi', 1306.06, '2026-10-21 05:26:00', '2026-10-23 04:26:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-130', 'D-4720', 'u-client-057', @tr_10, @ct_13, 'Déménagement appartement 3 pièces', 'Transport de meubles et cartons avec protection et démontage lit/armoire.', NULL, 'NORMAL', 1550.00, '2026-11-15', 'DONE_BY_ARTISAN', 'u-art-033', 1741.53, '2026-10-29 17:43:00', '2026-10-30 04:43:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-131', 'D-4721', 'u-client-005', @tr_11, @ct_18, 'Étanchéité balcon', 'Application d\'une résine d\'étanchéité transparente sur carrelage.', '51 Boulevard Zerktouni, Ouarzazate', 'NORMAL', 1625.00, '2026-11-12', 'EXPIRED', NULL, NULL, '2026-11-03 08:08:00', '2026-11-03 11:08:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-132', 'D-4722', 'u-client-012', @tr_12, @ct_1, 'Ouverture cloison brique (Agadir)', 'Démolition d\'une cloison non porteuse et évacuation des gravats.', '52 Rue de la Liberté, Agadir', 'URGENT', NULL, '2026-12-09', 'SENT', NULL, NULL, '2026-11-14 03:08:00', '2026-11-16 19:08:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-133', 'D-4723', 'u-client-019', @tr_13, @ct_6, 'Pose paroi de douche en verre', 'Installation d\'une paroi vitrée sécurit 8mm avec profilé noir.', '53 Quartier Agdal, Salé', 'NORMAL', 1775.00, '2026-12-18', 'SCHEDULED', 'u-art-034', 1776.72, '2026-11-15 10:21:00', '2026-11-17 22:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-134', 'D-4724', 'u-client-026', @tr_14, @ct_11, 'Grand ménage après travaux', 'Nettoyage complet vitres, sols, poussière de plâtre avant emménagement.', '54 Hay Riad, El Jadida', 'NORMAL', 1850.00, '2026-12-05', 'VALIDATED', 'u-art-imane', 2119.93, '2026-11-09 10:43:00', '2026-11-11 16:43:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-135', 'D-4725', 'u-client-033', @tr_15, @ct_16, 'Création pelouse et arrosage', 'Préparation du sol, gazon en rouleau et programmation goutte-à-goutte.', NULL, 'NORMAL', 1925.00, '2026-11-27', 'CANCELLED', NULL, NULL, '2026-11-13 04:33:00', '2026-11-15 14:33:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-136', 'D-4726', 'u-client-040', @tr_1, @ct_21, 'Fuite robinet cuisine (Settat)', 'Le mitigeur de la cuisine fuit au niveau de la base dès qu\'on ouvre l\'eau chaude.', '56 Avenue Hassan II, Settat', 'URGENT', 2000.00, '2026-12-19', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-16 01:42:00', '2026-10-16 13:42:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-137', 'D-4727', 'u-client-047', @tr_2, @ct_4, 'Pose luminaires salon', 'Installation de 6 spots encastrables et d\'un lustre central dans le séjour.', '57 Quartier Guéliz, Marrakech', 'NORMAL', 2075.00, '2026-12-15', 'IN_PROGRESS', 'u-art-028', 2092.22, '2026-10-15 14:15:00', '2026-10-17 21:15:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-138', 'D-4728', 'u-client-054', @tr_3, @ct_9, 'Ravalement façade villa', 'Nettoyage haute pression et application peinture extérieure anti-humidité.', '58 Résidence Al Amal, Beni Mellal', 'NORMAL', NULL, '2026-11-19', 'CLOSED', 'u-art-019', 433.93, '2026-10-15 19:21:00', '2026-10-16 11:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-139', 'D-4729', 'u-client-004', @tr_4, @ct_14, 'Réglage charnières cuisine', 'Plusieurs portes de meubles hauts de cuisine sont décalées.', '59 Rue Oued Ziz, Laâyoune', 'NORMAL', 2225.00, '2026-11-15', 'DISPUTED', 'u-art-016', 2434.09, '2026-11-11 09:51:00', '2026-11-14 00:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-140', 'D-4730', 'u-client-011', @tr_5, @ct_19, 'PC portable très lent (Oujda)', 'Nettoyage complet, remplacement disque dur par SSD et réinstallation Windows.', NULL, 'URGENT', 2300.00, '2026-12-24', 'QUOTE_ACCEPTED', 'u-art-omar', 2483.72, '2026-11-01 11:49:00', '2026-11-02 21:49:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-141', 'D-4731', 'u-client-018', @tr_6, @ct_2, 'Installation clim inverter 12000 BTU', 'Pose d\'un climatiseur mural avec perçage et raccordement électrique.', '61 Boulevard Zerktouni, Casablanca', 'NORMAL', 2375.00, '2026-11-24', 'DONE_BY_ARTISAN', 'u-art-014', 2020.45, '2026-11-07 23:04:00', '2026-11-09 16:04:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-142', 'D-4732', 'u-client-025', @tr_7, @ct_7, 'Installation verrou supplémentaire', 'Pose d\'un verrou haute sécurité sur la porte de service.', '62 Rue de la Liberté, Tanger', 'NORMAL', 2450.00, '2026-11-16', 'EXPIRED', NULL, NULL, '2026-10-19 15:14:00', '2026-10-21 20:14:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-143', 'D-4733', 'u-client-032', @tr_8, @ct_12, 'Refaire joints silicone salle de bain', 'Retrait des anciens joints noircis et pose de silicone sanitaire anti-moisissure.', '63 Quartier Agdal, Essaouira', 'NORMAL', 2525.00, '2026-12-16', 'SENT', NULL, NULL, '2026-11-07 13:43:00', '2026-11-08 18:43:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-144', 'D-4734', 'u-client-039', @tr_9, @ct_17, 'Pose carrelage terrasse (Nador)', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '64 Hay Riad, Nador', 'URGENT', NULL, '2026-12-13', 'SCHEDULED', 'u-art-mehdi', 425.50, '2026-11-18 13:02:00', '2026-11-18 15:02:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-145', 'D-4735', 'u-client-046', @tr_10, @ct_22, 'Transport canapé et électroménager', 'Déplacement d\'un salon complet vers un nouveau logement à 15 km.', NULL, 'NORMAL', 2675.00, '2026-11-22', 'VALIDATED', 'u-art-033', 2619.43, '2026-11-18 21:06:00', '2026-11-21 17:06:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-146', 'D-4736', 'u-client-053', @tr_11, @ct_5, 'Infiltration toiture terrasse', 'Apparition de traces d\'humidité au plafond après les dernières pluies.', '66 Avenue Hassan II, Rabat', 'NORMAL', 2750.00, '2026-11-17', 'CANCELLED', NULL, NULL, '2026-10-28 11:00:00', '2026-10-28 15:00:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-147', 'D-4737', 'u-client-003', @tr_12, @ct_10, 'Construction muret jardin', 'Montage d\'un muret en parpaings de 12 mètres avec enduit ciment.', '67 Quartier Guéliz, Chefchaouen', 'NORMAL', 2825.00, '2026-12-21', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-24 14:50:00', '2026-11-25 07:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-148', 'D-4738', 'u-client-010', @tr_13, @ct_15, 'Remplacement vitre cassée (Meknès)', 'Vitrage simple 4mm fissuré sur une fenêtre de cuisine.', '68 Résidence Al Amal, Meknès', 'URGENT', 2900.00, '2026-12-21', 'IN_PROGRESS', 'u-art-034', 2913.95, '2026-10-21 03:53:00', '2026-10-22 10:53:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-149', 'D-4739', 'u-client-017', @tr_14, @ct_20, 'Nettoyage canapé et tapis', 'Injection-extraction sur un canapé d\'angle et deux grands tapis.', '69 Rue Oued Ziz, Safi', 'NORMAL', 2975.00, '2026-12-02', 'CLOSED', 'u-art-imane', 3085.99, '2026-11-09 16:26:00', '2026-11-12 08:26:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-150', 'D-4740', 'u-client-024', @tr_15, @ct_3, 'Taille haies et palmiers', 'Élagage de 4 palmiers et taille de la haie de clôture sur 40 mètres.', NULL, 'NORMAL', NULL, '2026-11-24', 'DISPUTED', 'u-art-amina', 471.07, '2026-10-23 06:50:00', '2026-10-25 23:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-151', 'D-4741', 'u-client-031', @tr_1, @ct_8, 'Installation WC suspendu', 'Pose complète d\'un bâti-support et raccordement à l\'évacuation existante.', '71 Boulevard Zerktouni, Témara', 'NORMAL', 325.00, '2026-12-25', 'QUOTE_ACCEPTED', 'u-art-ahmed', 349.97, '2026-12-02 15:52:00', '2026-12-02 23:52:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-152', 'D-4742', 'u-client-038', @tr_2, @ct_13, 'Disjoncteur qui saute (Kénitra)', 'Le différentiel se déclenche dès que le four et le chauffe-eau fonctionnent ensemble.', '72 Rue de la Liberté, Kénitra', 'URGENT', 400.00, '2026-11-15', 'DONE_BY_ARTISAN', 'u-art-015', 349.89, '2026-11-06 19:24:00', '2026-11-08 05:24:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-153', 'D-4743', 'u-client-045', @tr_3, @ct_18, 'Enduit décoratif entrée', 'Application d\'un enduit Stucco effet marbré sur le mur principal du hall.', '73 Quartier Agdal, Ouarzazate', 'NORMAL', 475.00, '2026-11-12', 'EXPIRED', NULL, NULL, '2026-10-29 18:49:00', '2026-10-30 09:49:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-154', 'D-4744', 'u-client-052', @tr_4, @ct_1, 'Pose fenêtres aluminium', 'Remplacement de deux anciennes fenêtres par du double vitrage aluminium.', '74 Hay Riad, Agadir', 'NORMAL', 550.00, '2026-12-17', 'SENT', NULL, NULL, '2026-11-17 17:47:00', '2026-11-20 02:47:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-155', 'D-4745', 'u-client-002', @tr_5, @ct_6, 'Montage PC bureau', 'Assemblage de composants neufs et installation des pilotes.', NULL, 'NORMAL', 625.00, '2026-12-24', 'SCHEDULED', 'u-art-038', 569.68, '2026-10-18 19:30:00', '2026-10-19 12:30:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-156', 'D-4746', 'u-client-009', @tr_6, @ct_11, 'Entretien climatiseur split (El Jadida)', 'Nettoyage des filtres, désinfection et contrôle de pression du gaz réfrigérant.', '76 Avenue Hassan II, El Jadida', 'URGENT', NULL, '2026-12-01', 'VALIDATED', 'u-art-nadia', 420.06, '2026-10-31 16:21:00', '2026-11-02 11:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-157', 'D-4747', 'u-client-016', @tr_7, @ct_16, 'Porte claquée sans clé', 'Ouverture rapide d\'une porte d\'appartement fermée au verrou simple.', '77 Quartier Guéliz, Mohammédia', 'NORMAL', 775.00, '2026-11-24', 'CANCELLED', NULL, NULL, '2026-10-30 00:39:00', '2026-11-01 23:39:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-158', 'D-4748', 'u-client-023', @tr_8, @ct_21, 'Pose tringles à rideaux', 'Installation de 5 tringles doubles avec chevilles adaptées.', '78 Résidence Al Amal, Settat', 'NORMAL', 850.00, '2026-12-18', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-27 16:06:00', '2026-10-29 23:06:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-159', 'D-4749', 'u-client-030', @tr_9, @ct_4, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '79 Rue Oued Ziz, Marrakech', 'NORMAL', 925.00, '2026-12-20', 'IN_PROGRESS', 'u-art-mehdi', 901.98, '2026-11-13 06:53:00', '2026-11-16 04:53:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-160', 'D-4750', 'u-client-037', @tr_10, @ct_9, 'Déménagement appartement 3 pièces (Beni Mellal)', 'Transport de meubles et cartons avec protection et démontage lit/armoire.', NULL, 'URGENT', 1000.00, '2026-11-23', 'CLOSED', 'u-art-033', 882.46, '2026-11-24 16:21:00', '2026-11-25 15:21:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-161', 'D-4751', 'u-client-044', @tr_11, @ct_14, 'Étanchéité balcon', 'Application d\'une résine d\'étanchéité transparente sur carrelage.', '81 Boulevard Zerktouni, Laâyoune', 'NORMAL', 1075.00, '2026-11-25', 'DISPUTED', 'u-art-032', 1234.50, '2026-11-23 04:42:00', '2026-11-23 10:42:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-162', 'D-4752', 'u-client-051', @tr_12, @ct_19, 'Ouverture cloison brique', 'Démolition d\'une cloison non porteuse et évacuation des gravats.', '82 Rue de la Liberté, Oujda', 'NORMAL', NULL, '2026-12-09', 'QUOTE_ACCEPTED', 'u-art-029', 440.77, '2026-11-13 07:06:00', '2026-11-14 23:06:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-163', 'D-4753', 'u-client-001', @tr_13, @ct_2, 'Pose paroi de douche en verre', 'Installation d\'une paroi vitrée sécurit 8mm avec profilé noir.', '83 Quartier Agdal, Casablanca', 'NORMAL', 1225.00, '2026-11-18', 'DONE_BY_ARTISAN', 'u-art-034', 1244.58, '2026-11-18 16:16:00', '2026-11-20 13:16:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-164', 'D-4754', 'u-client-008', @tr_14, @ct_7, 'Grand ménage après travaux (Tanger)', 'Nettoyage complet vitres, sols, poussière de plâtre avant emménagement.', '84 Hay Riad, Tanger', 'URGENT', 1300.00, '2026-11-17', 'EXPIRED', NULL, NULL, '2026-11-17 13:55:00', '2026-11-17 20:55:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-165', 'D-4755', 'u-client-015', @tr_15, @ct_12, 'Création pelouse et arrosage', 'Préparation du sol, gazon en rouleau et programmation goutte-à-goutte.', NULL, 'NORMAL', 1375.00, '2026-12-17', 'SENT', NULL, NULL, '2026-10-31 07:08:00', '2026-11-01 13:08:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-166', 'D-4756', 'u-client-022', @tr_1, @ct_17, 'Débouchage canalisation douche', 'Évacuation très lente dans la salle de bain principale malgré l\'utilisation d\'un furet.', '86 Avenue Hassan II, Nador', 'NORMAL', 1450.00, '2026-12-15', 'SCHEDULED', 'u-art-ahmed', 1392.83, '2026-11-01 13:48:00', '2026-11-01 23:48:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-167', 'D-4757', 'u-client-029', @tr_2, @ct_22, 'Prise murale défectueuse', 'Trois prises de la chambre ne sont plus alimentées suite à un court-circuit.', '87 Quartier Guéliz, Tétouan', 'NORMAL', 1525.00, '2026-11-17', 'VALIDATED', 'u-art-028', 1690.85, '2026-11-21 20:51:00', '2026-11-22 03:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-168', 'D-4758', 'u-client-036', @tr_3, @ct_5, 'Peinture complète appartement 80m² (Rabat)', 'Rafraîchissement murs et plafonds en blanc mat lessivable, rebouchage fissures.', '88 Résidence Al Amal, Rabat', 'URGENT', NULL, '2026-12-06', 'CANCELLED', NULL, NULL, '2026-11-08 07:19:00', '2026-11-08 16:19:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-169', 'D-4759', 'u-client-043', @tr_4, @ct_10, 'Fabrication placard dressing', 'Dressing sur mesure en MDF stratifié avec portes coulissantes.', '89 Rue Oued Ziz, Chefchaouen', 'NORMAL', 1675.00, '2026-12-11', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-29 01:57:00', '2026-12-01 23:57:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-170', 'D-4760', 'u-client-050', @tr_5, @ct_15, 'Récupération données disque externe', 'Disque dur externe 1To non reconnu après une chute légère.', NULL, 'NORMAL', 1750.00, '2026-12-11', 'IN_PROGRESS', 'u-art-023', 1881.94, '2026-11-22 13:49:00', '2026-11-23 08:49:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-171', 'D-4761', 'u-client-sarah', @tr_6, @ct_20, 'Déplacement unité extérieure', 'Déplacer le bloc extérieur sur le balcon voisin avec rallonge cuivre.', '91 Boulevard Zerktouni, Safi', 'NORMAL', 1825.00, '2026-11-14', 'CLOSED', 'u-art-026', 1974.22, '2026-10-16 17:50:00', '2026-10-17 17:50:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-172', 'D-4762', 'u-client-007', @tr_7, @ct_3, 'Changement serrure porte blindée (Fès)', 'Remplacement du cylindre suite à une perte de clés, besoin de 4 clés.', '92 Rue de la Liberté, Fès', 'URGENT', 1900.00, '2026-11-21', 'DISPUTED', 'u-art-017', 1894.60, '2026-11-24 07:05:00', '2026-11-24 18:05:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-173', 'D-4763', 'u-client-014', @tr_8, @ct_8, 'Fixation support TV mural', 'Perçage dans mur en béton et fixation d\'un téléviseur 65 pouces.', '93 Quartier Agdal, Témara', 'NORMAL', 1975.00, '2026-12-13', 'QUOTE_ACCEPTED', 'u-art-018', 1904.77, '2026-11-14 19:00:00', '2026-11-16 15:00:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-174', 'D-4764', 'u-client-021', @tr_9, @ct_13, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '94 Hay Riad, Kénitra', 'NORMAL', NULL, '2026-12-05', 'DONE_BY_ARTISAN', 'u-art-mehdi', 482.20, '2026-11-16 03:25:00', '2026-11-16 05:25:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-175', 'D-4765', 'u-client-028', @tr_10, @ct_18, 'Transport canapé et électroménager', 'Déplacement d\'un salon complet vers un nouveau logement à 15 km.', NULL, 'NORMAL', 2125.00, '2026-11-21', 'EXPIRED', NULL, NULL, '2026-11-08 11:03:00', '2026-11-09 01:03:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-176', 'D-4766', 'u-client-035', @tr_11, @ct_1, 'Infiltration toiture terrasse (Agadir)', 'Apparition de traces d\'humidité au plafond après les dernières pluies.', '96 Avenue Hassan II, Agadir', 'URGENT', 2200.00, '2026-12-14', 'SENT', NULL, NULL, '2026-10-10 00:35:00', '2026-10-10 06:35:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-177', 'D-4767', 'u-client-042', @tr_12, @ct_6, 'Construction muret jardin', 'Montage d\'un muret en parpaings de 12 mètres avec enduit ciment.', '97 Quartier Guéliz, Salé', 'NORMAL', 2275.00, '2026-12-12', 'SCHEDULED', 'u-art-036', 2023.25, '2026-10-28 09:13:00', '2026-10-29 19:13:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-178', 'D-4768', 'u-client-049', @tr_13, @ct_11, 'Remplacement vitre cassée', 'Vitrage simple 4mm fissuré sur une fenêtre de cuisine.', '98 Résidence Al Amal, El Jadida', 'NORMAL', 2350.00, '2026-11-14', 'VALIDATED', 'u-art-034', 2650.64, '2026-10-19 08:35:00', '2026-10-21 13:35:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-179', 'D-4769', 'u-client-058', @tr_14, @ct_16, 'Nettoyage canapé et tapis', 'Injection-extraction sur un canapé d\'angle et deux grands tapis.', '99 Rue Oued Ziz, Mohammédia', 'NORMAL', 2425.00, '2026-11-25', 'CANCELLED', NULL, NULL, '2026-11-23 19:13:00', '2026-11-25 00:13:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-180', 'D-4770', 'u-client-006', @tr_15, @ct_21, 'Taille haies et palmiers (Settat)', 'Élagage de 4 palmiers et taille de la haie de clôture sur 40 mètres.', NULL, 'URGENT', NULL, '2026-12-17', 'QUOTE_RECEIVED', NULL, NULL, '2026-10-17 05:20:00', '2026-10-20 02:20:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-181', 'D-4771', 'u-client-013', @tr_1, @ct_4, 'Remplacement chauffe-eau', 'Installation d\'un chauffe-eau électrique 80L avec dépose de l\'ancien appareil.', '11 Boulevard Zerktouni, Marrakech', 'NORMAL', 2575.00, '2026-12-13', 'IN_PROGRESS', 'u-art-ahmed', 2835.85, '2026-11-12 16:57:00', '2026-11-14 23:57:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-182', 'D-4772', 'u-client-020', @tr_2, @ct_9, 'Mise aux normes tableau électrique', 'Remplacement d\'un vieux tableau à fusibles par un tableau modulaire neuf.', '12 Rue de la Liberté, Beni Mellal', 'NORMAL', 2650.00, '2026-12-05', 'CLOSED', 'u-art-015', 2821.13, '2026-10-25 13:19:00', '2026-10-26 14:19:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-183', 'D-4773', 'u-client-027', @tr_3, @ct_14, 'Peinture chambres enfants', 'Peinture acrylique sans odeur deux couleurs pastel dans deux chambres.', '13 Quartier Agdal, Laâyoune', 'NORMAL', 2725.00, '2026-11-16', 'DISPUTED', 'u-art-031', 2935.67, '2026-11-03 02:47:00', '2026-11-05 22:47:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-184', 'D-4774', 'u-client-034', @tr_4, @ct_19, 'Réparation porte d\'entrée bois (Oujda)', 'La porte frotte sur le carrelage et ferme difficilement, rabotage nécessaire.', '14 Hay Riad, Oujda', 'URGENT', 2800.00, '2026-12-23', 'QUOTE_ACCEPTED', 'u-art-rachid', 3053.12, '2026-11-20 11:35:00', '2026-11-22 16:35:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-185', 'D-4775', 'u-client-041', @tr_5, @ct_2, 'Installation réseau Wi-Fi', 'Configuration d\'un routeur et de deux répéteurs mesh pour couvrir 3 étages.', NULL, 'NORMAL', 2875.00, '2026-12-04', 'DONE_BY_ARTISAN', 'u-multi-1', 2927.14, '2026-10-30 03:34:00', '2026-10-30 05:34:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-186', 'D-4776', 'u-client-048', @tr_6, @ct_7, 'Climatiseur ne refroidit plus', 'L\'unité intérieure souffle de l\'air tiède et affiche un code erreur E4.', '16 Avenue Hassan II, Tanger', 'NORMAL', NULL, '2026-11-22', 'EXPIRED', NULL, NULL, '2026-11-24 08:38:00', '2026-11-24 15:38:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-187', 'D-4777', 'u-client-057', @tr_7, @ct_12, 'Réparation poignée baie vitrée', 'Le mécanisme de fermeture de la baie vitrée tourne dans le vide.', '17 Quartier Guéliz, Essaouira', 'NORMAL', 225.00, '2026-12-22', 'SENT', NULL, NULL, '2026-11-24 13:38:00', '2026-11-27 12:38:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-188', 'D-4778', 'u-client-005', @tr_8, @ct_17, 'Montage meubles IKEA (Nador)', 'Assemblage d\'une armoire 3 portes, d\'un lit double et de deux commodes.', '18 Résidence Al Amal, Nador', 'URGENT', 300.00, '2026-12-26', 'SCHEDULED', 'u-art-018', 307.29, '2026-11-24 21:32:00', '2026-11-25 15:32:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-189', 'D-4779', 'u-client-012', @tr_9, @ct_22, 'Pose carrelage terrasse', 'Carrelage antidérapant extérieur sur 30 m² avec pente d\'évacuation.', '19 Rue Oued Ziz, Tétouan', 'NORMAL', 375.00, '2026-11-25', 'VALIDATED', 'u-art-mehdi', 400.65, '2026-12-02 08:04:00', '2026-12-02 20:04:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-190', 'D-4780', 'u-client-019', @tr_10, @ct_5, 'Déménagement appartement 3 pièces', 'Transport de meubles et cartons avec protection et démontage lit/armoire.', NULL, 'NORMAL', 450.00, '2026-11-25', 'CANCELLED', NULL, NULL, '2026-10-10 10:46:00', '2026-10-11 01:46:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-191', 'D-4781', 'u-client-026', @tr_11, @ct_10, 'Étanchéité balcon', 'Application d\'une résine d\'étanchéité transparente sur carrelage.', '21 Boulevard Zerktouni, Chefchaouen', 'NORMAL', 525.00, '2026-12-11', 'QUOTE_RECEIVED', NULL, NULL, '2026-11-14 05:11:00', '2026-11-14 12:11:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-192', 'D-4782', 'u-client-033', @tr_12, @ct_15, 'Ouverture cloison brique (Meknès)', 'Démolition d\'une cloison non porteuse et évacuation des gravats.', '22 Rue de la Liberté, Meknès', 'URGENT', NULL, '2026-12-12', 'IN_PROGRESS', 'u-art-029', 394.39, '2026-11-18 09:02:00', '2026-11-18 21:02:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-193', 'D-4783', 'u-client-040', @tr_13, @ct_20, 'Pose paroi de douche en verre', 'Installation d\'une paroi vitrée sécurit 8mm avec profilé noir.', '23 Quartier Agdal, Safi', 'NORMAL', 675.00, '2026-11-24', 'CLOSED', 'u-art-034', 584.24, '2026-10-27 18:27:00', '2026-10-28 10:27:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-194', 'D-4784', 'u-client-047', @tr_14, @ct_3, 'Grand ménage après travaux', 'Nettoyage complet vitres, sols, poussière de plâtre avant emménagement.', '24 Hay Riad, Fès', 'NORMAL', 750.00, '2026-12-04', 'DISPUTED', 'u-art-imane', 718.65, '2026-11-18 16:57:00', '2026-11-21 13:57:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-195', 'D-4785', 'u-client-054', @tr_15, @ct_8, 'Création pelouse et arrosage', 'Préparation du sol, gazon en rouleau et programmation goutte-à-goutte.', NULL, 'NORMAL', 825.00, '2026-12-10', 'QUOTE_ACCEPTED', 'u-art-amina', 754.25, '2026-11-02 00:22:00', '2026-11-03 05:22:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-196', 'D-4786', 'u-client-004', @tr_1, @ct_13, 'Fuite robinet cuisine (Kénitra)', 'Le mitigeur de la cuisine fuit au niveau de la base dès qu\'on ouvre l\'eau chaude.', '26 Avenue Hassan II, Kénitra', 'URGENT', 900.00, '2026-11-18', 'DONE_BY_ARTISAN', 'u-art-ahmed', 1031.36, '2026-11-20 16:19:00', '2026-11-22 02:19:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-197', 'D-4787', 'u-client-011', @tr_2, @ct_18, 'Pose luminaires salon', 'Installation de 6 spots encastrables et d\'un lustre central dans le séjour.', '27 Quartier Guéliz, Ouarzazate', 'NORMAL', 975.00, '2026-11-12', 'EXPIRED', NULL, NULL, '2026-12-02 23:51:00', '2026-12-04 18:51:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-198', 'D-4788', 'u-client-018', @tr_3, @ct_1, 'Ravalement façade villa', 'Nettoyage haute pression et application peinture extérieure anti-humidité.', '28 Résidence Al Amal, Agadir', 'NORMAL', NULL, '2026-12-14', 'SENT', NULL, NULL, '2026-12-05 12:00:00', '2026-12-07 19:00:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-199', 'D-4789', 'u-client-025', @tr_4, @ct_6, 'Réglage charnières cuisine', 'Plusieurs portes de meubles hauts de cuisine sont décalées.', '29 Rue Oued Ziz, Salé', 'NORMAL', 1125.00, '2026-12-23', 'SCHEDULED', 'u-art-016', 1273.66, '2026-11-27 23:09:00', '2026-11-30 18:09:00');
INSERT IGNORE INTO `service_request` (`id`, `reference`, `client_id`, `trade_id`, `city_id`, `title`, `description`, `address_line`, `urgency`, `budget`, `preferred_date`, `status`, `assigned_artisan_id`, `accepted_quote_total`, `created_at`, `updated_at`) VALUES ('req-200', 'D-4790', 'u-client-032', @tr_5, @ct_11, 'PC portable très lent (El Jadida)', 'Nettoyage complet, remplacement disque dur par SSD et réinstallation Windows.', NULL, 'URGENT', 1200.00, '2026-11-16', 'VALIDATED', 'u-art-omar', 1333.37, '2026-10-28 09:45:00', '2026-10-30 01:45:00');

-- 9. DESTINATAIRES (request_recipient)
INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-001', 'u-art-ahmed', '2026-10-12 13:19:00', NULL, 'PENDING'),
('req-001', 'u-art-hicham', '2026-10-12 13:19:00', '2026-10-12 15:14:00', 'PENDING'),
('req-001', 'u-art-012', '2026-10-12 13:19:00', '2026-10-12 16:14:00', 'PENDING'),
('req-002', 'u-art-ahmed', '2026-11-26 05:32:00', '2026-11-26 06:27:00', 'QUOTED'),
('req-002', 'u-art-hicham', '2026-11-26 05:32:00', '2026-11-26 07:27:00', 'PENDING'),
('req-002', 'u-art-012', '2026-11-26 05:32:00', '2026-11-26 08:27:00', 'DECLINED'),
('req-003', 'u-art-031', '2026-11-29 22:42:00', '2026-11-29 23:37:00', 'QUOTED'),
('req-003', 'u-art-youssef', '2026-11-29 22:42:00', '2026-11-30 00:37:00', 'DECLINED'),
('req-003', 'u-art-013', '2026-11-29 22:42:00', '2026-11-30 01:37:00', 'DECLINED'),
('req-004', 'u-art-rachid', '2026-10-12 01:33:00', '2026-10-12 02:28:00', 'QUOTED'),
('req-004', 'u-art-016', '2026-10-12 01:33:00', '2026-10-12 03:28:00', 'DECLINED'),
('req-005', 'u-multi-1', '2026-12-01 11:55:00', '2026-12-01 12:50:00', 'QUOTED'),
('req-005', 'u-art-omar', '2026-12-01 11:55:00', '2026-12-01 13:50:00', 'DECLINED'),
('req-005', 'u-art-023', '2026-12-01 11:55:00', '2026-12-01 14:50:00', 'DECLINED'),
('req-006', 'u-art-022', '2026-11-03 02:58:00', '2026-11-03 03:53:00', 'QUOTED'),
('req-006', 'u-art-nadia', '2026-11-03 02:58:00', '2026-11-03 04:53:00', 'DECLINED'),
('req-006', 'u-art-014', '2026-11-03 02:58:00', '2026-11-03 05:53:00', 'DECLINED'),
('req-007', 'u-art-017', '2026-11-17 23:29:00', '2026-11-18 00:24:00', 'QUOTED'),
('req-007', 'u-art-said', '2026-11-17 23:29:00', '2026-11-18 01:24:00', 'DECLINED'),
('req-007', 'u-art-037', '2026-11-17 23:29:00', '2026-11-18 02:24:00', 'DECLINED'),
('req-008', 'u-art-018', '2026-11-16 23:18:00', '2026-11-17 00:13:00', 'QUOTED'),
('req-008', 'u-art-khalid', '2026-11-16 23:18:00', '2026-11-17 01:13:00', 'DECLINED'),
('req-008', 'u-art-012', '2026-11-16 23:18:00', '2026-11-17 02:13:00', 'DECLINED'),
('req-009', 'u-art-mehdi', '2026-11-21 06:16:00', '2026-11-21 08:11:00', 'PENDING'),
('req-010', 'u-art-033', '2026-11-12 17:14:00', '2026-11-12 19:09:00', 'PENDING'),
('req-011', 'u-art-032', '2026-10-13 01:13:00', '2026-10-13 02:08:00', 'QUOTED'),
('req-012', 'u-art-ahmed', '2026-11-24 21:36:00', NULL, 'PENDING'),
('req-012', 'u-art-hicham', '2026-11-24 21:36:00', '2026-11-24 23:31:00', 'PENDING'),
('req-012', 'u-art-012', '2026-11-24 21:36:00', '2026-11-25 00:31:00', 'DECLINED'),
('req-013', 'u-art-ahmed', '2026-10-21 03:35:00', '2026-10-21 04:30:00', 'QUOTED'),
('req-013', 'u-art-hicham', '2026-10-21 03:35:00', '2026-10-21 05:30:00', 'PENDING'),
('req-013', 'u-art-012', '2026-10-21 03:35:00', '2026-10-21 06:30:00', 'DECLINED'),
('req-014', 'u-art-imane', '2026-11-05 17:31:00', '2026-11-05 18:26:00', 'QUOTED'),
('req-015', 'u-art-amina', '2026-12-04 07:47:00', '2026-12-04 08:42:00', 'QUOTED'),
('req-016', 'u-art-ahmed', '2026-10-16 01:44:00', '2026-10-16 02:39:00', 'QUOTED'),
('req-016', 'u-art-hicham', '2026-10-16 01:44:00', '2026-10-16 03:39:00', 'DECLINED'),
('req-016', 'u-art-012', '2026-10-16 01:44:00', '2026-10-16 04:39:00', 'DECLINED'),
('req-017', 'u-art-028', '2026-10-10 03:15:00', '2026-10-10 04:10:00', 'QUOTED'),
('req-017', 'u-art-fatima', '2026-10-10 03:15:00', '2026-10-10 05:10:00', 'DECLINED'),
('req-017', 'u-multi-1', '2026-10-10 03:15:00', '2026-10-10 06:10:00', 'DECLINED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-018', 'u-art-ahmed', '2026-11-01 03:09:00', '2026-11-01 04:04:00', 'QUOTED'),
('req-018', 'u-art-hicham', '2026-11-01 03:09:00', '2026-11-01 05:04:00', 'DECLINED'),
('req-018', 'u-art-012', '2026-11-01 03:09:00', '2026-11-01 06:04:00', 'DECLINED'),
('req-019', 'u-art-ahmed', '2026-10-13 15:13:00', '2026-10-13 16:08:00', 'QUOTED'),
('req-019', 'u-art-hicham', '2026-10-13 15:13:00', '2026-10-13 17:08:00', 'DECLINED'),
('req-019', 'u-art-012', '2026-10-13 15:13:00', '2026-10-13 18:08:00', 'DECLINED'),
('req-020', 'u-art-omar', '2026-10-16 02:26:00', '2026-10-16 04:21:00', 'PENDING'),
('req-020', 'u-multi-1', '2026-10-16 02:26:00', '2026-10-16 04:21:00', 'DECLINED'),
('req-020', 'u-art-023', '2026-10-16 02:26:00', '2026-10-16 04:21:00', 'DECLINED'),
('req-021', 'u-art-nadia', '2026-11-19 14:21:00', '2026-11-19 16:16:00', 'PENDING'),
('req-021', 'u-art-014', '2026-11-19 14:21:00', '2026-11-19 16:16:00', 'DECLINED'),
('req-021', 'u-art-022', '2026-11-19 14:21:00', '2026-11-19 16:16:00', 'DECLINED'),
('req-022', 'u-art-017', '2026-10-30 11:25:00', '2026-10-30 12:20:00', 'QUOTED'),
('req-022', 'u-art-said', '2026-10-30 11:25:00', '2026-10-30 13:20:00', 'DECLINED'),
('req-022', 'u-art-037', '2026-10-30 11:25:00', '2026-10-30 14:20:00', 'DECLINED'),
('req-023', 'u-art-018', '2026-11-24 22:28:00', '2026-11-24 23:23:00', 'QUOTED'),
('req-023', 'u-art-khalid', '2026-11-24 22:28:00', '2026-11-25 00:23:00', 'DECLINED'),
('req-023', 'u-art-012', '2026-11-24 22:28:00', '2026-11-25 01:23:00', 'DECLINED'),
('req-024', 'u-art-ahmed', '2026-12-02 08:16:00', '2026-12-02 09:11:00', 'QUOTED'),
('req-024', 'u-art-hicham', '2026-12-02 08:16:00', '2026-12-02 10:11:00', 'DECLINED'),
('req-024', 'u-art-012', '2026-12-02 08:16:00', '2026-12-02 11:11:00', 'DECLINED'),
('req-025', 'u-art-033', '2026-11-03 03:56:00', '2026-11-03 05:51:00', 'PENDING'),
('req-026', 'u-art-032', '2026-11-30 14:55:00', '2026-11-30 15:50:00', 'QUOTED'),
('req-027', 'u-art-036', '2026-10-30 20:15:00', '2026-10-30 21:10:00', 'QUOTED'),
('req-027', 'u-art-029', '2026-10-30 20:15:00', '2026-10-30 22:10:00', 'DECLINED'),
('req-028', 'u-art-ahmed', '2026-11-12 07:19:00', '2026-11-12 08:14:00', 'QUOTED'),
('req-028', 'u-art-hicham', '2026-11-12 07:19:00', '2026-11-12 09:14:00', 'DECLINED'),
('req-028', 'u-art-012', '2026-11-12 07:19:00', '2026-11-12 10:14:00', 'DECLINED'),
('req-029', 'u-art-imane', '2026-10-29 13:24:00', '2026-10-29 14:19:00', 'QUOTED'),
('req-030', 'u-art-amina', '2026-10-20 20:47:00', '2026-10-20 21:42:00', 'QUOTED'),
('req-031', 'u-art-ahmed', '2026-10-10 00:15:00', '2026-10-10 01:10:00', 'QUOTED'),
('req-031', 'u-art-hicham', '2026-10-10 00:15:00', '2026-10-10 02:10:00', 'DECLINED'),
('req-031', 'u-art-012', '2026-10-10 00:15:00', '2026-10-10 03:10:00', 'DECLINED'),
('req-032', 'u-art-fatima', '2026-11-04 03:05:00', '2026-11-04 05:00:00', 'PENDING'),
('req-032', 'u-multi-1', '2026-11-04 03:05:00', '2026-11-04 05:00:00', 'DECLINED'),
('req-032', 'u-art-015', '2026-11-04 03:05:00', '2026-11-04 05:00:00', 'DECLINED'),
('req-033', 'u-art-youssef', '2026-11-19 00:23:00', NULL, 'PENDING'),
('req-033', 'u-art-013', '2026-11-19 00:23:00', '2026-11-19 02:18:00', 'PENDING'),
('req-033', 'u-art-019', '2026-11-19 00:23:00', '2026-11-19 03:18:00', 'PENDING'),
('req-034', 'u-art-rachid', '2026-11-25 17:38:00', '2026-11-25 18:33:00', 'QUOTED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-034', 'u-art-016', '2026-11-25 17:38:00', '2026-11-25 19:33:00', 'DECLINED'),
('req-035', 'u-art-ahmed', '2026-11-24 14:13:00', '2026-11-24 15:08:00', 'QUOTED'),
('req-035', 'u-art-hicham', '2026-11-24 14:13:00', '2026-11-24 16:08:00', 'DECLINED'),
('req-035', 'u-art-012', '2026-11-24 14:13:00', '2026-11-24 17:08:00', 'DECLINED'),
('req-036', 'u-art-nadia', '2026-11-18 10:59:00', '2026-11-18 12:54:00', 'PENDING'),
('req-036', 'u-art-014', '2026-11-18 10:59:00', '2026-11-18 12:54:00', 'DECLINED'),
('req-036', 'u-art-022', '2026-11-18 10:59:00', '2026-11-18 12:54:00', 'DECLINED'),
('req-037', 'u-art-said', '2026-10-13 22:56:00', '2026-10-13 23:51:00', 'QUOTED'),
('req-037', 'u-art-017', '2026-10-13 22:56:00', '2026-10-14 00:51:00', 'PENDING'),
('req-037', 'u-art-037', '2026-10-13 22:56:00', '2026-10-14 01:51:00', 'DECLINED'),
('req-038', 'u-art-018', '2026-11-15 10:05:00', '2026-11-15 11:00:00', 'QUOTED'),
('req-038', 'u-art-khalid', '2026-11-15 10:05:00', '2026-11-15 12:00:00', 'DECLINED'),
('req-038', 'u-art-012', '2026-11-15 10:05:00', '2026-11-15 13:00:00', 'DECLINED'),
('req-039', 'u-art-mehdi', '2026-10-13 16:17:00', '2026-10-13 17:12:00', 'QUOTED'),
('req-040', 'u-art-033', '2026-11-20 00:03:00', '2026-11-20 00:58:00', 'QUOTED'),
('req-041', 'u-art-032', '2026-11-05 17:35:00', '2026-11-05 18:30:00', 'QUOTED'),
('req-042', 'u-art-029', '2026-10-16 03:42:00', '2026-10-16 04:37:00', 'QUOTED'),
('req-042', 'u-art-036', '2026-10-16 03:42:00', '2026-10-16 05:37:00', 'DECLINED'),
('req-043', 'u-art-034', '2026-10-20 21:00:00', '2026-10-20 22:55:00', 'PENDING'),
('req-044', 'u-art-imane', '2026-10-18 07:24:00', NULL, 'PENDING'),
('req-045', 'u-art-amina', '2026-10-20 01:12:00', '2026-10-20 02:07:00', 'QUOTED'),
('req-046', 'u-art-ahmed', '2026-11-15 22:11:00', '2026-11-15 23:06:00', 'QUOTED'),
('req-046', 'u-art-hicham', '2026-11-15 22:11:00', '2026-11-16 00:06:00', 'DECLINED'),
('req-046', 'u-art-012', '2026-11-15 22:11:00', '2026-11-16 01:06:00', 'DECLINED'),
('req-047', 'u-art-fatima', '2026-10-18 03:59:00', '2026-10-18 05:54:00', 'PENDING'),
('req-047', 'u-multi-1', '2026-10-18 03:59:00', '2026-10-18 05:54:00', 'DECLINED'),
('req-047', 'u-art-015', '2026-10-18 03:59:00', '2026-10-18 05:54:00', 'DECLINED'),
('req-048', 'u-art-youssef', '2026-10-16 00:08:00', '2026-10-16 01:03:00', 'QUOTED'),
('req-048', 'u-art-013', '2026-10-16 00:08:00', '2026-10-16 02:03:00', 'PENDING'),
('req-048', 'u-art-019', '2026-10-16 00:08:00', '2026-10-16 03:03:00', 'DECLINED'),
('req-049', 'u-art-016', '2026-10-30 04:58:00', '2026-10-30 05:53:00', 'QUOTED'),
('req-049', 'u-art-rachid', '2026-10-30 04:58:00', '2026-10-30 06:53:00', 'DECLINED'),
('req-050', 'u-art-023', '2026-11-28 01:43:00', '2026-11-28 02:38:00', 'QUOTED'),
('req-050', 'u-art-omar', '2026-11-28 01:43:00', '2026-11-28 03:38:00', 'DECLINED'),
('req-050', 'u-multi-1', '2026-11-28 01:43:00', '2026-11-28 04:38:00', 'DECLINED'),
('req-051', 'u-art-026', '2026-10-10 00:29:00', '2026-10-10 01:24:00', 'QUOTED'),
('req-051', 'u-art-nadia', '2026-10-10 00:29:00', '2026-10-10 02:24:00', 'DECLINED'),
('req-051', 'u-art-014', '2026-10-10 00:29:00', '2026-10-10 03:24:00', 'DECLINED'),
('req-052', 'u-art-017', '2026-10-16 14:13:00', '2026-10-16 15:08:00', 'QUOTED'),
('req-052', 'u-art-said', '2026-10-16 14:13:00', '2026-10-16 16:08:00', 'DECLINED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-052', 'u-art-037', '2026-10-16 14:13:00', '2026-10-16 17:08:00', 'DECLINED'),
('req-053', 'u-art-018', '2026-11-12 16:14:00', '2026-11-12 17:09:00', 'QUOTED'),
('req-053', 'u-art-khalid', '2026-11-12 16:14:00', '2026-11-12 18:09:00', 'DECLINED'),
('req-053', 'u-art-012', '2026-11-12 16:14:00', '2026-11-12 19:09:00', 'DECLINED'),
('req-054', 'u-art-mehdi', '2026-10-21 15:51:00', '2026-10-21 17:46:00', 'PENDING'),
('req-055', 'u-art-033', '2026-10-31 21:38:00', NULL, 'PENDING'),
('req-056', 'u-art-032', '2026-10-29 05:44:00', '2026-10-29 06:39:00', 'QUOTED'),
('req-057', 'u-art-036', '2026-11-08 00:45:00', '2026-11-08 01:40:00', 'QUOTED'),
('req-057', 'u-art-029', '2026-11-08 00:45:00', '2026-11-08 02:40:00', 'DECLINED'),
('req-058', 'u-art-034', '2026-10-23 03:17:00', '2026-10-23 05:12:00', 'PENDING'),
('req-059', 'u-art-imane', '2026-11-21 05:41:00', '2026-11-21 06:36:00', 'QUOTED'),
('req-060', 'u-art-amina', '2026-11-28 14:43:00', '2026-11-28 15:38:00', 'QUOTED'),
('req-061', 'u-art-ahmed', '2026-10-15 02:17:00', '2026-10-15 03:12:00', 'QUOTED'),
('req-061', 'u-art-hicham', '2026-10-15 02:17:00', '2026-10-15 04:12:00', 'DECLINED'),
('req-061', 'u-art-012', '2026-10-15 02:17:00', '2026-10-15 05:12:00', 'DECLINED'),
('req-062', 'u-art-015', '2026-10-13 09:48:00', '2026-10-13 10:43:00', 'QUOTED'),
('req-062', 'u-art-fatima', '2026-10-13 09:48:00', '2026-10-13 11:43:00', 'DECLINED'),
('req-062', 'u-multi-1', '2026-10-13 09:48:00', '2026-10-13 12:43:00', 'DECLINED'),
('req-063', 'u-art-031', '2026-11-08 13:56:00', '2026-11-08 14:51:00', 'QUOTED'),
('req-063', 'u-art-youssef', '2026-11-08 13:56:00', '2026-11-08 15:51:00', 'DECLINED'),
('req-063', 'u-art-013', '2026-11-08 13:56:00', '2026-11-08 16:51:00', 'DECLINED'),
('req-064', 'u-art-rachid', '2026-11-07 04:26:00', '2026-11-07 05:21:00', 'QUOTED'),
('req-064', 'u-art-016', '2026-11-07 04:26:00', '2026-11-07 06:21:00', 'DECLINED'),
('req-065', 'u-art-omar', '2026-11-30 08:52:00', '2026-11-30 10:47:00', 'PENDING'),
('req-065', 'u-multi-1', '2026-11-30 08:52:00', '2026-11-30 10:47:00', 'DECLINED'),
('req-065', 'u-art-023', '2026-11-30 08:52:00', '2026-11-30 10:47:00', 'DECLINED'),
('req-066', 'u-art-nadia', '2026-11-15 16:03:00', NULL, 'PENDING'),
('req-066', 'u-art-014', '2026-11-15 16:03:00', '2026-11-15 17:58:00', 'PENDING'),
('req-066', 'u-art-022', '2026-11-15 16:03:00', '2026-11-15 18:58:00', 'DECLINED'),
('req-067', 'u-art-017', '2026-10-18 11:56:00', '2026-10-18 12:51:00', 'QUOTED'),
('req-067', 'u-art-said', '2026-10-18 11:56:00', '2026-10-18 13:51:00', 'DECLINED'),
('req-067', 'u-art-037', '2026-10-18 11:56:00', '2026-10-18 14:51:00', 'DECLINED'),
('req-068', 'u-art-018', '2026-10-18 10:32:00', '2026-10-18 11:27:00', 'QUOTED'),
('req-068', 'u-art-khalid', '2026-10-18 10:32:00', '2026-10-18 12:27:00', 'DECLINED'),
('req-068', 'u-art-012', '2026-10-18 10:32:00', '2026-10-18 13:27:00', 'DECLINED'),
('req-069', 'u-art-mehdi', '2026-10-10 05:58:00', '2026-10-10 07:53:00', 'PENDING'),
('req-070', 'u-art-033', '2026-11-29 06:56:00', '2026-11-29 07:51:00', 'QUOTED'),
('req-071', 'u-art-032', '2026-11-12 10:35:00', '2026-11-12 11:30:00', 'QUOTED'),
('req-072', 'u-art-029', '2026-11-16 00:36:00', '2026-11-16 01:31:00', 'QUOTED'),
('req-072', 'u-art-036', '2026-11-16 00:36:00', '2026-11-16 02:31:00', 'DECLINED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-073', 'u-art-034', '2026-11-30 15:15:00', '2026-11-30 16:10:00', 'QUOTED'),
('req-074', 'u-art-imane', '2026-10-31 22:55:00', '2026-10-31 23:50:00', 'QUOTED'),
('req-075', 'u-art-amina', '2026-10-13 23:00:00', '2026-10-13 23:55:00', 'QUOTED'),
('req-076', 'u-art-ahmed', '2026-11-25 02:23:00', '2026-11-25 04:18:00', 'PENDING'),
('req-076', 'u-art-hicham', '2026-11-25 02:23:00', '2026-11-25 04:18:00', 'DECLINED'),
('req-076', 'u-art-012', '2026-11-25 02:23:00', '2026-11-25 04:18:00', 'DECLINED'),
('req-077', 'u-art-fatima', '2026-11-28 13:37:00', NULL, 'PENDING'),
('req-077', 'u-multi-1', '2026-11-28 13:37:00', '2026-11-28 15:32:00', 'PENDING'),
('req-077', 'u-art-015', '2026-11-28 13:37:00', '2026-11-28 16:32:00', 'PENDING'),
('req-078', 'u-art-019', '2026-11-16 11:55:00', '2026-11-16 12:50:00', 'QUOTED'),
('req-078', 'u-art-youssef', '2026-11-16 11:55:00', '2026-11-16 13:50:00', 'DECLINED'),
('req-078', 'u-art-013', '2026-11-16 11:55:00', '2026-11-16 14:50:00', 'DECLINED'),
('req-079', 'u-art-016', '2026-11-16 06:25:00', '2026-11-16 07:20:00', 'QUOTED'),
('req-079', 'u-art-rachid', '2026-11-16 06:25:00', '2026-11-16 08:20:00', 'DECLINED'),
('req-080', 'u-art-omar', '2026-11-23 11:38:00', '2026-11-23 13:33:00', 'PENDING'),
('req-080', 'u-multi-1', '2026-11-23 11:38:00', '2026-11-23 13:33:00', 'DECLINED'),
('req-080', 'u-art-023', '2026-11-23 11:38:00', '2026-11-23 13:33:00', 'DECLINED'),
('req-081', 'u-art-nadia', '2026-10-12 06:26:00', '2026-10-12 07:21:00', 'QUOTED'),
('req-081', 'u-art-014', '2026-10-12 06:26:00', '2026-10-12 08:21:00', 'PENDING'),
('req-081', 'u-art-022', '2026-10-12 06:26:00', '2026-10-12 09:21:00', 'DECLINED'),
('req-082', 'u-art-017', '2026-12-04 10:55:00', '2026-12-04 11:50:00', 'QUOTED'),
('req-082', 'u-art-said', '2026-12-04 10:55:00', '2026-12-04 12:50:00', 'DECLINED'),
('req-082', 'u-art-037', '2026-12-04 10:55:00', '2026-12-04 13:50:00', 'DECLINED'),
('req-083', 'u-art-018', '2026-11-18 17:21:00', '2026-11-18 18:16:00', 'QUOTED'),
('req-083', 'u-art-khalid', '2026-11-18 17:21:00', '2026-11-18 19:16:00', 'DECLINED'),
('req-083', 'u-art-012', '2026-11-18 17:21:00', '2026-11-18 20:16:00', 'DECLINED'),
('req-084', 'u-art-mehdi', '2026-10-16 23:53:00', '2026-10-17 00:48:00', 'QUOTED'),
('req-085', 'u-art-033', '2026-11-25 18:09:00', '2026-11-25 19:04:00', 'QUOTED'),
('req-086', 'u-art-032', '2026-11-09 19:27:00', '2026-11-09 20:22:00', 'QUOTED'),
('req-087', 'u-art-029', '2026-10-25 07:59:00', '2026-10-25 09:54:00', 'PENDING'),
('req-087', 'u-art-036', '2026-10-25 07:59:00', '2026-10-25 09:54:00', 'DECLINED'),
('req-088', 'u-art-034', '2026-10-30 14:34:00', NULL, 'PENDING'),
('req-089', 'u-art-imane', '2026-11-27 21:14:00', '2026-11-27 22:09:00', 'QUOTED'),
('req-090', 'u-art-amina', '2026-10-11 18:43:00', '2026-10-11 19:38:00', 'QUOTED'),
('req-091', 'u-art-ahmed', '2026-11-30 15:18:00', '2026-11-30 17:13:00', 'PENDING'),
('req-091', 'u-art-hicham', '2026-11-30 15:18:00', '2026-11-30 17:13:00', 'DECLINED'),
('req-091', 'u-art-012', '2026-11-30 15:18:00', '2026-11-30 17:13:00', 'DECLINED'),
('req-092', 'u-art-fatima', '2026-10-09 20:17:00', '2026-10-09 21:12:00', 'QUOTED'),
('req-092', 'u-multi-1', '2026-10-09 20:17:00', '2026-10-09 22:12:00', 'PENDING'),
('req-092', 'u-art-015', '2026-10-09 20:17:00', '2026-10-09 23:12:00', 'DECLINED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-093', 'u-art-013', '2026-11-12 10:18:00', '2026-11-12 11:13:00', 'QUOTED'),
('req-093', 'u-art-youssef', '2026-11-12 10:18:00', '2026-11-12 12:13:00', 'DECLINED'),
('req-093', 'u-art-019', '2026-11-12 10:18:00', '2026-11-12 13:13:00', 'DECLINED'),
('req-094', 'u-art-rachid', '2026-10-11 19:02:00', '2026-10-11 19:57:00', 'QUOTED'),
('req-094', 'u-art-016', '2026-10-11 19:02:00', '2026-10-11 20:57:00', 'DECLINED'),
('req-095', 'u-art-038', '2026-11-09 11:40:00', '2026-11-09 12:35:00', 'QUOTED'),
('req-095', 'u-art-omar', '2026-11-09 11:40:00', '2026-11-09 13:35:00', 'DECLINED'),
('req-095', 'u-multi-1', '2026-11-09 11:40:00', '2026-11-09 14:35:00', 'DECLINED'),
('req-096', 'u-art-nadia', '2026-11-29 02:27:00', '2026-11-29 03:22:00', 'QUOTED'),
('req-096', 'u-art-014', '2026-11-29 02:27:00', '2026-11-29 04:22:00', 'DECLINED'),
('req-096', 'u-art-022', '2026-11-29 02:27:00', '2026-11-29 05:22:00', 'DECLINED'),
('req-097', 'u-art-017', '2026-10-25 19:23:00', '2026-10-25 20:18:00', 'QUOTED'),
('req-097', 'u-art-said', '2026-10-25 19:23:00', '2026-10-25 21:18:00', 'DECLINED'),
('req-097', 'u-art-037', '2026-10-25 19:23:00', '2026-10-25 22:18:00', 'DECLINED'),
('req-098', 'u-art-khalid', '2026-10-14 07:39:00', '2026-10-14 09:34:00', 'PENDING'),
('req-098', 'u-art-012', '2026-10-14 07:39:00', '2026-10-14 09:34:00', 'DECLINED'),
('req-098', 'u-art-015', '2026-10-14 07:39:00', '2026-10-14 09:34:00', 'DECLINED'),
('req-099', 'u-art-mehdi', '2026-10-19 12:00:00', NULL, 'PENDING'),
('req-100', 'u-art-033', '2026-12-04 22:08:00', '2026-12-04 23:03:00', 'QUOTED'),
('req-101', 'u-art-032', '2026-10-16 23:14:00', '2026-10-17 00:09:00', 'QUOTED'),
('req-102', 'u-art-029', '2026-10-22 18:24:00', '2026-10-22 20:19:00', 'PENDING'),
('req-102', 'u-art-036', '2026-10-22 18:24:00', '2026-10-22 20:19:00', 'DECLINED'),
('req-103', 'u-art-034', '2026-10-13 06:19:00', '2026-10-13 07:14:00', 'QUOTED'),
('req-104', 'u-art-imane', '2026-11-18 16:44:00', '2026-11-18 17:39:00', 'QUOTED'),
('req-105', 'u-art-amina', '2026-11-20 20:56:00', '2026-11-20 21:51:00', 'QUOTED'),
('req-106', 'u-art-ahmed', '2026-11-30 19:45:00', '2026-11-30 20:40:00', 'QUOTED'),
('req-106', 'u-art-hicham', '2026-11-30 19:45:00', '2026-11-30 21:40:00', 'DECLINED'),
('req-106', 'u-art-012', '2026-11-30 19:45:00', '2026-11-30 22:40:00', 'DECLINED'),
('req-107', 'u-art-028', '2026-10-28 18:51:00', '2026-10-28 19:46:00', 'QUOTED'),
('req-107', 'u-art-fatima', '2026-10-28 18:51:00', '2026-10-28 20:46:00', 'DECLINED'),
('req-107', 'u-multi-1', '2026-10-28 18:51:00', '2026-10-28 21:46:00', 'DECLINED'),
('req-108', 'u-art-youssef', '2026-11-03 01:00:00', '2026-11-03 01:55:00', 'QUOTED'),
('req-108', 'u-art-013', '2026-11-03 01:00:00', '2026-11-03 02:55:00', 'DECLINED'),
('req-108', 'u-art-019', '2026-11-03 01:00:00', '2026-11-03 03:55:00', 'DECLINED'),
('req-109', 'u-art-rachid', '2026-11-06 00:26:00', '2026-11-06 02:21:00', 'PENDING'),
('req-109', 'u-art-016', '2026-11-06 00:26:00', '2026-11-06 02:21:00', 'DECLINED'),
('req-110', 'u-art-omar', '2026-11-21 07:47:00', NULL, 'PENDING'),
('req-110', 'u-multi-1', '2026-11-21 07:47:00', '2026-11-21 09:42:00', 'PENDING'),
('req-110', 'u-art-023', '2026-11-21 07:47:00', '2026-11-21 10:42:00', 'DECLINED'),
('req-111', 'u-art-026', '2026-11-13 03:43:00', '2026-11-13 04:38:00', 'QUOTED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-111', 'u-art-nadia', '2026-11-13 03:43:00', '2026-11-13 05:38:00', 'DECLINED'),
('req-111', 'u-art-014', '2026-11-13 03:43:00', '2026-11-13 06:38:00', 'DECLINED'),
('req-112', 'u-art-017', '2026-12-04 16:36:00', '2026-12-04 17:31:00', 'QUOTED'),
('req-112', 'u-art-said', '2026-12-04 16:36:00', '2026-12-04 18:31:00', 'DECLINED'),
('req-112', 'u-art-037', '2026-12-04 16:36:00', '2026-12-04 19:31:00', 'DECLINED'),
('req-113', 'u-art-khalid', '2026-12-03 10:52:00', '2026-12-03 12:47:00', 'PENDING'),
('req-113', 'u-art-012', '2026-12-03 10:52:00', '2026-12-03 12:47:00', 'DECLINED'),
('req-113', 'u-art-015', '2026-12-03 10:52:00', '2026-12-03 12:47:00', 'DECLINED'),
('req-114', 'u-art-mehdi', '2026-10-27 07:16:00', '2026-10-27 08:11:00', 'QUOTED'),
('req-115', 'u-art-033', '2026-10-27 09:53:00', '2026-10-27 10:48:00', 'QUOTED'),
('req-116', 'u-art-032', '2026-11-28 20:56:00', '2026-11-28 21:51:00', 'QUOTED'),
('req-117', 'u-art-036', '2026-10-23 23:34:00', '2026-10-24 00:29:00', 'QUOTED'),
('req-117', 'u-art-029', '2026-10-23 23:34:00', '2026-10-24 01:29:00', 'DECLINED'),
('req-118', 'u-art-034', '2026-10-29 17:27:00', '2026-10-29 18:22:00', 'QUOTED'),
('req-119', 'u-art-imane', '2026-11-13 18:11:00', '2026-11-13 19:06:00', 'QUOTED'),
('req-120', 'u-art-amina', '2026-11-12 16:25:00', '2026-11-12 18:20:00', 'PENDING'),
('req-121', 'u-art-ahmed', '2026-11-28 17:36:00', NULL, 'PENDING'),
('req-121', 'u-art-hicham', '2026-11-28 17:36:00', '2026-11-28 19:31:00', 'PENDING'),
('req-121', 'u-art-012', '2026-11-28 17:36:00', '2026-11-28 20:31:00', 'PENDING'),
('req-122', 'u-art-015', '2026-11-28 18:12:00', '2026-11-28 19:07:00', 'QUOTED'),
('req-122', 'u-art-fatima', '2026-11-28 18:12:00', '2026-11-28 20:07:00', 'DECLINED'),
('req-122', 'u-multi-1', '2026-11-28 18:12:00', '2026-11-28 21:07:00', 'DECLINED'),
('req-123', 'u-art-031', '2026-10-19 23:19:00', '2026-10-20 00:14:00', 'QUOTED'),
('req-123', 'u-art-youssef', '2026-10-19 23:19:00', '2026-10-20 01:14:00', 'DECLINED'),
('req-123', 'u-art-013', '2026-10-19 23:19:00', '2026-10-20 02:14:00', 'DECLINED'),
('req-124', 'u-art-rachid', '2026-12-05 03:01:00', '2026-12-05 04:56:00', 'PENDING'),
('req-124', 'u-art-016', '2026-12-05 03:01:00', '2026-12-05 04:56:00', 'DECLINED'),
('req-125', 'u-art-omar', '2026-11-03 06:33:00', '2026-11-03 07:28:00', 'QUOTED'),
('req-125', 'u-multi-1', '2026-11-03 06:33:00', '2026-11-03 08:28:00', 'PENDING'),
('req-125', 'u-art-023', '2026-11-03 06:33:00', '2026-11-03 09:28:00', 'DECLINED'),
('req-126', 'u-art-022', '2026-12-07 02:31:00', '2026-12-07 03:26:00', 'QUOTED'),
('req-126', 'u-art-nadia', '2026-12-07 02:31:00', '2026-12-07 04:26:00', 'DECLINED'),
('req-126', 'u-art-014', '2026-12-07 02:31:00', '2026-12-07 05:26:00', 'DECLINED'),
('req-127', 'u-art-017', '2026-10-23 06:37:00', '2026-10-23 07:32:00', 'QUOTED'),
('req-127', 'u-art-said', '2026-10-23 06:37:00', '2026-10-23 08:32:00', 'DECLINED'),
('req-127', 'u-art-037', '2026-10-23 06:37:00', '2026-10-23 09:32:00', 'DECLINED'),
('req-128', 'u-art-018', '2026-11-24 03:19:00', '2026-11-24 04:14:00', 'QUOTED'),
('req-128', 'u-art-khalid', '2026-11-24 03:19:00', '2026-11-24 05:14:00', 'DECLINED'),
('req-128', 'u-art-012', '2026-11-24 03:19:00', '2026-11-24 06:14:00', 'DECLINED'),
('req-129', 'u-art-mehdi', '2026-10-21 05:31:00', '2026-10-21 06:26:00', 'QUOTED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-130', 'u-art-033', '2026-10-29 17:48:00', '2026-10-29 18:43:00', 'QUOTED'),
('req-131', 'u-art-032', '2026-11-03 08:13:00', '2026-11-03 10:08:00', 'PENDING'),
('req-132', 'u-art-029', '2026-11-14 03:13:00', NULL, 'PENDING'),
('req-132', 'u-art-036', '2026-11-14 03:13:00', '2026-11-14 05:08:00', 'PENDING'),
('req-133', 'u-art-034', '2026-11-15 10:26:00', '2026-11-15 11:21:00', 'QUOTED'),
('req-134', 'u-art-imane', '2026-11-09 10:48:00', '2026-11-09 11:43:00', 'QUOTED'),
('req-135', 'u-art-amina', '2026-11-13 04:38:00', '2026-11-13 06:33:00', 'PENDING'),
('req-136', 'u-art-ahmed', '2026-10-16 01:47:00', '2026-10-16 02:42:00', 'QUOTED'),
('req-136', 'u-art-hicham', '2026-10-16 01:47:00', '2026-10-16 03:42:00', 'PENDING'),
('req-136', 'u-art-012', '2026-10-16 01:47:00', '2026-10-16 04:42:00', 'DECLINED'),
('req-137', 'u-art-028', '2026-10-15 14:20:00', '2026-10-15 15:15:00', 'QUOTED'),
('req-137', 'u-art-fatima', '2026-10-15 14:20:00', '2026-10-15 16:15:00', 'DECLINED'),
('req-137', 'u-multi-1', '2026-10-15 14:20:00', '2026-10-15 17:15:00', 'DECLINED'),
('req-138', 'u-art-019', '2026-10-15 19:26:00', '2026-10-15 20:21:00', 'QUOTED'),
('req-138', 'u-art-youssef', '2026-10-15 19:26:00', '2026-10-15 21:21:00', 'DECLINED'),
('req-138', 'u-art-013', '2026-10-15 19:26:00', '2026-10-15 22:21:00', 'DECLINED'),
('req-139', 'u-art-016', '2026-11-11 09:56:00', '2026-11-11 10:51:00', 'QUOTED'),
('req-139', 'u-art-rachid', '2026-11-11 09:56:00', '2026-11-11 11:51:00', 'DECLINED'),
('req-140', 'u-art-omar', '2026-11-01 11:54:00', '2026-11-01 12:49:00', 'QUOTED'),
('req-140', 'u-multi-1', '2026-11-01 11:54:00', '2026-11-01 13:49:00', 'DECLINED'),
('req-140', 'u-art-023', '2026-11-01 11:54:00', '2026-11-01 14:49:00', 'DECLINED'),
('req-141', 'u-art-014', '2026-11-07 23:09:00', '2026-11-08 00:04:00', 'QUOTED'),
('req-141', 'u-art-nadia', '2026-11-07 23:09:00', '2026-11-08 01:04:00', 'DECLINED'),
('req-141', 'u-art-022', '2026-11-07 23:09:00', '2026-11-08 02:04:00', 'DECLINED'),
('req-142', 'u-art-said', '2026-10-19 15:19:00', '2026-10-19 17:14:00', 'PENDING'),
('req-142', 'u-art-017', '2026-10-19 15:19:00', '2026-10-19 17:14:00', 'DECLINED'),
('req-142', 'u-art-037', '2026-10-19 15:19:00', '2026-10-19 17:14:00', 'DECLINED'),
('req-143', 'u-art-khalid', '2026-11-07 13:48:00', NULL, 'PENDING'),
('req-143', 'u-art-012', '2026-11-07 13:48:00', '2026-11-07 15:43:00', 'PENDING'),
('req-143', 'u-art-015', '2026-11-07 13:48:00', '2026-11-07 16:43:00', 'PENDING'),
('req-144', 'u-art-mehdi', '2026-11-18 13:07:00', '2026-11-18 14:02:00', 'QUOTED'),
('req-145', 'u-art-033', '2026-11-18 21:11:00', '2026-11-18 22:06:00', 'QUOTED'),
('req-146', 'u-art-032', '2026-10-28 11:05:00', '2026-10-28 13:00:00', 'PENDING'),
('req-147', 'u-art-029', '2026-11-24 14:55:00', '2026-11-24 15:50:00', 'QUOTED'),
('req-147', 'u-art-036', '2026-11-24 14:55:00', '2026-11-24 16:50:00', 'PENDING'),
('req-148', 'u-art-034', '2026-10-21 03:58:00', '2026-10-21 04:53:00', 'QUOTED'),
('req-149', 'u-art-imane', '2026-11-09 16:31:00', '2026-11-09 17:26:00', 'QUOTED'),
('req-150', 'u-art-amina', '2026-10-23 06:55:00', '2026-10-23 07:50:00', 'QUOTED'),
('req-151', 'u-art-ahmed', '2026-12-02 15:57:00', '2026-12-02 16:52:00', 'QUOTED'),
('req-151', 'u-art-hicham', '2026-12-02 15:57:00', '2026-12-02 17:52:00', 'DECLINED');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-151', 'u-art-012', '2026-12-02 15:57:00', '2026-12-02 18:52:00', 'DECLINED'),
('req-152', 'u-art-015', '2026-11-06 19:29:00', '2026-11-06 20:24:00', 'QUOTED'),
('req-152', 'u-art-fatima', '2026-11-06 19:29:00', '2026-11-06 21:24:00', 'DECLINED'),
('req-152', 'u-multi-1', '2026-11-06 19:29:00', '2026-11-06 22:24:00', 'DECLINED'),
('req-153', 'u-art-youssef', '2026-10-29 18:54:00', '2026-10-29 20:49:00', 'PENDING'),
('req-153', 'u-art-013', '2026-10-29 18:54:00', '2026-10-29 20:49:00', 'DECLINED'),
('req-153', 'u-art-019', '2026-10-29 18:54:00', '2026-10-29 20:49:00', 'DECLINED'),
('req-154', 'u-art-rachid', '2026-11-17 17:52:00', NULL, 'PENDING'),
('req-154', 'u-art-016', '2026-11-17 17:52:00', '2026-11-17 19:47:00', 'PENDING'),
('req-155', 'u-art-038', '2026-10-18 19:35:00', '2026-10-18 20:30:00', 'QUOTED'),
('req-155', 'u-art-omar', '2026-10-18 19:35:00', '2026-10-18 21:30:00', 'DECLINED'),
('req-155', 'u-multi-1', '2026-10-18 19:35:00', '2026-10-18 22:30:00', 'DECLINED'),
('req-156', 'u-art-nadia', '2026-10-31 16:26:00', '2026-10-31 17:21:00', 'QUOTED'),
('req-156', 'u-art-014', '2026-10-31 16:26:00', '2026-10-31 18:21:00', 'DECLINED'),
('req-156', 'u-art-022', '2026-10-31 16:26:00', '2026-10-31 19:21:00', 'DECLINED'),
('req-157', 'u-art-said', '2026-10-30 00:44:00', '2026-10-30 02:39:00', 'PENDING'),
('req-157', 'u-art-017', '2026-10-30 00:44:00', '2026-10-30 02:39:00', 'DECLINED'),
('req-157', 'u-art-037', '2026-10-30 00:44:00', '2026-10-30 02:39:00', 'DECLINED'),
('req-158', 'u-art-khalid', '2026-10-27 16:11:00', '2026-10-27 17:06:00', 'QUOTED'),
('req-158', 'u-art-012', '2026-10-27 16:11:00', '2026-10-27 18:06:00', 'PENDING'),
('req-158', 'u-art-015', '2026-10-27 16:11:00', '2026-10-27 19:06:00', 'DECLINED'),
('req-159', 'u-art-mehdi', '2026-11-13 06:58:00', '2026-11-13 07:53:00', 'QUOTED'),
('req-160', 'u-art-033', '2026-11-24 16:26:00', '2026-11-24 17:21:00', 'QUOTED'),
('req-161', 'u-art-032', '2026-11-23 04:47:00', '2026-11-23 05:42:00', 'QUOTED'),
('req-162', 'u-art-029', '2026-11-13 07:11:00', '2026-11-13 08:06:00', 'QUOTED'),
('req-162', 'u-art-036', '2026-11-13 07:11:00', '2026-11-13 09:06:00', 'DECLINED'),
('req-163', 'u-art-034', '2026-11-18 16:21:00', '2026-11-18 17:16:00', 'QUOTED'),
('req-164', 'u-art-imane', '2026-11-17 14:00:00', '2026-11-17 15:55:00', 'PENDING'),
('req-165', 'u-art-amina', '2026-10-31 07:13:00', NULL, 'PENDING'),
('req-166', 'u-art-ahmed', '2026-11-01 13:53:00', '2026-11-01 14:48:00', 'QUOTED'),
('req-166', 'u-art-hicham', '2026-11-01 13:53:00', '2026-11-01 15:48:00', 'DECLINED'),
('req-166', 'u-art-012', '2026-11-01 13:53:00', '2026-11-01 16:48:00', 'DECLINED'),
('req-167', 'u-art-028', '2026-11-21 20:56:00', '2026-11-21 21:51:00', 'QUOTED'),
('req-167', 'u-art-fatima', '2026-11-21 20:56:00', '2026-11-21 22:51:00', 'DECLINED'),
('req-167', 'u-multi-1', '2026-11-21 20:56:00', '2026-11-21 23:51:00', 'DECLINED'),
('req-168', 'u-art-youssef', '2026-11-08 07:24:00', '2026-11-08 09:19:00', 'PENDING'),
('req-168', 'u-art-013', '2026-11-08 07:24:00', '2026-11-08 09:19:00', 'DECLINED'),
('req-168', 'u-art-019', '2026-11-08 07:24:00', '2026-11-08 09:19:00', 'DECLINED'),
('req-169', 'u-art-rachid', '2026-11-29 02:02:00', '2026-11-29 02:57:00', 'QUOTED'),
('req-169', 'u-art-016', '2026-11-29 02:02:00', '2026-11-29 03:57:00', 'PENDING');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-170', 'u-art-023', '2026-11-22 13:54:00', '2026-11-22 14:49:00', 'QUOTED'),
('req-170', 'u-art-omar', '2026-11-22 13:54:00', '2026-11-22 15:49:00', 'DECLINED'),
('req-170', 'u-multi-1', '2026-11-22 13:54:00', '2026-11-22 16:49:00', 'DECLINED'),
('req-171', 'u-art-026', '2026-10-16 17:55:00', '2026-10-16 18:50:00', 'QUOTED'),
('req-171', 'u-art-nadia', '2026-10-16 17:55:00', '2026-10-16 19:50:00', 'DECLINED'),
('req-171', 'u-art-014', '2026-10-16 17:55:00', '2026-10-16 20:50:00', 'DECLINED'),
('req-172', 'u-art-017', '2026-11-24 07:10:00', '2026-11-24 08:05:00', 'QUOTED'),
('req-172', 'u-art-said', '2026-11-24 07:10:00', '2026-11-24 09:05:00', 'DECLINED'),
('req-172', 'u-art-037', '2026-11-24 07:10:00', '2026-11-24 10:05:00', 'DECLINED'),
('req-173', 'u-art-018', '2026-11-14 19:05:00', '2026-11-14 20:00:00', 'QUOTED'),
('req-173', 'u-art-khalid', '2026-11-14 19:05:00', '2026-11-14 21:00:00', 'DECLINED'),
('req-173', 'u-art-012', '2026-11-14 19:05:00', '2026-11-14 22:00:00', 'DECLINED'),
('req-174', 'u-art-mehdi', '2026-11-16 03:30:00', '2026-11-16 04:25:00', 'QUOTED'),
('req-175', 'u-art-033', '2026-11-08 11:08:00', '2026-11-08 13:03:00', 'PENDING'),
('req-176', 'u-art-032', '2026-10-10 00:40:00', NULL, 'PENDING'),
('req-177', 'u-art-036', '2026-10-28 09:18:00', '2026-10-28 10:13:00', 'QUOTED'),
('req-177', 'u-art-029', '2026-10-28 09:18:00', '2026-10-28 11:13:00', 'DECLINED'),
('req-178', 'u-art-034', '2026-10-19 08:40:00', '2026-10-19 09:35:00', 'QUOTED'),
('req-179', 'u-art-imane', '2026-11-23 19:18:00', '2026-11-23 21:13:00', 'PENDING'),
('req-180', 'u-art-amina', '2026-10-17 05:25:00', '2026-10-17 06:20:00', 'QUOTED'),
('req-181', 'u-art-ahmed', '2026-11-12 17:02:00', '2026-11-12 17:57:00', 'QUOTED'),
('req-181', 'u-art-hicham', '2026-11-12 17:02:00', '2026-11-12 18:57:00', 'DECLINED'),
('req-181', 'u-art-012', '2026-11-12 17:02:00', '2026-11-12 19:57:00', 'DECLINED'),
('req-182', 'u-art-015', '2026-10-25 13:24:00', '2026-10-25 14:19:00', 'QUOTED'),
('req-182', 'u-art-fatima', '2026-10-25 13:24:00', '2026-10-25 15:19:00', 'DECLINED'),
('req-182', 'u-multi-1', '2026-10-25 13:24:00', '2026-10-25 16:19:00', 'DECLINED'),
('req-183', 'u-art-031', '2026-11-03 02:52:00', '2026-11-03 03:47:00', 'QUOTED'),
('req-183', 'u-art-youssef', '2026-11-03 02:52:00', '2026-11-03 04:47:00', 'DECLINED'),
('req-183', 'u-art-013', '2026-11-03 02:52:00', '2026-11-03 05:47:00', 'DECLINED'),
('req-184', 'u-art-rachid', '2026-11-20 11:40:00', '2026-11-20 12:35:00', 'QUOTED'),
('req-184', 'u-art-016', '2026-11-20 11:40:00', '2026-11-20 13:35:00', 'DECLINED'),
('req-185', 'u-multi-1', '2026-10-30 03:39:00', '2026-10-30 04:34:00', 'QUOTED'),
('req-185', 'u-art-omar', '2026-10-30 03:39:00', '2026-10-30 05:34:00', 'DECLINED'),
('req-185', 'u-art-023', '2026-10-30 03:39:00', '2026-10-30 06:34:00', 'DECLINED'),
('req-186', 'u-art-nadia', '2026-11-24 08:43:00', '2026-11-24 10:38:00', 'PENDING'),
('req-186', 'u-art-014', '2026-11-24 08:43:00', '2026-11-24 10:38:00', 'DECLINED'),
('req-186', 'u-art-022', '2026-11-24 08:43:00', '2026-11-24 10:38:00', 'DECLINED'),
('req-187', 'u-art-said', '2026-11-24 13:43:00', NULL, 'PENDING'),
('req-187', 'u-art-017', '2026-11-24 13:43:00', '2026-11-24 15:38:00', 'PENDING'),
('req-187', 'u-art-037', '2026-11-24 13:43:00', '2026-11-24 16:38:00', 'PENDING');

INSERT IGNORE INTO `request_recipient` (`request_id`, `artisan_id`, `sent_at`, `seen_at`, `response_status`) VALUES
('req-188', 'u-art-018', '2026-11-24 21:37:00', '2026-11-24 22:32:00', 'QUOTED'),
('req-188', 'u-art-khalid', '2026-11-24 21:37:00', '2026-11-24 23:32:00', 'DECLINED'),
('req-188', 'u-art-012', '2026-11-24 21:37:00', '2026-11-25 00:32:00', 'DECLINED'),
('req-189', 'u-art-mehdi', '2026-12-02 08:09:00', '2026-12-02 09:04:00', 'QUOTED'),
('req-190', 'u-art-033', '2026-10-10 10:51:00', '2026-10-10 12:46:00', 'PENDING'),
('req-191', 'u-art-032', '2026-11-14 05:16:00', '2026-11-14 06:11:00', 'QUOTED'),
('req-192', 'u-art-029', '2026-11-18 09:07:00', '2026-11-18 10:02:00', 'QUOTED'),
('req-192', 'u-art-036', '2026-11-18 09:07:00', '2026-11-18 11:02:00', 'DECLINED'),
('req-193', 'u-art-034', '2026-10-27 18:32:00', '2026-10-27 19:27:00', 'QUOTED'),
('req-194', 'u-art-imane', '2026-11-18 17:02:00', '2026-11-18 17:57:00', 'QUOTED'),
('req-195', 'u-art-amina', '2026-11-02 00:27:00', '2026-11-02 01:22:00', 'QUOTED'),
('req-196', 'u-art-ahmed', '2026-11-20 16:24:00', '2026-11-20 17:19:00', 'QUOTED'),
('req-196', 'u-art-hicham', '2026-11-20 16:24:00', '2026-11-20 18:19:00', 'DECLINED'),
('req-196', 'u-art-012', '2026-11-20 16:24:00', '2026-11-20 19:19:00', 'DECLINED'),
('req-197', 'u-art-fatima', '2026-12-02 23:56:00', '2026-12-03 01:51:00', 'PENDING'),
('req-197', 'u-multi-1', '2026-12-02 23:56:00', '2026-12-03 01:51:00', 'DECLINED'),
('req-197', 'u-art-015', '2026-12-02 23:56:00', '2026-12-03 01:51:00', 'DECLINED'),
('req-198', 'u-art-youssef', '2026-12-05 12:05:00', NULL, 'PENDING'),
('req-198', 'u-art-013', '2026-12-05 12:05:00', '2026-12-05 14:00:00', 'PENDING'),
('req-198', 'u-art-019', '2026-12-05 12:05:00', '2026-12-05 15:00:00', 'DECLINED'),
('req-199', 'u-art-016', '2026-11-27 23:14:00', '2026-11-28 00:09:00', 'QUOTED'),
('req-199', 'u-art-rachid', '2026-11-27 23:14:00', '2026-11-28 01:09:00', 'DECLINED'),
('req-200', 'u-art-omar', '2026-10-28 09:50:00', '2026-10-28 10:45:00', 'QUOTED'),
('req-200', 'u-multi-1', '2026-10-28 09:50:00', '2026-10-28 11:45:00', 'DECLINED'),
('req-200', 'u-art-023', '2026-10-28 09:50:00', '2026-10-28 12:45:00', 'DECLINED');

-- 10. PIECES JOINTES (request_attachment)
INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-fuite-evier', '/uploads/requests/req-fuite-evier/photo_1.jpg', 'fuite_siphon.jpg', 0),
('req-fuite-evier', '/uploads/requests/req-fuite-evier/photo_2.jpg', 'sous_evier.jpg', 1),
('req-peinture-salon', '/uploads/requests/req-peinture-salon/salon.jpg', 'salon_actuel.jpg', 0),
('req-001', '/uploads/requests/req-001/photo_req-001_1.jpg', 'photo_req-001_1.jpg', 0),
('req-001', '/uploads/requests/req-001/photo_req-001_2.jpg', 'photo_req-001_2.jpg', 1),
('req-002', '/uploads/requests/req-002/photo_req-002_1.jpg', 'photo_req-002_1.jpg', 0),
('req-002', '/uploads/requests/req-002/photo_req-002_2.jpg', 'photo_req-002_2.jpg', 1),
('req-002', '/uploads/requests/req-002/photo_req-002_3.jpg', 'photo_req-002_3.jpg', 2),
('req-004', '/uploads/requests/req-004/photo_req-004_1.jpg', 'photo_req-004_1.jpg', 0),
('req-004', '/uploads/requests/req-004/photo_req-004_2.jpg', 'photo_req-004_2.jpg', 1),
('req-005', '/uploads/requests/req-005/photo_req-005_1.jpg', 'photo_req-005_1.jpg', 0),
('req-005', '/uploads/requests/req-005/photo_req-005_2.jpg', 'photo_req-005_2.jpg', 1),
('req-005', '/uploads/requests/req-005/photo_req-005_3.jpg', 'photo_req-005_3.jpg', 2),
('req-007', '/uploads/requests/req-007/photo_req-007_1.jpg', 'photo_req-007_1.jpg', 0),
('req-007', '/uploads/requests/req-007/photo_req-007_2.jpg', 'photo_req-007_2.jpg', 1),
('req-008', '/uploads/requests/req-008/photo_req-008_1.jpg', 'photo_req-008_1.jpg', 0),
('req-008', '/uploads/requests/req-008/photo_req-008_2.jpg', 'photo_req-008_2.jpg', 1),
('req-008', '/uploads/requests/req-008/photo_req-008_3.jpg', 'photo_req-008_3.jpg', 2),
('req-010', '/uploads/requests/req-010/photo_req-010_1.jpg', 'photo_req-010_1.jpg', 0),
('req-010', '/uploads/requests/req-010/photo_req-010_2.jpg', 'photo_req-010_2.jpg', 1),
('req-011', '/uploads/requests/req-011/photo_req-011_1.jpg', 'photo_req-011_1.jpg', 0),
('req-011', '/uploads/requests/req-011/photo_req-011_2.jpg', 'photo_req-011_2.jpg', 1),
('req-011', '/uploads/requests/req-011/photo_req-011_3.jpg', 'photo_req-011_3.jpg', 2),
('req-013', '/uploads/requests/req-013/photo_req-013_1.jpg', 'photo_req-013_1.jpg', 0),
('req-013', '/uploads/requests/req-013/photo_req-013_2.jpg', 'photo_req-013_2.jpg', 1),
('req-014', '/uploads/requests/req-014/photo_req-014_1.jpg', 'photo_req-014_1.jpg', 0),
('req-014', '/uploads/requests/req-014/photo_req-014_2.jpg', 'photo_req-014_2.jpg', 1),
('req-014', '/uploads/requests/req-014/photo_req-014_3.jpg', 'photo_req-014_3.jpg', 2),
('req-016', '/uploads/requests/req-016/photo_req-016_1.jpg', 'photo_req-016_1.jpg', 0),
('req-016', '/uploads/requests/req-016/photo_req-016_2.jpg', 'photo_req-016_2.jpg', 1),
('req-017', '/uploads/requests/req-017/photo_req-017_1.jpg', 'photo_req-017_1.jpg', 0),
('req-017', '/uploads/requests/req-017/photo_req-017_2.jpg', 'photo_req-017_2.jpg', 1),
('req-017', '/uploads/requests/req-017/photo_req-017_3.jpg', 'photo_req-017_3.jpg', 2),
('req-019', '/uploads/requests/req-019/photo_req-019_1.jpg', 'photo_req-019_1.jpg', 0),
('req-019', '/uploads/requests/req-019/photo_req-019_2.jpg', 'photo_req-019_2.jpg', 1),
('req-020', '/uploads/requests/req-020/photo_req-020_1.jpg', 'photo_req-020_1.jpg', 0),
('req-020', '/uploads/requests/req-020/photo_req-020_2.jpg', 'photo_req-020_2.jpg', 1),
('req-020', '/uploads/requests/req-020/photo_req-020_3.jpg', 'photo_req-020_3.jpg', 2),
('req-022', '/uploads/requests/req-022/photo_req-022_1.jpg', 'photo_req-022_1.jpg', 0),
('req-022', '/uploads/requests/req-022/photo_req-022_2.jpg', 'photo_req-022_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-023', '/uploads/requests/req-023/photo_req-023_1.jpg', 'photo_req-023_1.jpg', 0),
('req-023', '/uploads/requests/req-023/photo_req-023_2.jpg', 'photo_req-023_2.jpg', 1),
('req-023', '/uploads/requests/req-023/photo_req-023_3.jpg', 'photo_req-023_3.jpg', 2),
('req-025', '/uploads/requests/req-025/photo_req-025_1.jpg', 'photo_req-025_1.jpg', 0),
('req-025', '/uploads/requests/req-025/photo_req-025_2.jpg', 'photo_req-025_2.jpg', 1),
('req-026', '/uploads/requests/req-026/photo_req-026_1.jpg', 'photo_req-026_1.jpg', 0),
('req-026', '/uploads/requests/req-026/photo_req-026_2.jpg', 'photo_req-026_2.jpg', 1),
('req-026', '/uploads/requests/req-026/photo_req-026_3.jpg', 'photo_req-026_3.jpg', 2),
('req-028', '/uploads/requests/req-028/photo_req-028_1.jpg', 'photo_req-028_1.jpg', 0),
('req-028', '/uploads/requests/req-028/photo_req-028_2.jpg', 'photo_req-028_2.jpg', 1),
('req-029', '/uploads/requests/req-029/photo_req-029_1.jpg', 'photo_req-029_1.jpg', 0),
('req-029', '/uploads/requests/req-029/photo_req-029_2.jpg', 'photo_req-029_2.jpg', 1),
('req-029', '/uploads/requests/req-029/photo_req-029_3.jpg', 'photo_req-029_3.jpg', 2),
('req-031', '/uploads/requests/req-031/photo_req-031_1.jpg', 'photo_req-031_1.jpg', 0),
('req-031', '/uploads/requests/req-031/photo_req-031_2.jpg', 'photo_req-031_2.jpg', 1),
('req-032', '/uploads/requests/req-032/photo_req-032_1.jpg', 'photo_req-032_1.jpg', 0),
('req-032', '/uploads/requests/req-032/photo_req-032_2.jpg', 'photo_req-032_2.jpg', 1),
('req-032', '/uploads/requests/req-032/photo_req-032_3.jpg', 'photo_req-032_3.jpg', 2),
('req-034', '/uploads/requests/req-034/photo_req-034_1.jpg', 'photo_req-034_1.jpg', 0),
('req-034', '/uploads/requests/req-034/photo_req-034_2.jpg', 'photo_req-034_2.jpg', 1),
('req-035', '/uploads/requests/req-035/photo_req-035_1.jpg', 'photo_req-035_1.jpg', 0),
('req-035', '/uploads/requests/req-035/photo_req-035_2.jpg', 'photo_req-035_2.jpg', 1),
('req-035', '/uploads/requests/req-035/photo_req-035_3.jpg', 'photo_req-035_3.jpg', 2),
('req-037', '/uploads/requests/req-037/photo_req-037_1.jpg', 'photo_req-037_1.jpg', 0),
('req-037', '/uploads/requests/req-037/photo_req-037_2.jpg', 'photo_req-037_2.jpg', 1),
('req-038', '/uploads/requests/req-038/photo_req-038_1.jpg', 'photo_req-038_1.jpg', 0),
('req-038', '/uploads/requests/req-038/photo_req-038_2.jpg', 'photo_req-038_2.jpg', 1),
('req-038', '/uploads/requests/req-038/photo_req-038_3.jpg', 'photo_req-038_3.jpg', 2),
('req-040', '/uploads/requests/req-040/photo_req-040_1.jpg', 'photo_req-040_1.jpg', 0),
('req-040', '/uploads/requests/req-040/photo_req-040_2.jpg', 'photo_req-040_2.jpg', 1),
('req-041', '/uploads/requests/req-041/photo_req-041_1.jpg', 'photo_req-041_1.jpg', 0),
('req-041', '/uploads/requests/req-041/photo_req-041_2.jpg', 'photo_req-041_2.jpg', 1),
('req-041', '/uploads/requests/req-041/photo_req-041_3.jpg', 'photo_req-041_3.jpg', 2),
('req-043', '/uploads/requests/req-043/photo_req-043_1.jpg', 'photo_req-043_1.jpg', 0),
('req-043', '/uploads/requests/req-043/photo_req-043_2.jpg', 'photo_req-043_2.jpg', 1),
('req-044', '/uploads/requests/req-044/photo_req-044_1.jpg', 'photo_req-044_1.jpg', 0),
('req-044', '/uploads/requests/req-044/photo_req-044_2.jpg', 'photo_req-044_2.jpg', 1),
('req-044', '/uploads/requests/req-044/photo_req-044_3.jpg', 'photo_req-044_3.jpg', 2),
('req-046', '/uploads/requests/req-046/photo_req-046_1.jpg', 'photo_req-046_1.jpg', 0),
('req-046', '/uploads/requests/req-046/photo_req-046_2.jpg', 'photo_req-046_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-047', '/uploads/requests/req-047/photo_req-047_1.jpg', 'photo_req-047_1.jpg', 0),
('req-047', '/uploads/requests/req-047/photo_req-047_2.jpg', 'photo_req-047_2.jpg', 1),
('req-047', '/uploads/requests/req-047/photo_req-047_3.jpg', 'photo_req-047_3.jpg', 2),
('req-049', '/uploads/requests/req-049/photo_req-049_1.jpg', 'photo_req-049_1.jpg', 0),
('req-049', '/uploads/requests/req-049/photo_req-049_2.jpg', 'photo_req-049_2.jpg', 1),
('req-050', '/uploads/requests/req-050/photo_req-050_1.jpg', 'photo_req-050_1.jpg', 0),
('req-050', '/uploads/requests/req-050/photo_req-050_2.jpg', 'photo_req-050_2.jpg', 1),
('req-050', '/uploads/requests/req-050/photo_req-050_3.jpg', 'photo_req-050_3.jpg', 2),
('req-052', '/uploads/requests/req-052/photo_req-052_1.jpg', 'photo_req-052_1.jpg', 0),
('req-052', '/uploads/requests/req-052/photo_req-052_2.jpg', 'photo_req-052_2.jpg', 1),
('req-053', '/uploads/requests/req-053/photo_req-053_1.jpg', 'photo_req-053_1.jpg', 0),
('req-053', '/uploads/requests/req-053/photo_req-053_2.jpg', 'photo_req-053_2.jpg', 1),
('req-053', '/uploads/requests/req-053/photo_req-053_3.jpg', 'photo_req-053_3.jpg', 2),
('req-055', '/uploads/requests/req-055/photo_req-055_1.jpg', 'photo_req-055_1.jpg', 0),
('req-055', '/uploads/requests/req-055/photo_req-055_2.jpg', 'photo_req-055_2.jpg', 1),
('req-056', '/uploads/requests/req-056/photo_req-056_1.jpg', 'photo_req-056_1.jpg', 0),
('req-056', '/uploads/requests/req-056/photo_req-056_2.jpg', 'photo_req-056_2.jpg', 1),
('req-056', '/uploads/requests/req-056/photo_req-056_3.jpg', 'photo_req-056_3.jpg', 2),
('req-058', '/uploads/requests/req-058/photo_req-058_1.jpg', 'photo_req-058_1.jpg', 0),
('req-058', '/uploads/requests/req-058/photo_req-058_2.jpg', 'photo_req-058_2.jpg', 1),
('req-059', '/uploads/requests/req-059/photo_req-059_1.jpg', 'photo_req-059_1.jpg', 0),
('req-059', '/uploads/requests/req-059/photo_req-059_2.jpg', 'photo_req-059_2.jpg', 1),
('req-059', '/uploads/requests/req-059/photo_req-059_3.jpg', 'photo_req-059_3.jpg', 2),
('req-061', '/uploads/requests/req-061/photo_req-061_1.jpg', 'photo_req-061_1.jpg', 0),
('req-061', '/uploads/requests/req-061/photo_req-061_2.jpg', 'photo_req-061_2.jpg', 1),
('req-062', '/uploads/requests/req-062/photo_req-062_1.jpg', 'photo_req-062_1.jpg', 0),
('req-062', '/uploads/requests/req-062/photo_req-062_2.jpg', 'photo_req-062_2.jpg', 1),
('req-062', '/uploads/requests/req-062/photo_req-062_3.jpg', 'photo_req-062_3.jpg', 2),
('req-064', '/uploads/requests/req-064/photo_req-064_1.jpg', 'photo_req-064_1.jpg', 0),
('req-064', '/uploads/requests/req-064/photo_req-064_2.jpg', 'photo_req-064_2.jpg', 1),
('req-065', '/uploads/requests/req-065/photo_req-065_1.jpg', 'photo_req-065_1.jpg', 0),
('req-065', '/uploads/requests/req-065/photo_req-065_2.jpg', 'photo_req-065_2.jpg', 1),
('req-065', '/uploads/requests/req-065/photo_req-065_3.jpg', 'photo_req-065_3.jpg', 2),
('req-067', '/uploads/requests/req-067/photo_req-067_1.jpg', 'photo_req-067_1.jpg', 0),
('req-067', '/uploads/requests/req-067/photo_req-067_2.jpg', 'photo_req-067_2.jpg', 1),
('req-068', '/uploads/requests/req-068/photo_req-068_1.jpg', 'photo_req-068_1.jpg', 0),
('req-068', '/uploads/requests/req-068/photo_req-068_2.jpg', 'photo_req-068_2.jpg', 1),
('req-068', '/uploads/requests/req-068/photo_req-068_3.jpg', 'photo_req-068_3.jpg', 2),
('req-070', '/uploads/requests/req-070/photo_req-070_1.jpg', 'photo_req-070_1.jpg', 0),
('req-070', '/uploads/requests/req-070/photo_req-070_2.jpg', 'photo_req-070_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-071', '/uploads/requests/req-071/photo_req-071_1.jpg', 'photo_req-071_1.jpg', 0),
('req-071', '/uploads/requests/req-071/photo_req-071_2.jpg', 'photo_req-071_2.jpg', 1),
('req-071', '/uploads/requests/req-071/photo_req-071_3.jpg', 'photo_req-071_3.jpg', 2),
('req-073', '/uploads/requests/req-073/photo_req-073_1.jpg', 'photo_req-073_1.jpg', 0),
('req-073', '/uploads/requests/req-073/photo_req-073_2.jpg', 'photo_req-073_2.jpg', 1),
('req-074', '/uploads/requests/req-074/photo_req-074_1.jpg', 'photo_req-074_1.jpg', 0),
('req-074', '/uploads/requests/req-074/photo_req-074_2.jpg', 'photo_req-074_2.jpg', 1),
('req-074', '/uploads/requests/req-074/photo_req-074_3.jpg', 'photo_req-074_3.jpg', 2),
('req-076', '/uploads/requests/req-076/photo_req-076_1.jpg', 'photo_req-076_1.jpg', 0),
('req-076', '/uploads/requests/req-076/photo_req-076_2.jpg', 'photo_req-076_2.jpg', 1),
('req-077', '/uploads/requests/req-077/photo_req-077_1.jpg', 'photo_req-077_1.jpg', 0),
('req-077', '/uploads/requests/req-077/photo_req-077_2.jpg', 'photo_req-077_2.jpg', 1),
('req-077', '/uploads/requests/req-077/photo_req-077_3.jpg', 'photo_req-077_3.jpg', 2),
('req-079', '/uploads/requests/req-079/photo_req-079_1.jpg', 'photo_req-079_1.jpg', 0),
('req-079', '/uploads/requests/req-079/photo_req-079_2.jpg', 'photo_req-079_2.jpg', 1),
('req-080', '/uploads/requests/req-080/photo_req-080_1.jpg', 'photo_req-080_1.jpg', 0),
('req-080', '/uploads/requests/req-080/photo_req-080_2.jpg', 'photo_req-080_2.jpg', 1),
('req-080', '/uploads/requests/req-080/photo_req-080_3.jpg', 'photo_req-080_3.jpg', 2),
('req-082', '/uploads/requests/req-082/photo_req-082_1.jpg', 'photo_req-082_1.jpg', 0),
('req-082', '/uploads/requests/req-082/photo_req-082_2.jpg', 'photo_req-082_2.jpg', 1),
('req-083', '/uploads/requests/req-083/photo_req-083_1.jpg', 'photo_req-083_1.jpg', 0),
('req-083', '/uploads/requests/req-083/photo_req-083_2.jpg', 'photo_req-083_2.jpg', 1),
('req-083', '/uploads/requests/req-083/photo_req-083_3.jpg', 'photo_req-083_3.jpg', 2),
('req-085', '/uploads/requests/req-085/photo_req-085_1.jpg', 'photo_req-085_1.jpg', 0),
('req-085', '/uploads/requests/req-085/photo_req-085_2.jpg', 'photo_req-085_2.jpg', 1),
('req-086', '/uploads/requests/req-086/photo_req-086_1.jpg', 'photo_req-086_1.jpg', 0),
('req-086', '/uploads/requests/req-086/photo_req-086_2.jpg', 'photo_req-086_2.jpg', 1),
('req-086', '/uploads/requests/req-086/photo_req-086_3.jpg', 'photo_req-086_3.jpg', 2),
('req-088', '/uploads/requests/req-088/photo_req-088_1.jpg', 'photo_req-088_1.jpg', 0),
('req-088', '/uploads/requests/req-088/photo_req-088_2.jpg', 'photo_req-088_2.jpg', 1),
('req-089', '/uploads/requests/req-089/photo_req-089_1.jpg', 'photo_req-089_1.jpg', 0),
('req-089', '/uploads/requests/req-089/photo_req-089_2.jpg', 'photo_req-089_2.jpg', 1),
('req-089', '/uploads/requests/req-089/photo_req-089_3.jpg', 'photo_req-089_3.jpg', 2),
('req-091', '/uploads/requests/req-091/photo_req-091_1.jpg', 'photo_req-091_1.jpg', 0),
('req-091', '/uploads/requests/req-091/photo_req-091_2.jpg', 'photo_req-091_2.jpg', 1),
('req-092', '/uploads/requests/req-092/photo_req-092_1.jpg', 'photo_req-092_1.jpg', 0),
('req-092', '/uploads/requests/req-092/photo_req-092_2.jpg', 'photo_req-092_2.jpg', 1),
('req-092', '/uploads/requests/req-092/photo_req-092_3.jpg', 'photo_req-092_3.jpg', 2),
('req-094', '/uploads/requests/req-094/photo_req-094_1.jpg', 'photo_req-094_1.jpg', 0),
('req-094', '/uploads/requests/req-094/photo_req-094_2.jpg', 'photo_req-094_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-095', '/uploads/requests/req-095/photo_req-095_1.jpg', 'photo_req-095_1.jpg', 0),
('req-095', '/uploads/requests/req-095/photo_req-095_2.jpg', 'photo_req-095_2.jpg', 1),
('req-095', '/uploads/requests/req-095/photo_req-095_3.jpg', 'photo_req-095_3.jpg', 2),
('req-097', '/uploads/requests/req-097/photo_req-097_1.jpg', 'photo_req-097_1.jpg', 0),
('req-097', '/uploads/requests/req-097/photo_req-097_2.jpg', 'photo_req-097_2.jpg', 1),
('req-098', '/uploads/requests/req-098/photo_req-098_1.jpg', 'photo_req-098_1.jpg', 0),
('req-098', '/uploads/requests/req-098/photo_req-098_2.jpg', 'photo_req-098_2.jpg', 1),
('req-098', '/uploads/requests/req-098/photo_req-098_3.jpg', 'photo_req-098_3.jpg', 2),
('req-100', '/uploads/requests/req-100/photo_req-100_1.jpg', 'photo_req-100_1.jpg', 0),
('req-100', '/uploads/requests/req-100/photo_req-100_2.jpg', 'photo_req-100_2.jpg', 1),
('req-101', '/uploads/requests/req-101/photo_req-101_1.jpg', 'photo_req-101_1.jpg', 0),
('req-101', '/uploads/requests/req-101/photo_req-101_2.jpg', 'photo_req-101_2.jpg', 1),
('req-101', '/uploads/requests/req-101/photo_req-101_3.jpg', 'photo_req-101_3.jpg', 2),
('req-103', '/uploads/requests/req-103/photo_req-103_1.jpg', 'photo_req-103_1.jpg', 0),
('req-103', '/uploads/requests/req-103/photo_req-103_2.jpg', 'photo_req-103_2.jpg', 1),
('req-104', '/uploads/requests/req-104/photo_req-104_1.jpg', 'photo_req-104_1.jpg', 0),
('req-104', '/uploads/requests/req-104/photo_req-104_2.jpg', 'photo_req-104_2.jpg', 1),
('req-104', '/uploads/requests/req-104/photo_req-104_3.jpg', 'photo_req-104_3.jpg', 2),
('req-106', '/uploads/requests/req-106/photo_req-106_1.jpg', 'photo_req-106_1.jpg', 0),
('req-106', '/uploads/requests/req-106/photo_req-106_2.jpg', 'photo_req-106_2.jpg', 1),
('req-107', '/uploads/requests/req-107/photo_req-107_1.jpg', 'photo_req-107_1.jpg', 0),
('req-107', '/uploads/requests/req-107/photo_req-107_2.jpg', 'photo_req-107_2.jpg', 1),
('req-107', '/uploads/requests/req-107/photo_req-107_3.jpg', 'photo_req-107_3.jpg', 2),
('req-109', '/uploads/requests/req-109/photo_req-109_1.jpg', 'photo_req-109_1.jpg', 0),
('req-109', '/uploads/requests/req-109/photo_req-109_2.jpg', 'photo_req-109_2.jpg', 1),
('req-110', '/uploads/requests/req-110/photo_req-110_1.jpg', 'photo_req-110_1.jpg', 0),
('req-110', '/uploads/requests/req-110/photo_req-110_2.jpg', 'photo_req-110_2.jpg', 1),
('req-110', '/uploads/requests/req-110/photo_req-110_3.jpg', 'photo_req-110_3.jpg', 2),
('req-112', '/uploads/requests/req-112/photo_req-112_1.jpg', 'photo_req-112_1.jpg', 0),
('req-112', '/uploads/requests/req-112/photo_req-112_2.jpg', 'photo_req-112_2.jpg', 1),
('req-113', '/uploads/requests/req-113/photo_req-113_1.jpg', 'photo_req-113_1.jpg', 0),
('req-113', '/uploads/requests/req-113/photo_req-113_2.jpg', 'photo_req-113_2.jpg', 1),
('req-113', '/uploads/requests/req-113/photo_req-113_3.jpg', 'photo_req-113_3.jpg', 2),
('req-115', '/uploads/requests/req-115/photo_req-115_1.jpg', 'photo_req-115_1.jpg', 0),
('req-115', '/uploads/requests/req-115/photo_req-115_2.jpg', 'photo_req-115_2.jpg', 1),
('req-116', '/uploads/requests/req-116/photo_req-116_1.jpg', 'photo_req-116_1.jpg', 0),
('req-116', '/uploads/requests/req-116/photo_req-116_2.jpg', 'photo_req-116_2.jpg', 1),
('req-116', '/uploads/requests/req-116/photo_req-116_3.jpg', 'photo_req-116_3.jpg', 2),
('req-118', '/uploads/requests/req-118/photo_req-118_1.jpg', 'photo_req-118_1.jpg', 0),
('req-118', '/uploads/requests/req-118/photo_req-118_2.jpg', 'photo_req-118_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-119', '/uploads/requests/req-119/photo_req-119_1.jpg', 'photo_req-119_1.jpg', 0),
('req-119', '/uploads/requests/req-119/photo_req-119_2.jpg', 'photo_req-119_2.jpg', 1),
('req-119', '/uploads/requests/req-119/photo_req-119_3.jpg', 'photo_req-119_3.jpg', 2),
('req-121', '/uploads/requests/req-121/photo_req-121_1.jpg', 'photo_req-121_1.jpg', 0),
('req-121', '/uploads/requests/req-121/photo_req-121_2.jpg', 'photo_req-121_2.jpg', 1),
('req-122', '/uploads/requests/req-122/photo_req-122_1.jpg', 'photo_req-122_1.jpg', 0),
('req-122', '/uploads/requests/req-122/photo_req-122_2.jpg', 'photo_req-122_2.jpg', 1),
('req-122', '/uploads/requests/req-122/photo_req-122_3.jpg', 'photo_req-122_3.jpg', 2),
('req-124', '/uploads/requests/req-124/photo_req-124_1.jpg', 'photo_req-124_1.jpg', 0),
('req-124', '/uploads/requests/req-124/photo_req-124_2.jpg', 'photo_req-124_2.jpg', 1),
('req-125', '/uploads/requests/req-125/photo_req-125_1.jpg', 'photo_req-125_1.jpg', 0),
('req-125', '/uploads/requests/req-125/photo_req-125_2.jpg', 'photo_req-125_2.jpg', 1),
('req-125', '/uploads/requests/req-125/photo_req-125_3.jpg', 'photo_req-125_3.jpg', 2),
('req-127', '/uploads/requests/req-127/photo_req-127_1.jpg', 'photo_req-127_1.jpg', 0),
('req-127', '/uploads/requests/req-127/photo_req-127_2.jpg', 'photo_req-127_2.jpg', 1),
('req-128', '/uploads/requests/req-128/photo_req-128_1.jpg', 'photo_req-128_1.jpg', 0),
('req-128', '/uploads/requests/req-128/photo_req-128_2.jpg', 'photo_req-128_2.jpg', 1),
('req-128', '/uploads/requests/req-128/photo_req-128_3.jpg', 'photo_req-128_3.jpg', 2),
('req-130', '/uploads/requests/req-130/photo_req-130_1.jpg', 'photo_req-130_1.jpg', 0),
('req-130', '/uploads/requests/req-130/photo_req-130_2.jpg', 'photo_req-130_2.jpg', 1),
('req-131', '/uploads/requests/req-131/photo_req-131_1.jpg', 'photo_req-131_1.jpg', 0),
('req-131', '/uploads/requests/req-131/photo_req-131_2.jpg', 'photo_req-131_2.jpg', 1),
('req-131', '/uploads/requests/req-131/photo_req-131_3.jpg', 'photo_req-131_3.jpg', 2),
('req-133', '/uploads/requests/req-133/photo_req-133_1.jpg', 'photo_req-133_1.jpg', 0),
('req-133', '/uploads/requests/req-133/photo_req-133_2.jpg', 'photo_req-133_2.jpg', 1),
('req-134', '/uploads/requests/req-134/photo_req-134_1.jpg', 'photo_req-134_1.jpg', 0),
('req-134', '/uploads/requests/req-134/photo_req-134_2.jpg', 'photo_req-134_2.jpg', 1),
('req-134', '/uploads/requests/req-134/photo_req-134_3.jpg', 'photo_req-134_3.jpg', 2),
('req-136', '/uploads/requests/req-136/photo_req-136_1.jpg', 'photo_req-136_1.jpg', 0),
('req-136', '/uploads/requests/req-136/photo_req-136_2.jpg', 'photo_req-136_2.jpg', 1),
('req-137', '/uploads/requests/req-137/photo_req-137_1.jpg', 'photo_req-137_1.jpg', 0),
('req-137', '/uploads/requests/req-137/photo_req-137_2.jpg', 'photo_req-137_2.jpg', 1),
('req-137', '/uploads/requests/req-137/photo_req-137_3.jpg', 'photo_req-137_3.jpg', 2),
('req-139', '/uploads/requests/req-139/photo_req-139_1.jpg', 'photo_req-139_1.jpg', 0),
('req-139', '/uploads/requests/req-139/photo_req-139_2.jpg', 'photo_req-139_2.jpg', 1),
('req-140', '/uploads/requests/req-140/photo_req-140_1.jpg', 'photo_req-140_1.jpg', 0),
('req-140', '/uploads/requests/req-140/photo_req-140_2.jpg', 'photo_req-140_2.jpg', 1),
('req-140', '/uploads/requests/req-140/photo_req-140_3.jpg', 'photo_req-140_3.jpg', 2),
('req-142', '/uploads/requests/req-142/photo_req-142_1.jpg', 'photo_req-142_1.jpg', 0),
('req-142', '/uploads/requests/req-142/photo_req-142_2.jpg', 'photo_req-142_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-143', '/uploads/requests/req-143/photo_req-143_1.jpg', 'photo_req-143_1.jpg', 0),
('req-143', '/uploads/requests/req-143/photo_req-143_2.jpg', 'photo_req-143_2.jpg', 1),
('req-143', '/uploads/requests/req-143/photo_req-143_3.jpg', 'photo_req-143_3.jpg', 2),
('req-145', '/uploads/requests/req-145/photo_req-145_1.jpg', 'photo_req-145_1.jpg', 0),
('req-145', '/uploads/requests/req-145/photo_req-145_2.jpg', 'photo_req-145_2.jpg', 1),
('req-146', '/uploads/requests/req-146/photo_req-146_1.jpg', 'photo_req-146_1.jpg', 0),
('req-146', '/uploads/requests/req-146/photo_req-146_2.jpg', 'photo_req-146_2.jpg', 1),
('req-146', '/uploads/requests/req-146/photo_req-146_3.jpg', 'photo_req-146_3.jpg', 2),
('req-148', '/uploads/requests/req-148/photo_req-148_1.jpg', 'photo_req-148_1.jpg', 0),
('req-148', '/uploads/requests/req-148/photo_req-148_2.jpg', 'photo_req-148_2.jpg', 1),
('req-149', '/uploads/requests/req-149/photo_req-149_1.jpg', 'photo_req-149_1.jpg', 0),
('req-149', '/uploads/requests/req-149/photo_req-149_2.jpg', 'photo_req-149_2.jpg', 1),
('req-149', '/uploads/requests/req-149/photo_req-149_3.jpg', 'photo_req-149_3.jpg', 2),
('req-151', '/uploads/requests/req-151/photo_req-151_1.jpg', 'photo_req-151_1.jpg', 0),
('req-151', '/uploads/requests/req-151/photo_req-151_2.jpg', 'photo_req-151_2.jpg', 1),
('req-152', '/uploads/requests/req-152/photo_req-152_1.jpg', 'photo_req-152_1.jpg', 0),
('req-152', '/uploads/requests/req-152/photo_req-152_2.jpg', 'photo_req-152_2.jpg', 1),
('req-152', '/uploads/requests/req-152/photo_req-152_3.jpg', 'photo_req-152_3.jpg', 2),
('req-154', '/uploads/requests/req-154/photo_req-154_1.jpg', 'photo_req-154_1.jpg', 0),
('req-154', '/uploads/requests/req-154/photo_req-154_2.jpg', 'photo_req-154_2.jpg', 1),
('req-155', '/uploads/requests/req-155/photo_req-155_1.jpg', 'photo_req-155_1.jpg', 0),
('req-155', '/uploads/requests/req-155/photo_req-155_2.jpg', 'photo_req-155_2.jpg', 1),
('req-155', '/uploads/requests/req-155/photo_req-155_3.jpg', 'photo_req-155_3.jpg', 2),
('req-157', '/uploads/requests/req-157/photo_req-157_1.jpg', 'photo_req-157_1.jpg', 0),
('req-157', '/uploads/requests/req-157/photo_req-157_2.jpg', 'photo_req-157_2.jpg', 1),
('req-158', '/uploads/requests/req-158/photo_req-158_1.jpg', 'photo_req-158_1.jpg', 0),
('req-158', '/uploads/requests/req-158/photo_req-158_2.jpg', 'photo_req-158_2.jpg', 1),
('req-158', '/uploads/requests/req-158/photo_req-158_3.jpg', 'photo_req-158_3.jpg', 2),
('req-160', '/uploads/requests/req-160/photo_req-160_1.jpg', 'photo_req-160_1.jpg', 0),
('req-160', '/uploads/requests/req-160/photo_req-160_2.jpg', 'photo_req-160_2.jpg', 1),
('req-161', '/uploads/requests/req-161/photo_req-161_1.jpg', 'photo_req-161_1.jpg', 0),
('req-161', '/uploads/requests/req-161/photo_req-161_2.jpg', 'photo_req-161_2.jpg', 1),
('req-161', '/uploads/requests/req-161/photo_req-161_3.jpg', 'photo_req-161_3.jpg', 2),
('req-163', '/uploads/requests/req-163/photo_req-163_1.jpg', 'photo_req-163_1.jpg', 0),
('req-163', '/uploads/requests/req-163/photo_req-163_2.jpg', 'photo_req-163_2.jpg', 1),
('req-164', '/uploads/requests/req-164/photo_req-164_1.jpg', 'photo_req-164_1.jpg', 0),
('req-164', '/uploads/requests/req-164/photo_req-164_2.jpg', 'photo_req-164_2.jpg', 1),
('req-164', '/uploads/requests/req-164/photo_req-164_3.jpg', 'photo_req-164_3.jpg', 2),
('req-166', '/uploads/requests/req-166/photo_req-166_1.jpg', 'photo_req-166_1.jpg', 0),
('req-166', '/uploads/requests/req-166/photo_req-166_2.jpg', 'photo_req-166_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-167', '/uploads/requests/req-167/photo_req-167_1.jpg', 'photo_req-167_1.jpg', 0),
('req-167', '/uploads/requests/req-167/photo_req-167_2.jpg', 'photo_req-167_2.jpg', 1),
('req-167', '/uploads/requests/req-167/photo_req-167_3.jpg', 'photo_req-167_3.jpg', 2),
('req-169', '/uploads/requests/req-169/photo_req-169_1.jpg', 'photo_req-169_1.jpg', 0),
('req-169', '/uploads/requests/req-169/photo_req-169_2.jpg', 'photo_req-169_2.jpg', 1),
('req-170', '/uploads/requests/req-170/photo_req-170_1.jpg', 'photo_req-170_1.jpg', 0),
('req-170', '/uploads/requests/req-170/photo_req-170_2.jpg', 'photo_req-170_2.jpg', 1),
('req-170', '/uploads/requests/req-170/photo_req-170_3.jpg', 'photo_req-170_3.jpg', 2),
('req-172', '/uploads/requests/req-172/photo_req-172_1.jpg', 'photo_req-172_1.jpg', 0),
('req-172', '/uploads/requests/req-172/photo_req-172_2.jpg', 'photo_req-172_2.jpg', 1),
('req-173', '/uploads/requests/req-173/photo_req-173_1.jpg', 'photo_req-173_1.jpg', 0),
('req-173', '/uploads/requests/req-173/photo_req-173_2.jpg', 'photo_req-173_2.jpg', 1),
('req-173', '/uploads/requests/req-173/photo_req-173_3.jpg', 'photo_req-173_3.jpg', 2),
('req-175', '/uploads/requests/req-175/photo_req-175_1.jpg', 'photo_req-175_1.jpg', 0),
('req-175', '/uploads/requests/req-175/photo_req-175_2.jpg', 'photo_req-175_2.jpg', 1),
('req-176', '/uploads/requests/req-176/photo_req-176_1.jpg', 'photo_req-176_1.jpg', 0),
('req-176', '/uploads/requests/req-176/photo_req-176_2.jpg', 'photo_req-176_2.jpg', 1),
('req-176', '/uploads/requests/req-176/photo_req-176_3.jpg', 'photo_req-176_3.jpg', 2),
('req-178', '/uploads/requests/req-178/photo_req-178_1.jpg', 'photo_req-178_1.jpg', 0),
('req-178', '/uploads/requests/req-178/photo_req-178_2.jpg', 'photo_req-178_2.jpg', 1),
('req-179', '/uploads/requests/req-179/photo_req-179_1.jpg', 'photo_req-179_1.jpg', 0),
('req-179', '/uploads/requests/req-179/photo_req-179_2.jpg', 'photo_req-179_2.jpg', 1),
('req-179', '/uploads/requests/req-179/photo_req-179_3.jpg', 'photo_req-179_3.jpg', 2),
('req-181', '/uploads/requests/req-181/photo_req-181_1.jpg', 'photo_req-181_1.jpg', 0),
('req-181', '/uploads/requests/req-181/photo_req-181_2.jpg', 'photo_req-181_2.jpg', 1),
('req-182', '/uploads/requests/req-182/photo_req-182_1.jpg', 'photo_req-182_1.jpg', 0),
('req-182', '/uploads/requests/req-182/photo_req-182_2.jpg', 'photo_req-182_2.jpg', 1),
('req-182', '/uploads/requests/req-182/photo_req-182_3.jpg', 'photo_req-182_3.jpg', 2),
('req-184', '/uploads/requests/req-184/photo_req-184_1.jpg', 'photo_req-184_1.jpg', 0),
('req-184', '/uploads/requests/req-184/photo_req-184_2.jpg', 'photo_req-184_2.jpg', 1),
('req-185', '/uploads/requests/req-185/photo_req-185_1.jpg', 'photo_req-185_1.jpg', 0),
('req-185', '/uploads/requests/req-185/photo_req-185_2.jpg', 'photo_req-185_2.jpg', 1),
('req-185', '/uploads/requests/req-185/photo_req-185_3.jpg', 'photo_req-185_3.jpg', 2),
('req-187', '/uploads/requests/req-187/photo_req-187_1.jpg', 'photo_req-187_1.jpg', 0),
('req-187', '/uploads/requests/req-187/photo_req-187_2.jpg', 'photo_req-187_2.jpg', 1),
('req-188', '/uploads/requests/req-188/photo_req-188_1.jpg', 'photo_req-188_1.jpg', 0),
('req-188', '/uploads/requests/req-188/photo_req-188_2.jpg', 'photo_req-188_2.jpg', 1),
('req-188', '/uploads/requests/req-188/photo_req-188_3.jpg', 'photo_req-188_3.jpg', 2),
('req-190', '/uploads/requests/req-190/photo_req-190_1.jpg', 'photo_req-190_1.jpg', 0),
('req-190', '/uploads/requests/req-190/photo_req-190_2.jpg', 'photo_req-190_2.jpg', 1);

INSERT IGNORE INTO `request_attachment` (`request_id`, `file_path`, `file_name`, `sort_order`) VALUES
('req-191', '/uploads/requests/req-191/photo_req-191_1.jpg', 'photo_req-191_1.jpg', 0),
('req-191', '/uploads/requests/req-191/photo_req-191_2.jpg', 'photo_req-191_2.jpg', 1),
('req-191', '/uploads/requests/req-191/photo_req-191_3.jpg', 'photo_req-191_3.jpg', 2),
('req-193', '/uploads/requests/req-193/photo_req-193_1.jpg', 'photo_req-193_1.jpg', 0),
('req-193', '/uploads/requests/req-193/photo_req-193_2.jpg', 'photo_req-193_2.jpg', 1),
('req-194', '/uploads/requests/req-194/photo_req-194_1.jpg', 'photo_req-194_1.jpg', 0),
('req-194', '/uploads/requests/req-194/photo_req-194_2.jpg', 'photo_req-194_2.jpg', 1),
('req-194', '/uploads/requests/req-194/photo_req-194_3.jpg', 'photo_req-194_3.jpg', 2),
('req-196', '/uploads/requests/req-196/photo_req-196_1.jpg', 'photo_req-196_1.jpg', 0),
('req-196', '/uploads/requests/req-196/photo_req-196_2.jpg', 'photo_req-196_2.jpg', 1),
('req-197', '/uploads/requests/req-197/photo_req-197_1.jpg', 'photo_req-197_1.jpg', 0),
('req-197', '/uploads/requests/req-197/photo_req-197_2.jpg', 'photo_req-197_2.jpg', 1),
('req-197', '/uploads/requests/req-197/photo_req-197_3.jpg', 'photo_req-197_3.jpg', 2),
('req-199', '/uploads/requests/req-199/photo_req-199_1.jpg', 'photo_req-199_1.jpg', 0),
('req-199', '/uploads/requests/req-199/photo_req-199_2.jpg', 'photo_req-199_2.jpg', 1),
('req-200', '/uploads/requests/req-200/photo_req-200_1.jpg', 'photo_req-200_1.jpg', 0),
('req-200', '/uploads/requests/req-200/photo_req-200_2.jpg', 'photo_req-200_2.jpg', 1),
('req-200', '/uploads/requests/req-200/photo_req-200_3.jpg', 'photo_req-200_3.jpg', 2);

-- 11. HISTORIQUE DES STATUTS (status_event)
INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-ex-001', 'req-fuite-evier', 'u-client-sarah', NULL, 'SENT', '2026-11-13 12:00:00'),
('ev-ex-002', 'req-fuite-evier', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-14 12:00:00'),
('ev-ex-003', 'req-fuite-evier', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-15 12:00:00'),
('ev-ex-004', 'req-fuite-evier', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-16 12:00:00'),
('ev-ex-005', 'req-fuite-evier', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-11-18 12:00:00'),
('ev-ex-006', 'req-fuite-evier', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-19 12:00:00'),
('ev-001-01', 'req-001', 'u-client-sarah', NULL, 'SENT', '2026-10-12 13:14:00'),
('ev-002-01', 'req-002', 'u-client-sarah', NULL, 'SENT', '2026-11-26 05:27:00'),
('ev-002-02', 'req-002', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-26 09:27:00'),
('ev-003-01', 'req-003', 'u-client-sarah', NULL, 'SENT', '2026-11-29 22:37:00'),
('ev-003-02', 'req-003', 'u-art-031', 'SENT', 'QUOTE_RECEIVED', '2026-11-30 02:37:00'),
('ev-003-03', 'req-003', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-30 09:37:00'),
('ev-004-01', 'req-004', 'u-client-sarah', NULL, 'SENT', '2026-10-12 01:28:00'),
('ev-004-02', 'req-004', 'u-art-rachid', 'SENT', 'QUOTE_RECEIVED', '2026-10-12 05:28:00'),
('ev-004-03', 'req-004', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-12 12:28:00'),
('ev-004-04', 'req-004', 'u-art-rachid', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-12 22:28:00'),
('ev-005-01', 'req-005', 'u-client-sarah', NULL, 'SENT', '2026-12-01 11:50:00'),
('ev-005-02', 'req-005', 'u-multi-1', 'SENT', 'QUOTE_RECEIVED', '2026-12-01 15:50:00'),
('ev-005-03', 'req-005', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-01 22:50:00'),
('ev-005-04', 'req-005', 'u-multi-1', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-02 08:50:00'),
('ev-005-05', 'req-005', 'u-multi-1', 'SCHEDULED', 'IN_PROGRESS', '2026-12-02 21:50:00'),
('ev-006-01', 'req-006', 'u-client-sarah', NULL, 'SENT', '2026-11-03 02:53:00'),
('ev-006-02', 'req-006', 'u-art-022', 'SENT', 'QUOTE_RECEIVED', '2026-11-03 06:53:00'),
('ev-006-03', 'req-006', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-03 13:53:00'),
('ev-006-04', 'req-006', 'u-art-022', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-03 23:53:00'),
('ev-006-05', 'req-006', 'u-art-022', 'SCHEDULED', 'IN_PROGRESS', '2026-11-04 12:53:00'),
('ev-006-06', 'req-006', 'u-art-022', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-05 04:53:00'),
('ev-007-01', 'req-007', 'u-client-sarah', NULL, 'SENT', '2026-11-17 23:24:00'),
('ev-007-02', 'req-007', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 03:24:00'),
('ev-007-03', 'req-007', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-18 10:24:00'),
('ev-007-04', 'req-007', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-18 20:24:00'),
('ev-007-05', 'req-007', 'u-art-017', 'SCHEDULED', 'IN_PROGRESS', '2026-11-19 09:24:00'),
('ev-007-06', 'req-007', 'u-art-017', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-20 01:24:00'),
('ev-007-07', 'req-007', 'u-client-sarah', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-20 20:24:00'),
('ev-008-01', 'req-008', 'u-client-sarah', NULL, 'SENT', '2026-11-16 23:13:00'),
('ev-008-02', 'req-008', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-17 03:13:00'),
('ev-008-03', 'req-008', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-17 10:13:00'),
('ev-008-04', 'req-008', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-17 20:13:00'),
('ev-008-05', 'req-008', 'u-art-018', 'SCHEDULED', 'IN_PROGRESS', '2026-11-18 09:13:00'),
('ev-008-06', 'req-008', 'u-art-018', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-19 01:13:00'),
('ev-008-07', 'req-008', 'u-client-sarah', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-19 20:13:00'),
('ev-008-08', 'req-008', 'u-art-018', 'VALIDATED', 'CLOSED', '2026-11-20 18:13:00'),
('ev-009-01', 'req-009', 'u-client-sarah', NULL, 'SENT', '2026-11-21 06:11:00'),
('ev-009-02', 'req-009', NULL, 'SENT', 'EXPIRED', '2026-11-21 10:11:00'),
('ev-010-01', 'req-010', 'u-client-sarah', NULL, 'SENT', '2026-11-12 17:09:00'),
('ev-010-02', 'req-010', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-11-12 21:09:00'),
('ev-010-03', 'req-010', 'u-client-sarah', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-13 04:09:00'),
('ev-011-01', 'req-011', 'u-client-sarah', NULL, 'SENT', '2026-10-13 01:08:00'),
('ev-011-02', 'req-011', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-10-13 05:08:00'),
('ev-011-03', 'req-011', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-13 12:08:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-011-04', 'req-011', 'u-art-032', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-13 22:08:00'),
('ev-011-05', 'req-011', 'u-art-032', 'SCHEDULED', 'IN_PROGRESS', '2026-10-14 11:08:00'),
('ev-011-06', 'req-011', 'u-client-sarah', 'IN_PROGRESS', 'DISPUTED', '2026-10-15 03:08:00'),
('ev-012-01', 'req-012', 'u-client-sarah', NULL, 'SENT', '2026-11-24 21:31:00'),
('ev-013-01', 'req-013', 'u-client-sarah', NULL, 'SENT', '2026-10-21 03:30:00'),
('ev-013-02', 'req-013', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-10-21 07:30:00'),
('ev-014-01', 'req-014', 'u-client-sarah', NULL, 'SENT', '2026-11-05 17:26:00'),
('ev-014-02', 'req-014', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-05 21:26:00'),
('ev-014-03', 'req-014', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-06 04:26:00'),
('ev-015-01', 'req-015', 'u-client-sarah', NULL, 'SENT', '2026-12-04 07:42:00'),
('ev-015-02', 'req-015', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-12-04 11:42:00'),
('ev-015-03', 'req-015', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-04 18:42:00'),
('ev-015-04', 'req-015', 'u-art-amina', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-05 04:42:00'),
('ev-016-01', 'req-016', 'u-client-sarah', NULL, 'SENT', '2026-10-16 01:39:00'),
('ev-016-02', 'req-016', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-10-16 05:39:00'),
('ev-016-03', 'req-016', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-16 12:39:00'),
('ev-016-04', 'req-016', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-16 22:39:00'),
('ev-016-05', 'req-016', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-10-17 11:39:00'),
('ev-017-01', 'req-017', 'u-client-sarah', NULL, 'SENT', '2026-10-10 03:10:00'),
('ev-017-02', 'req-017', 'u-art-028', 'SENT', 'QUOTE_RECEIVED', '2026-10-10 07:10:00'),
('ev-017-03', 'req-017', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-10 14:10:00'),
('ev-017-04', 'req-017', 'u-art-028', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-11 00:10:00'),
('ev-017-05', 'req-017', 'u-art-028', 'SCHEDULED', 'IN_PROGRESS', '2026-10-11 13:10:00'),
('ev-017-06', 'req-017', 'u-art-028', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-12 05:10:00'),
('ev-018-01', 'req-018', 'u-client-sarah', NULL, 'SENT', '2026-11-01 03:04:00'),
('ev-018-02', 'req-018', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-01 07:04:00'),
('ev-018-03', 'req-018', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-01 14:04:00'),
('ev-018-04', 'req-018', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-02 00:04:00'),
('ev-018-05', 'req-018', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-11-02 13:04:00'),
('ev-018-06', 'req-018', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-03 05:04:00'),
('ev-018-07', 'req-018', 'u-client-sarah', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-04 00:04:00'),
('ev-019-01', 'req-019', 'u-client-sarah', NULL, 'SENT', '2026-10-13 15:08:00'),
('ev-019-02', 'req-019', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-10-13 19:08:00'),
('ev-019-03', 'req-019', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-14 02:08:00'),
('ev-019-04', 'req-019', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-14 12:08:00'),
('ev-019-05', 'req-019', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-10-15 01:08:00'),
('ev-019-06', 'req-019', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-15 17:08:00'),
('ev-019-07', 'req-019', 'u-client-sarah', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-16 12:08:00'),
('ev-019-08', 'req-019', 'u-art-ahmed', 'VALIDATED', 'CLOSED', '2026-10-17 10:08:00'),
('ev-020-01', 'req-020', 'u-client-sarah', NULL, 'SENT', '2026-10-16 02:21:00'),
('ev-020-02', 'req-020', NULL, 'SENT', 'EXPIRED', '2026-10-16 06:21:00'),
('ev-021-01', 'req-021', 'u-client-sarah', NULL, 'SENT', '2026-11-19 14:16:00'),
('ev-021-02', 'req-021', 'u-art-nadia', 'SENT', 'QUOTE_RECEIVED', '2026-11-19 18:16:00'),
('ev-021-03', 'req-021', 'u-client-sarah', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-20 01:16:00'),
('ev-022-01', 'req-022', 'u-client-sarah', NULL, 'SENT', '2026-10-30 11:20:00'),
('ev-022-02', 'req-022', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-10-30 15:20:00'),
('ev-022-03', 'req-022', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-30 22:20:00'),
('ev-022-04', 'req-022', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-31 08:20:00'),
('ev-022-05', 'req-022', 'u-art-017', 'SCHEDULED', 'IN_PROGRESS', '2026-10-31 21:20:00'),
('ev-022-06', 'req-022', 'u-client-sarah', 'IN_PROGRESS', 'DISPUTED', '2026-11-01 13:20:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-023-01', 'req-023', 'u-client-047', NULL, 'SENT', '2026-11-24 22:23:00'),
('ev-023-02', 'req-023', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-25 02:23:00'),
('ev-023-03', 'req-023', 'u-client-047', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-25 09:23:00'),
('ev-023-04', 'req-023', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-25 19:23:00'),
('ev-024-01', 'req-024', 'u-client-054', NULL, 'SENT', '2026-12-02 08:11:00'),
('ev-024-02', 'req-024', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-12-02 12:11:00'),
('ev-024-03', 'req-024', 'u-client-054', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-02 19:11:00'),
('ev-024-04', 'req-024', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-03 05:11:00'),
('ev-024-05', 'req-024', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-12-03 18:11:00'),
('ev-024-06', 'req-024', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-12-04 10:11:00'),
('ev-024-07', 'req-024', 'u-client-054', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-12-05 05:11:00'),
('ev-025-01', 'req-025', 'u-client-004', NULL, 'SENT', '2026-11-03 03:51:00'),
('ev-025-02', 'req-025', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-11-03 07:51:00'),
('ev-025-03', 'req-025', 'u-client-004', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-03 14:51:00'),
('ev-026-01', 'req-026', 'u-client-011', NULL, 'SENT', '2026-11-30 14:50:00'),
('ev-026-02', 'req-026', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-11-30 18:50:00'),
('ev-027-01', 'req-027', 'u-client-018', NULL, 'SENT', '2026-10-30 20:10:00'),
('ev-027-02', 'req-027', 'u-art-036', 'SENT', 'QUOTE_RECEIVED', '2026-10-31 00:10:00'),
('ev-027-03', 'req-027', 'u-client-018', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-31 07:10:00'),
('ev-027-04', 'req-027', 'u-art-036', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-31 17:10:00'),
('ev-027-05', 'req-027', 'u-art-036', 'SCHEDULED', 'IN_PROGRESS', '2026-11-01 06:10:00'),
('ev-028-01', 'req-028', 'u-client-025', NULL, 'SENT', '2026-11-12 07:14:00'),
('ev-028-02', 'req-028', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-12 11:14:00'),
('ev-028-03', 'req-028', 'u-client-025', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-12 18:14:00'),
('ev-028-04', 'req-028', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-13 04:14:00'),
('ev-028-05', 'req-028', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-11-13 17:14:00'),
('ev-028-06', 'req-028', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-14 09:14:00'),
('ev-028-07', 'req-028', 'u-client-025', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-15 04:14:00'),
('ev-028-08', 'req-028', 'u-art-ahmed', 'VALIDATED', 'CLOSED', '2026-11-16 02:14:00'),
('ev-029-01', 'req-029', 'u-client-032', NULL, 'SENT', '2026-10-29 13:19:00'),
('ev-029-02', 'req-029', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-10-29 17:19:00'),
('ev-029-03', 'req-029', 'u-client-032', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-30 00:19:00'),
('ev-029-04', 'req-029', 'u-art-imane', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-30 10:19:00'),
('ev-029-05', 'req-029', 'u-art-imane', 'SCHEDULED', 'IN_PROGRESS', '2026-10-30 23:19:00'),
('ev-029-06', 'req-029', 'u-client-032', 'IN_PROGRESS', 'DISPUTED', '2026-10-31 15:19:00'),
('ev-030-01', 'req-030', 'u-client-039', NULL, 'SENT', '2026-10-20 20:42:00'),
('ev-030-02', 'req-030', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-10-21 00:42:00'),
('ev-030-03', 'req-030', 'u-client-039', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-21 07:42:00'),
('ev-031-01', 'req-031', 'u-client-046', NULL, 'SENT', '2026-10-10 00:10:00'),
('ev-031-02', 'req-031', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-10-10 04:10:00'),
('ev-031-03', 'req-031', 'u-client-046', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-10 11:10:00'),
('ev-031-04', 'req-031', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-10 21:10:00'),
('ev-031-05', 'req-031', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-10-11 10:10:00'),
('ev-031-06', 'req-031', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-12 02:10:00'),
('ev-032-01', 'req-032', 'u-client-053', NULL, 'SENT', '2026-11-04 03:00:00'),
('ev-032-02', 'req-032', NULL, 'SENT', 'EXPIRED', '2026-11-04 07:00:00'),
('ev-033-01', 'req-033', 'u-client-003', NULL, 'SENT', '2026-11-19 00:18:00'),
('ev-034-01', 'req-034', 'u-client-010', NULL, 'SENT', '2026-11-25 17:33:00'),
('ev-034-02', 'req-034', 'u-art-rachid', 'SENT', 'QUOTE_RECEIVED', '2026-11-25 21:33:00'),
('ev-034-03', 'req-034', 'u-client-010', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-26 04:33:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-034-04', 'req-034', 'u-art-rachid', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-26 14:33:00'),
('ev-035-01', 'req-035', 'u-client-017', NULL, 'SENT', '2026-11-24 14:08:00'),
('ev-035-02', 'req-035', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-24 18:08:00'),
('ev-035-03', 'req-035', 'u-client-017', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-25 01:08:00'),
('ev-035-04', 'req-035', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-25 11:08:00'),
('ev-035-05', 'req-035', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-11-26 00:08:00'),
('ev-035-06', 'req-035', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-26 16:08:00'),
('ev-035-07', 'req-035', 'u-client-017', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-27 11:08:00'),
('ev-036-01', 'req-036', 'u-client-024', NULL, 'SENT', '2026-11-18 10:54:00'),
('ev-036-02', 'req-036', 'u-art-nadia', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 14:54:00'),
('ev-036-03', 'req-036', 'u-client-024', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-18 21:54:00'),
('ev-037-01', 'req-037', 'u-client-031', NULL, 'SENT', '2026-10-13 22:51:00'),
('ev-037-02', 'req-037', 'u-art-said', 'SENT', 'QUOTE_RECEIVED', '2026-10-14 02:51:00'),
('ev-038-01', 'req-038', 'u-client-038', NULL, 'SENT', '2026-11-15 10:00:00'),
('ev-038-02', 'req-038', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-15 14:00:00'),
('ev-038-03', 'req-038', 'u-client-038', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-15 21:00:00'),
('ev-038-04', 'req-038', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-16 07:00:00'),
('ev-038-05', 'req-038', 'u-art-018', 'SCHEDULED', 'IN_PROGRESS', '2026-11-16 20:00:00'),
('ev-039-01', 'req-039', 'u-client-045', NULL, 'SENT', '2026-10-13 16:12:00'),
('ev-039-02', 'req-039', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-10-13 20:12:00'),
('ev-039-03', 'req-039', 'u-client-045', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-14 03:12:00'),
('ev-039-04', 'req-039', 'u-art-mehdi', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-14 13:12:00'),
('ev-039-05', 'req-039', 'u-art-mehdi', 'SCHEDULED', 'IN_PROGRESS', '2026-10-15 02:12:00'),
('ev-039-06', 'req-039', 'u-art-mehdi', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-15 18:12:00'),
('ev-039-07', 'req-039', 'u-client-045', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-16 13:12:00'),
('ev-039-08', 'req-039', 'u-art-mehdi', 'VALIDATED', 'CLOSED', '2026-10-17 11:12:00'),
('ev-040-01', 'req-040', 'u-client-052', NULL, 'SENT', '2026-11-19 23:58:00'),
('ev-040-02', 'req-040', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-11-20 03:58:00'),
('ev-040-03', 'req-040', 'u-client-052', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-20 10:58:00'),
('ev-040-04', 'req-040', 'u-art-033', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-20 20:58:00'),
('ev-040-05', 'req-040', 'u-art-033', 'SCHEDULED', 'IN_PROGRESS', '2026-11-21 09:58:00'),
('ev-040-06', 'req-040', 'u-client-052', 'IN_PROGRESS', 'DISPUTED', '2026-11-22 01:58:00'),
('ev-041-01', 'req-041', 'u-client-002', NULL, 'SENT', '2026-11-05 17:30:00'),
('ev-041-02', 'req-041', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-11-05 21:30:00'),
('ev-041-03', 'req-041', 'u-client-002', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-06 04:30:00'),
('ev-042-01', 'req-042', 'u-client-009', NULL, 'SENT', '2026-10-16 03:37:00'),
('ev-042-02', 'req-042', 'u-art-029', 'SENT', 'QUOTE_RECEIVED', '2026-10-16 07:37:00'),
('ev-042-03', 'req-042', 'u-client-009', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-16 14:37:00'),
('ev-042-04', 'req-042', 'u-art-029', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-17 00:37:00'),
('ev-042-05', 'req-042', 'u-art-029', 'SCHEDULED', 'IN_PROGRESS', '2026-10-17 13:37:00'),
('ev-042-06', 'req-042', 'u-art-029', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-18 05:37:00'),
('ev-043-01', 'req-043', 'u-client-016', NULL, 'SENT', '2026-10-20 20:55:00'),
('ev-043-02', 'req-043', NULL, 'SENT', 'EXPIRED', '2026-10-21 00:55:00'),
('ev-044-01', 'req-044', 'u-client-023', NULL, 'SENT', '2026-10-18 07:19:00'),
('ev-045-01', 'req-045', 'u-client-030', NULL, 'SENT', '2026-10-20 01:07:00'),
('ev-045-02', 'req-045', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-10-20 05:07:00'),
('ev-045-03', 'req-045', 'u-client-030', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-20 12:07:00'),
('ev-045-04', 'req-045', 'u-art-amina', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-20 22:07:00'),
('ev-046-01', 'req-046', 'u-client-037', NULL, 'SENT', '2026-11-15 22:06:00'),
('ev-046-02', 'req-046', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-16 02:06:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-046-03', 'req-046', 'u-client-037', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-16 09:06:00'),
('ev-046-04', 'req-046', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-16 19:06:00'),
('ev-046-05', 'req-046', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-11-17 08:06:00'),
('ev-046-06', 'req-046', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-18 00:06:00'),
('ev-046-07', 'req-046', 'u-client-037', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-18 19:06:00'),
('ev-047-01', 'req-047', 'u-client-044', NULL, 'SENT', '2026-10-18 03:54:00'),
('ev-047-02', 'req-047', 'u-art-fatima', 'SENT', 'QUOTE_RECEIVED', '2026-10-18 07:54:00'),
('ev-047-03', 'req-047', 'u-client-044', 'QUOTE_RECEIVED', 'CANCELLED', '2026-10-18 14:54:00'),
('ev-048-01', 'req-048', 'u-client-051', NULL, 'SENT', '2026-10-16 00:03:00'),
('ev-048-02', 'req-048', 'u-art-youssef', 'SENT', 'QUOTE_RECEIVED', '2026-10-16 04:03:00'),
('ev-049-01', 'req-049', 'u-client-001', NULL, 'SENT', '2026-10-30 04:53:00'),
('ev-049-02', 'req-049', 'u-art-016', 'SENT', 'QUOTE_RECEIVED', '2026-10-30 08:53:00'),
('ev-049-03', 'req-049', 'u-client-001', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-30 15:53:00'),
('ev-049-04', 'req-049', 'u-art-016', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-31 01:53:00'),
('ev-049-05', 'req-049', 'u-art-016', 'SCHEDULED', 'IN_PROGRESS', '2026-10-31 14:53:00'),
('ev-050-01', 'req-050', 'u-client-008', NULL, 'SENT', '2026-11-28 01:38:00'),
('ev-050-02', 'req-050', 'u-art-023', 'SENT', 'QUOTE_RECEIVED', '2026-11-28 05:38:00'),
('ev-050-03', 'req-050', 'u-client-008', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-28 12:38:00'),
('ev-050-04', 'req-050', 'u-art-023', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-28 22:38:00'),
('ev-050-05', 'req-050', 'u-art-023', 'SCHEDULED', 'IN_PROGRESS', '2026-11-29 11:38:00'),
('ev-050-06', 'req-050', 'u-art-023', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-30 03:38:00'),
('ev-050-07', 'req-050', 'u-client-008', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-30 22:38:00'),
('ev-050-08', 'req-050', 'u-art-023', 'VALIDATED', 'CLOSED', '2026-12-01 20:38:00'),
('ev-051-01', 'req-051', 'u-client-015', NULL, 'SENT', '2026-10-10 00:24:00'),
('ev-051-02', 'req-051', 'u-art-026', 'SENT', 'QUOTE_RECEIVED', '2026-10-10 04:24:00'),
('ev-051-03', 'req-051', 'u-client-015', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-10 11:24:00'),
('ev-051-04', 'req-051', 'u-art-026', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-10 21:24:00'),
('ev-051-05', 'req-051', 'u-art-026', 'SCHEDULED', 'IN_PROGRESS', '2026-10-11 10:24:00'),
('ev-051-06', 'req-051', 'u-client-015', 'IN_PROGRESS', 'DISPUTED', '2026-10-12 02:24:00'),
('ev-052-01', 'req-052', 'u-client-022', NULL, 'SENT', '2026-10-16 14:08:00'),
('ev-052-02', 'req-052', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-10-16 18:08:00'),
('ev-052-03', 'req-052', 'u-client-022', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-17 01:08:00'),
('ev-053-01', 'req-053', 'u-client-029', NULL, 'SENT', '2026-11-12 16:09:00'),
('ev-053-02', 'req-053', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-12 20:09:00'),
('ev-053-03', 'req-053', 'u-client-029', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-13 03:09:00'),
('ev-053-04', 'req-053', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-13 13:09:00'),
('ev-053-05', 'req-053', 'u-art-018', 'SCHEDULED', 'IN_PROGRESS', '2026-11-14 02:09:00'),
('ev-053-06', 'req-053', 'u-art-018', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-14 18:09:00'),
('ev-054-01', 'req-054', 'u-client-036', NULL, 'SENT', '2026-10-21 15:46:00'),
('ev-054-02', 'req-054', NULL, 'SENT', 'EXPIRED', '2026-10-21 19:46:00'),
('ev-055-01', 'req-055', 'u-client-043', NULL, 'SENT', '2026-10-31 21:33:00'),
('ev-056-01', 'req-056', 'u-client-050', NULL, 'SENT', '2026-10-29 05:39:00'),
('ev-056-02', 'req-056', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-10-29 09:39:00'),
('ev-056-03', 'req-056', 'u-client-050', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-29 16:39:00'),
('ev-056-04', 'req-056', 'u-art-032', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-30 02:39:00'),
('ev-057-01', 'req-057', 'u-client-sarah', NULL, 'SENT', '2026-11-08 00:40:00'),
('ev-057-02', 'req-057', 'u-art-036', 'SENT', 'QUOTE_RECEIVED', '2026-11-08 04:40:00'),
('ev-057-03', 'req-057', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-08 11:40:00'),
('ev-057-04', 'req-057', 'u-art-036', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-08 21:40:00'),
('ev-057-05', 'req-057', 'u-art-036', 'SCHEDULED', 'IN_PROGRESS', '2026-11-09 10:40:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-057-06', 'req-057', 'u-art-036', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-10 02:40:00'),
('ev-057-07', 'req-057', 'u-client-sarah', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-10 21:40:00'),
('ev-058-01', 'req-058', 'u-client-007', NULL, 'SENT', '2026-10-23 03:12:00'),
('ev-058-02', 'req-058', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-10-23 07:12:00'),
('ev-058-03', 'req-058', 'u-client-007', 'QUOTE_RECEIVED', 'CANCELLED', '2026-10-23 14:12:00'),
('ev-059-01', 'req-059', 'u-client-014', NULL, 'SENT', '2026-11-21 05:36:00'),
('ev-059-02', 'req-059', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-21 09:36:00'),
('ev-060-01', 'req-060', 'u-client-021', NULL, 'SENT', '2026-11-28 14:38:00'),
('ev-060-02', 'req-060', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-11-28 18:38:00'),
('ev-060-03', 'req-060', 'u-client-021', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-29 01:38:00'),
('ev-060-04', 'req-060', 'u-art-amina', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-29 11:38:00'),
('ev-060-05', 'req-060', 'u-art-amina', 'SCHEDULED', 'IN_PROGRESS', '2026-11-30 00:38:00'),
('ev-061-01', 'req-061', 'u-client-028', NULL, 'SENT', '2026-10-15 02:12:00'),
('ev-061-02', 'req-061', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-10-15 06:12:00'),
('ev-061-03', 'req-061', 'u-client-028', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-15 13:12:00'),
('ev-061-04', 'req-061', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-15 23:12:00'),
('ev-061-05', 'req-061', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-10-16 12:12:00'),
('ev-061-06', 'req-061', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-17 04:12:00'),
('ev-061-07', 'req-061', 'u-client-028', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-17 23:12:00'),
('ev-061-08', 'req-061', 'u-art-ahmed', 'VALIDATED', 'CLOSED', '2026-10-18 21:12:00'),
('ev-062-01', 'req-062', 'u-client-035', NULL, 'SENT', '2026-10-13 09:43:00'),
('ev-062-02', 'req-062', 'u-art-015', 'SENT', 'QUOTE_RECEIVED', '2026-10-13 13:43:00'),
('ev-062-03', 'req-062', 'u-client-035', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-13 20:43:00'),
('ev-062-04', 'req-062', 'u-art-015', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-14 06:43:00'),
('ev-062-05', 'req-062', 'u-art-015', 'SCHEDULED', 'IN_PROGRESS', '2026-10-14 19:43:00'),
('ev-062-06', 'req-062', 'u-client-035', 'IN_PROGRESS', 'DISPUTED', '2026-10-15 11:43:00'),
('ev-063-01', 'req-063', 'u-client-042', NULL, 'SENT', '2026-11-08 13:51:00'),
('ev-063-02', 'req-063', 'u-art-031', 'SENT', 'QUOTE_RECEIVED', '2026-11-08 17:51:00'),
('ev-063-03', 'req-063', 'u-client-042', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-09 00:51:00'),
('ev-064-01', 'req-064', 'u-client-049', NULL, 'SENT', '2026-11-07 04:21:00'),
('ev-064-02', 'req-064', 'u-art-rachid', 'SENT', 'QUOTE_RECEIVED', '2026-11-07 08:21:00'),
('ev-064-03', 'req-064', 'u-client-049', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-07 15:21:00'),
('ev-064-04', 'req-064', 'u-art-rachid', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-08 01:21:00'),
('ev-064-05', 'req-064', 'u-art-rachid', 'SCHEDULED', 'IN_PROGRESS', '2026-11-08 14:21:00'),
('ev-064-06', 'req-064', 'u-art-rachid', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-09 06:21:00'),
('ev-065-01', 'req-065', 'u-client-058', NULL, 'SENT', '2026-11-30 08:47:00'),
('ev-065-02', 'req-065', NULL, 'SENT', 'EXPIRED', '2026-11-30 12:47:00'),
('ev-066-01', 'req-066', 'u-client-006', NULL, 'SENT', '2026-11-15 15:58:00'),
('ev-067-01', 'req-067', 'u-client-013', NULL, 'SENT', '2026-10-18 11:51:00'),
('ev-067-02', 'req-067', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-10-18 15:51:00'),
('ev-067-03', 'req-067', 'u-client-013', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-18 22:51:00'),
('ev-067-04', 'req-067', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-19 08:51:00'),
('ev-068-01', 'req-068', 'u-client-020', NULL, 'SENT', '2026-10-18 10:27:00'),
('ev-068-02', 'req-068', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-10-18 14:27:00'),
('ev-068-03', 'req-068', 'u-client-020', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-18 21:27:00'),
('ev-068-04', 'req-068', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-19 07:27:00'),
('ev-068-05', 'req-068', 'u-art-018', 'SCHEDULED', 'IN_PROGRESS', '2026-10-19 20:27:00'),
('ev-068-06', 'req-068', 'u-art-018', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-20 12:27:00'),
('ev-068-07', 'req-068', 'u-client-020', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-21 07:27:00'),
('ev-069-01', 'req-069', 'u-client-027', NULL, 'SENT', '2026-10-10 05:53:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-069-02', 'req-069', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-10-10 09:53:00'),
('ev-069-03', 'req-069', 'u-client-027', 'QUOTE_RECEIVED', 'CANCELLED', '2026-10-10 16:53:00'),
('ev-070-01', 'req-070', 'u-client-034', NULL, 'SENT', '2026-11-29 06:51:00'),
('ev-070-02', 'req-070', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-11-29 10:51:00'),
('ev-071-01', 'req-071', 'u-client-041', NULL, 'SENT', '2026-11-12 10:30:00'),
('ev-071-02', 'req-071', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-11-12 14:30:00'),
('ev-071-03', 'req-071', 'u-client-041', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-12 21:30:00'),
('ev-071-04', 'req-071', 'u-art-032', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-13 07:30:00'),
('ev-071-05', 'req-071', 'u-art-032', 'SCHEDULED', 'IN_PROGRESS', '2026-11-13 20:30:00'),
('ev-072-01', 'req-072', 'u-client-048', NULL, 'SENT', '2026-11-16 00:31:00'),
('ev-072-02', 'req-072', 'u-art-029', 'SENT', 'QUOTE_RECEIVED', '2026-11-16 04:31:00'),
('ev-072-03', 'req-072', 'u-client-048', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-16 11:31:00'),
('ev-072-04', 'req-072', 'u-art-029', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-16 21:31:00'),
('ev-072-05', 'req-072', 'u-art-029', 'SCHEDULED', 'IN_PROGRESS', '2026-11-17 10:31:00'),
('ev-072-06', 'req-072', 'u-art-029', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-18 02:31:00'),
('ev-072-07', 'req-072', 'u-client-048', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-18 21:31:00'),
('ev-072-08', 'req-072', 'u-art-029', 'VALIDATED', 'CLOSED', '2026-11-19 19:31:00'),
('ev-073-01', 'req-073', 'u-client-057', NULL, 'SENT', '2026-11-30 15:10:00'),
('ev-073-02', 'req-073', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-11-30 19:10:00'),
('ev-073-03', 'req-073', 'u-client-057', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-01 02:10:00'),
('ev-073-04', 'req-073', 'u-art-034', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-01 12:10:00'),
('ev-073-05', 'req-073', 'u-art-034', 'SCHEDULED', 'IN_PROGRESS', '2026-12-02 01:10:00'),
('ev-073-06', 'req-073', 'u-client-057', 'IN_PROGRESS', 'DISPUTED', '2026-12-02 17:10:00'),
('ev-074-01', 'req-074', 'u-client-005', NULL, 'SENT', '2026-10-31 22:50:00'),
('ev-074-02', 'req-074', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-01 02:50:00'),
('ev-074-03', 'req-074', 'u-client-005', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-01 09:50:00'),
('ev-075-01', 'req-075', 'u-client-012', NULL, 'SENT', '2026-10-13 22:55:00'),
('ev-075-02', 'req-075', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-10-14 02:55:00'),
('ev-075-03', 'req-075', 'u-client-012', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-14 09:55:00'),
('ev-075-04', 'req-075', 'u-art-amina', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-14 19:55:00'),
('ev-075-05', 'req-075', 'u-art-amina', 'SCHEDULED', 'IN_PROGRESS', '2026-10-15 08:55:00'),
('ev-075-06', 'req-075', 'u-art-amina', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-16 00:55:00'),
('ev-076-01', 'req-076', 'u-client-019', NULL, 'SENT', '2026-11-25 02:18:00'),
('ev-076-02', 'req-076', NULL, 'SENT', 'EXPIRED', '2026-11-25 06:18:00'),
('ev-077-01', 'req-077', 'u-client-026', NULL, 'SENT', '2026-11-28 13:32:00'),
('ev-078-01', 'req-078', 'u-client-033', NULL, 'SENT', '2026-11-16 11:50:00'),
('ev-078-02', 'req-078', 'u-art-019', 'SENT', 'QUOTE_RECEIVED', '2026-11-16 15:50:00'),
('ev-078-03', 'req-078', 'u-client-033', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-16 22:50:00'),
('ev-078-04', 'req-078', 'u-art-019', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-17 08:50:00'),
('ev-079-01', 'req-079', 'u-client-040', NULL, 'SENT', '2026-11-16 06:20:00'),
('ev-079-02', 'req-079', 'u-art-016', 'SENT', 'QUOTE_RECEIVED', '2026-11-16 10:20:00'),
('ev-079-03', 'req-079', 'u-client-040', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-16 17:20:00'),
('ev-079-04', 'req-079', 'u-art-016', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-17 03:20:00'),
('ev-079-05', 'req-079', 'u-art-016', 'SCHEDULED', 'IN_PROGRESS', '2026-11-17 16:20:00'),
('ev-079-06', 'req-079', 'u-art-016', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-18 08:20:00'),
('ev-079-07', 'req-079', 'u-client-040', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-19 03:20:00'),
('ev-080-01', 'req-080', 'u-client-047', NULL, 'SENT', '2026-11-23 11:33:00'),
('ev-080-02', 'req-080', 'u-art-omar', 'SENT', 'QUOTE_RECEIVED', '2026-11-23 15:33:00'),
('ev-080-03', 'req-080', 'u-client-047', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-23 22:33:00'),
('ev-081-01', 'req-081', 'u-client-054', NULL, 'SENT', '2026-10-12 06:21:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-081-02', 'req-081', 'u-art-nadia', 'SENT', 'QUOTE_RECEIVED', '2026-10-12 10:21:00'),
('ev-082-01', 'req-082', 'u-client-004', NULL, 'SENT', '2026-12-04 10:50:00'),
('ev-082-02', 'req-082', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-12-04 14:50:00'),
('ev-082-03', 'req-082', 'u-client-004', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-04 21:50:00'),
('ev-082-04', 'req-082', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-05 07:50:00'),
('ev-082-05', 'req-082', 'u-art-017', 'SCHEDULED', 'IN_PROGRESS', '2026-12-05 20:50:00'),
('ev-083-01', 'req-083', 'u-client-011', NULL, 'SENT', '2026-11-18 17:16:00'),
('ev-083-02', 'req-083', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 21:16:00'),
('ev-083-03', 'req-083', 'u-client-011', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-19 04:16:00'),
('ev-083-04', 'req-083', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-19 14:16:00'),
('ev-083-05', 'req-083', 'u-art-018', 'SCHEDULED', 'IN_PROGRESS', '2026-11-20 03:16:00'),
('ev-083-06', 'req-083', 'u-art-018', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-20 19:16:00'),
('ev-083-07', 'req-083', 'u-client-011', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-21 14:16:00'),
('ev-083-08', 'req-083', 'u-art-018', 'VALIDATED', 'CLOSED', '2026-11-22 12:16:00'),
('ev-084-01', 'req-084', 'u-client-018', NULL, 'SENT', '2026-10-16 23:48:00'),
('ev-084-02', 'req-084', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-10-17 03:48:00'),
('ev-084-03', 'req-084', 'u-client-018', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-17 10:48:00'),
('ev-084-04', 'req-084', 'u-art-mehdi', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-17 20:48:00'),
('ev-084-05', 'req-084', 'u-art-mehdi', 'SCHEDULED', 'IN_PROGRESS', '2026-10-18 09:48:00'),
('ev-084-06', 'req-084', 'u-client-018', 'IN_PROGRESS', 'DISPUTED', '2026-10-19 01:48:00'),
('ev-085-01', 'req-085', 'u-client-025', NULL, 'SENT', '2026-11-25 18:04:00'),
('ev-085-02', 'req-085', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-11-25 22:04:00'),
('ev-085-03', 'req-085', 'u-client-025', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-26 05:04:00'),
('ev-086-01', 'req-086', 'u-client-032', NULL, 'SENT', '2026-11-09 19:22:00'),
('ev-086-02', 'req-086', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-11-09 23:22:00'),
('ev-086-03', 'req-086', 'u-client-032', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-10 06:22:00'),
('ev-086-04', 'req-086', 'u-art-032', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-10 16:22:00'),
('ev-086-05', 'req-086', 'u-art-032', 'SCHEDULED', 'IN_PROGRESS', '2026-11-11 05:22:00'),
('ev-086-06', 'req-086', 'u-art-032', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-11 21:22:00'),
('ev-087-01', 'req-087', 'u-client-039', NULL, 'SENT', '2026-10-25 07:54:00'),
('ev-087-02', 'req-087', NULL, 'SENT', 'EXPIRED', '2026-10-25 11:54:00'),
('ev-088-01', 'req-088', 'u-client-046', NULL, 'SENT', '2026-10-30 14:29:00'),
('ev-089-01', 'req-089', 'u-client-053', NULL, 'SENT', '2026-11-27 21:09:00'),
('ev-089-02', 'req-089', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-28 01:09:00'),
('ev-089-03', 'req-089', 'u-client-053', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-28 08:09:00'),
('ev-089-04', 'req-089', 'u-art-imane', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-28 18:09:00'),
('ev-090-01', 'req-090', 'u-client-003', NULL, 'SENT', '2026-10-11 18:38:00'),
('ev-090-02', 'req-090', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-10-11 22:38:00'),
('ev-090-03', 'req-090', 'u-client-003', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-12 05:38:00'),
('ev-090-04', 'req-090', 'u-art-amina', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-12 15:38:00'),
('ev-090-05', 'req-090', 'u-art-amina', 'SCHEDULED', 'IN_PROGRESS', '2026-10-13 04:38:00'),
('ev-090-06', 'req-090', 'u-art-amina', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-13 20:38:00'),
('ev-090-07', 'req-090', 'u-client-003', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-14 15:38:00'),
('ev-091-01', 'req-091', 'u-client-010', NULL, 'SENT', '2026-11-30 15:13:00'),
('ev-091-02', 'req-091', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-30 19:13:00'),
('ev-091-03', 'req-091', 'u-client-010', 'QUOTE_RECEIVED', 'CANCELLED', '2026-12-01 02:13:00'),
('ev-092-01', 'req-092', 'u-client-017', NULL, 'SENT', '2026-10-09 20:12:00'),
('ev-092-02', 'req-092', 'u-art-fatima', 'SENT', 'QUOTE_RECEIVED', '2026-10-10 00:12:00'),
('ev-093-01', 'req-093', 'u-client-024', NULL, 'SENT', '2026-11-12 10:13:00'),
('ev-093-02', 'req-093', 'u-art-013', 'SENT', 'QUOTE_RECEIVED', '2026-11-12 14:13:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-093-03', 'req-093', 'u-client-024', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-12 21:13:00'),
('ev-093-04', 'req-093', 'u-art-013', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-13 07:13:00'),
('ev-093-05', 'req-093', 'u-art-013', 'SCHEDULED', 'IN_PROGRESS', '2026-11-13 20:13:00'),
('ev-094-01', 'req-094', 'u-client-031', NULL, 'SENT', '2026-10-11 18:57:00'),
('ev-094-02', 'req-094', 'u-art-rachid', 'SENT', 'QUOTE_RECEIVED', '2026-10-11 22:57:00'),
('ev-094-03', 'req-094', 'u-client-031', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-12 05:57:00'),
('ev-094-04', 'req-094', 'u-art-rachid', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-12 15:57:00'),
('ev-094-05', 'req-094', 'u-art-rachid', 'SCHEDULED', 'IN_PROGRESS', '2026-10-13 04:57:00'),
('ev-094-06', 'req-094', 'u-art-rachid', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-13 20:57:00'),
('ev-094-07', 'req-094', 'u-client-031', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-14 15:57:00'),
('ev-094-08', 'req-094', 'u-art-rachid', 'VALIDATED', 'CLOSED', '2026-10-15 13:57:00'),
('ev-095-01', 'req-095', 'u-client-038', NULL, 'SENT', '2026-11-09 11:35:00'),
('ev-095-02', 'req-095', 'u-art-038', 'SENT', 'QUOTE_RECEIVED', '2026-11-09 15:35:00'),
('ev-095-03', 'req-095', 'u-client-038', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-09 22:35:00'),
('ev-095-04', 'req-095', 'u-art-038', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-10 08:35:00'),
('ev-095-05', 'req-095', 'u-art-038', 'SCHEDULED', 'IN_PROGRESS', '2026-11-10 21:35:00'),
('ev-095-06', 'req-095', 'u-client-038', 'IN_PROGRESS', 'DISPUTED', '2026-11-11 13:35:00'),
('ev-096-01', 'req-096', 'u-client-045', NULL, 'SENT', '2026-11-29 02:22:00'),
('ev-096-02', 'req-096', 'u-art-nadia', 'SENT', 'QUOTE_RECEIVED', '2026-11-29 06:22:00'),
('ev-096-03', 'req-096', 'u-client-045', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-29 13:22:00'),
('ev-097-01', 'req-097', 'u-client-052', NULL, 'SENT', '2026-10-25 19:18:00'),
('ev-097-02', 'req-097', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-10-25 23:18:00'),
('ev-097-03', 'req-097', 'u-client-052', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-26 06:18:00'),
('ev-097-04', 'req-097', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-26 16:18:00'),
('ev-097-05', 'req-097', 'u-art-017', 'SCHEDULED', 'IN_PROGRESS', '2026-10-27 05:18:00'),
('ev-097-06', 'req-097', 'u-art-017', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-27 21:18:00'),
('ev-098-01', 'req-098', 'u-client-002', NULL, 'SENT', '2026-10-14 07:34:00'),
('ev-098-02', 'req-098', NULL, 'SENT', 'EXPIRED', '2026-10-14 11:34:00'),
('ev-099-01', 'req-099', 'u-client-009', NULL, 'SENT', '2026-10-19 11:55:00'),
('ev-100-01', 'req-100', 'u-client-016', NULL, 'SENT', '2026-12-04 22:03:00'),
('ev-100-02', 'req-100', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-12-05 02:03:00'),
('ev-100-03', 'req-100', 'u-client-016', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-05 09:03:00'),
('ev-100-04', 'req-100', 'u-art-033', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-05 19:03:00'),
('ev-101-01', 'req-101', 'u-client-023', NULL, 'SENT', '2026-10-16 23:09:00'),
('ev-101-02', 'req-101', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-10-17 03:09:00'),
('ev-101-03', 'req-101', 'u-client-023', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-17 10:09:00'),
('ev-101-04', 'req-101', 'u-art-032', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-17 20:09:00'),
('ev-101-05', 'req-101', 'u-art-032', 'SCHEDULED', 'IN_PROGRESS', '2026-10-18 09:09:00'),
('ev-101-06', 'req-101', 'u-art-032', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-19 01:09:00'),
('ev-101-07', 'req-101', 'u-client-023', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-19 20:09:00'),
('ev-102-01', 'req-102', 'u-client-030', NULL, 'SENT', '2026-10-22 18:19:00'),
('ev-102-02', 'req-102', 'u-art-029', 'SENT', 'QUOTE_RECEIVED', '2026-10-22 22:19:00'),
('ev-102-03', 'req-102', 'u-client-030', 'QUOTE_RECEIVED', 'CANCELLED', '2026-10-23 05:19:00'),
('ev-103-01', 'req-103', 'u-client-037', NULL, 'SENT', '2026-10-13 06:14:00'),
('ev-103-02', 'req-103', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-10-13 10:14:00'),
('ev-104-01', 'req-104', 'u-client-044', NULL, 'SENT', '2026-11-18 16:39:00'),
('ev-104-02', 'req-104', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 20:39:00'),
('ev-104-03', 'req-104', 'u-client-044', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-19 03:39:00'),
('ev-104-04', 'req-104', 'u-art-imane', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-19 13:39:00'),
('ev-104-05', 'req-104', 'u-art-imane', 'SCHEDULED', 'IN_PROGRESS', '2026-11-20 02:39:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-105-01', 'req-105', 'u-client-051', NULL, 'SENT', '2026-11-20 20:51:00'),
('ev-105-02', 'req-105', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-11-21 00:51:00'),
('ev-105-03', 'req-105', 'u-client-051', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-21 07:51:00'),
('ev-105-04', 'req-105', 'u-art-amina', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-21 17:51:00'),
('ev-105-05', 'req-105', 'u-art-amina', 'SCHEDULED', 'IN_PROGRESS', '2026-11-22 06:51:00'),
('ev-105-06', 'req-105', 'u-art-amina', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-22 22:51:00'),
('ev-105-07', 'req-105', 'u-client-051', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-23 17:51:00'),
('ev-105-08', 'req-105', 'u-art-amina', 'VALIDATED', 'CLOSED', '2026-11-24 15:51:00'),
('ev-106-01', 'req-106', 'u-client-001', NULL, 'SENT', '2026-11-30 19:40:00'),
('ev-106-02', 'req-106', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-30 23:40:00'),
('ev-106-03', 'req-106', 'u-client-001', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-01 06:40:00'),
('ev-106-04', 'req-106', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-01 16:40:00'),
('ev-106-05', 'req-106', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-12-02 05:40:00'),
('ev-106-06', 'req-106', 'u-client-001', 'IN_PROGRESS', 'DISPUTED', '2026-12-02 21:40:00'),
('ev-107-01', 'req-107', 'u-client-008', NULL, 'SENT', '2026-10-28 18:46:00'),
('ev-107-02', 'req-107', 'u-art-028', 'SENT', 'QUOTE_RECEIVED', '2026-10-28 22:46:00'),
('ev-107-03', 'req-107', 'u-client-008', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-29 05:46:00'),
('ev-108-01', 'req-108', 'u-client-015', NULL, 'SENT', '2026-11-03 00:55:00'),
('ev-108-02', 'req-108', 'u-art-youssef', 'SENT', 'QUOTE_RECEIVED', '2026-11-03 04:55:00'),
('ev-108-03', 'req-108', 'u-client-015', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-03 11:55:00'),
('ev-108-04', 'req-108', 'u-art-youssef', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-03 21:55:00'),
('ev-108-05', 'req-108', 'u-art-youssef', 'SCHEDULED', 'IN_PROGRESS', '2026-11-04 10:55:00'),
('ev-108-06', 'req-108', 'u-art-youssef', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-05 02:55:00'),
('ev-109-01', 'req-109', 'u-client-022', NULL, 'SENT', '2026-11-06 00:21:00'),
('ev-109-02', 'req-109', NULL, 'SENT', 'EXPIRED', '2026-11-06 04:21:00'),
('ev-110-01', 'req-110', 'u-client-029', NULL, 'SENT', '2026-11-21 07:42:00'),
('ev-111-01', 'req-111', 'u-client-036', NULL, 'SENT', '2026-11-13 03:38:00'),
('ev-111-02', 'req-111', 'u-art-026', 'SENT', 'QUOTE_RECEIVED', '2026-11-13 07:38:00'),
('ev-111-03', 'req-111', 'u-client-036', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-13 14:38:00'),
('ev-111-04', 'req-111', 'u-art-026', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-14 00:38:00'),
('ev-112-01', 'req-112', 'u-client-043', NULL, 'SENT', '2026-12-04 16:31:00'),
('ev-112-02', 'req-112', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-12-04 20:31:00'),
('ev-112-03', 'req-112', 'u-client-043', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-05 03:31:00'),
('ev-112-04', 'req-112', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-05 13:31:00'),
('ev-112-05', 'req-112', 'u-art-017', 'SCHEDULED', 'IN_PROGRESS', '2026-12-06 02:31:00'),
('ev-112-06', 'req-112', 'u-art-017', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-12-06 18:31:00'),
('ev-112-07', 'req-112', 'u-client-043', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-12-07 13:31:00'),
('ev-113-01', 'req-113', 'u-client-050', NULL, 'SENT', '2026-12-03 10:47:00'),
('ev-113-02', 'req-113', 'u-art-khalid', 'SENT', 'QUOTE_RECEIVED', '2026-12-03 14:47:00'),
('ev-113-03', 'req-113', 'u-client-050', 'QUOTE_RECEIVED', 'CANCELLED', '2026-12-03 21:47:00'),
('ev-114-01', 'req-114', 'u-client-sarah', NULL, 'SENT', '2026-10-27 07:11:00'),
('ev-114-02', 'req-114', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-10-27 11:11:00'),
('ev-115-01', 'req-115', 'u-client-007', NULL, 'SENT', '2026-10-27 09:48:00'),
('ev-115-02', 'req-115', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-10-27 13:48:00'),
('ev-115-03', 'req-115', 'u-client-007', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-27 20:48:00'),
('ev-115-04', 'req-115', 'u-art-033', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-28 06:48:00'),
('ev-115-05', 'req-115', 'u-art-033', 'SCHEDULED', 'IN_PROGRESS', '2026-10-28 19:48:00'),
('ev-116-01', 'req-116', 'u-client-014', NULL, 'SENT', '2026-11-28 20:51:00'),
('ev-116-02', 'req-116', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-11-29 00:51:00'),
('ev-116-03', 'req-116', 'u-client-014', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-29 07:51:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-116-04', 'req-116', 'u-art-032', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-29 17:51:00'),
('ev-116-05', 'req-116', 'u-art-032', 'SCHEDULED', 'IN_PROGRESS', '2026-11-30 06:51:00'),
('ev-116-06', 'req-116', 'u-art-032', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-30 22:51:00'),
('ev-116-07', 'req-116', 'u-client-014', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-12-01 17:51:00'),
('ev-116-08', 'req-116', 'u-art-032', 'VALIDATED', 'CLOSED', '2026-12-02 15:51:00'),
('ev-117-01', 'req-117', 'u-client-021', NULL, 'SENT', '2026-10-23 23:29:00'),
('ev-117-02', 'req-117', 'u-art-036', 'SENT', 'QUOTE_RECEIVED', '2026-10-24 03:29:00'),
('ev-117-03', 'req-117', 'u-client-021', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-24 10:29:00'),
('ev-117-04', 'req-117', 'u-art-036', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-24 20:29:00'),
('ev-117-05', 'req-117', 'u-art-036', 'SCHEDULED', 'IN_PROGRESS', '2026-10-25 09:29:00'),
('ev-117-06', 'req-117', 'u-client-021', 'IN_PROGRESS', 'DISPUTED', '2026-10-26 01:29:00'),
('ev-118-01', 'req-118', 'u-client-028', NULL, 'SENT', '2026-10-29 17:22:00'),
('ev-118-02', 'req-118', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-10-29 21:22:00'),
('ev-118-03', 'req-118', 'u-client-028', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-30 04:22:00'),
('ev-119-01', 'req-119', 'u-client-035', NULL, 'SENT', '2026-11-13 18:06:00'),
('ev-119-02', 'req-119', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-13 22:06:00'),
('ev-119-03', 'req-119', 'u-client-035', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-14 05:06:00'),
('ev-119-04', 'req-119', 'u-art-imane', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-14 15:06:00'),
('ev-119-05', 'req-119', 'u-art-imane', 'SCHEDULED', 'IN_PROGRESS', '2026-11-15 04:06:00'),
('ev-119-06', 'req-119', 'u-art-imane', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-15 20:06:00'),
('ev-120-01', 'req-120', 'u-client-042', NULL, 'SENT', '2026-11-12 16:20:00'),
('ev-120-02', 'req-120', NULL, 'SENT', 'EXPIRED', '2026-11-12 20:20:00'),
('ev-121-01', 'req-121', 'u-client-049', NULL, 'SENT', '2026-11-28 17:31:00'),
('ev-122-01', 'req-122', 'u-client-058', NULL, 'SENT', '2026-11-28 18:07:00'),
('ev-122-02', 'req-122', 'u-art-015', 'SENT', 'QUOTE_RECEIVED', '2026-11-28 22:07:00'),
('ev-122-03', 'req-122', 'u-client-058', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-29 05:07:00'),
('ev-122-04', 'req-122', 'u-art-015', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-29 15:07:00'),
('ev-123-01', 'req-123', 'u-client-006', NULL, 'SENT', '2026-10-19 23:14:00'),
('ev-123-02', 'req-123', 'u-art-031', 'SENT', 'QUOTE_RECEIVED', '2026-10-20 03:14:00'),
('ev-123-03', 'req-123', 'u-client-006', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-20 10:14:00'),
('ev-123-04', 'req-123', 'u-art-031', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-20 20:14:00'),
('ev-123-05', 'req-123', 'u-art-031', 'SCHEDULED', 'IN_PROGRESS', '2026-10-21 09:14:00'),
('ev-123-06', 'req-123', 'u-art-031', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-22 01:14:00'),
('ev-123-07', 'req-123', 'u-client-006', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-22 20:14:00'),
('ev-124-01', 'req-124', 'u-client-013', NULL, 'SENT', '2026-12-05 02:56:00'),
('ev-124-02', 'req-124', 'u-art-rachid', 'SENT', 'QUOTE_RECEIVED', '2026-12-05 06:56:00'),
('ev-124-03', 'req-124', 'u-client-013', 'QUOTE_RECEIVED', 'CANCELLED', '2026-12-05 13:56:00'),
('ev-125-01', 'req-125', 'u-client-020', NULL, 'SENT', '2026-11-03 06:28:00'),
('ev-125-02', 'req-125', 'u-art-omar', 'SENT', 'QUOTE_RECEIVED', '2026-11-03 10:28:00'),
('ev-126-01', 'req-126', 'u-client-027', NULL, 'SENT', '2026-12-07 02:26:00'),
('ev-126-02', 'req-126', 'u-art-022', 'SENT', 'QUOTE_RECEIVED', '2026-12-07 06:26:00'),
('ev-126-03', 'req-126', 'u-client-027', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-07 13:26:00'),
('ev-126-04', 'req-126', 'u-art-022', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-07 23:26:00'),
('ev-126-05', 'req-126', 'u-art-022', 'SCHEDULED', 'IN_PROGRESS', '2026-12-08 12:26:00'),
('ev-127-01', 'req-127', 'u-client-034', NULL, 'SENT', '2026-10-23 06:32:00'),
('ev-127-02', 'req-127', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-10-23 10:32:00'),
('ev-127-03', 'req-127', 'u-client-034', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-23 17:32:00'),
('ev-127-04', 'req-127', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-24 03:32:00'),
('ev-127-05', 'req-127', 'u-art-017', 'SCHEDULED', 'IN_PROGRESS', '2026-10-24 16:32:00'),
('ev-127-06', 'req-127', 'u-art-017', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-25 08:32:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-127-07', 'req-127', 'u-client-034', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-26 03:32:00'),
('ev-127-08', 'req-127', 'u-art-017', 'VALIDATED', 'CLOSED', '2026-10-27 01:32:00'),
('ev-128-01', 'req-128', 'u-client-041', NULL, 'SENT', '2026-11-24 03:14:00'),
('ev-128-02', 'req-128', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-24 07:14:00'),
('ev-128-03', 'req-128', 'u-client-041', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-24 14:14:00'),
('ev-128-04', 'req-128', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-25 00:14:00'),
('ev-128-05', 'req-128', 'u-art-018', 'SCHEDULED', 'IN_PROGRESS', '2026-11-25 13:14:00'),
('ev-128-06', 'req-128', 'u-client-041', 'IN_PROGRESS', 'DISPUTED', '2026-11-26 05:14:00'),
('ev-129-01', 'req-129', 'u-client-048', NULL, 'SENT', '2026-10-21 05:26:00'),
('ev-129-02', 'req-129', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-10-21 09:26:00'),
('ev-129-03', 'req-129', 'u-client-048', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-21 16:26:00'),
('ev-130-01', 'req-130', 'u-client-057', NULL, 'SENT', '2026-10-29 17:43:00'),
('ev-130-02', 'req-130', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-10-29 21:43:00'),
('ev-130-03', 'req-130', 'u-client-057', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-30 04:43:00'),
('ev-130-04', 'req-130', 'u-art-033', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-30 14:43:00'),
('ev-130-05', 'req-130', 'u-art-033', 'SCHEDULED', 'IN_PROGRESS', '2026-10-31 03:43:00'),
('ev-130-06', 'req-130', 'u-art-033', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-31 19:43:00'),
('ev-131-01', 'req-131', 'u-client-005', NULL, 'SENT', '2026-11-03 08:08:00'),
('ev-131-02', 'req-131', NULL, 'SENT', 'EXPIRED', '2026-11-03 12:08:00'),
('ev-132-01', 'req-132', 'u-client-012', NULL, 'SENT', '2026-11-14 03:08:00'),
('ev-133-01', 'req-133', 'u-client-019', NULL, 'SENT', '2026-11-15 10:21:00'),
('ev-133-02', 'req-133', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-11-15 14:21:00'),
('ev-133-03', 'req-133', 'u-client-019', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-15 21:21:00'),
('ev-133-04', 'req-133', 'u-art-034', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-16 07:21:00'),
('ev-134-01', 'req-134', 'u-client-026', NULL, 'SENT', '2026-11-09 10:43:00'),
('ev-134-02', 'req-134', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-09 14:43:00'),
('ev-134-03', 'req-134', 'u-client-026', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-09 21:43:00'),
('ev-134-04', 'req-134', 'u-art-imane', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-10 07:43:00'),
('ev-134-05', 'req-134', 'u-art-imane', 'SCHEDULED', 'IN_PROGRESS', '2026-11-10 20:43:00'),
('ev-134-06', 'req-134', 'u-art-imane', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-11 12:43:00'),
('ev-134-07', 'req-134', 'u-client-026', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-12 07:43:00'),
('ev-135-01', 'req-135', 'u-client-033', NULL, 'SENT', '2026-11-13 04:33:00'),
('ev-135-02', 'req-135', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-11-13 08:33:00'),
('ev-135-03', 'req-135', 'u-client-033', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-13 15:33:00'),
('ev-136-01', 'req-136', 'u-client-040', NULL, 'SENT', '2026-10-16 01:42:00'),
('ev-136-02', 'req-136', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-10-16 05:42:00'),
('ev-137-01', 'req-137', 'u-client-047', NULL, 'SENT', '2026-10-15 14:15:00'),
('ev-137-02', 'req-137', 'u-art-028', 'SENT', 'QUOTE_RECEIVED', '2026-10-15 18:15:00'),
('ev-137-03', 'req-137', 'u-client-047', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-16 01:15:00'),
('ev-137-04', 'req-137', 'u-art-028', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-16 11:15:00'),
('ev-137-05', 'req-137', 'u-art-028', 'SCHEDULED', 'IN_PROGRESS', '2026-10-17 00:15:00'),
('ev-138-01', 'req-138', 'u-client-054', NULL, 'SENT', '2026-10-15 19:21:00'),
('ev-138-02', 'req-138', 'u-art-019', 'SENT', 'QUOTE_RECEIVED', '2026-10-15 23:21:00'),
('ev-138-03', 'req-138', 'u-client-054', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-16 06:21:00'),
('ev-138-04', 'req-138', 'u-art-019', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-16 16:21:00'),
('ev-138-05', 'req-138', 'u-art-019', 'SCHEDULED', 'IN_PROGRESS', '2026-10-17 05:21:00'),
('ev-138-06', 'req-138', 'u-art-019', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-17 21:21:00'),
('ev-138-07', 'req-138', 'u-client-054', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-18 16:21:00'),
('ev-138-08', 'req-138', 'u-art-019', 'VALIDATED', 'CLOSED', '2026-10-19 14:21:00'),
('ev-139-01', 'req-139', 'u-client-004', NULL, 'SENT', '2026-11-11 09:51:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-139-02', 'req-139', 'u-art-016', 'SENT', 'QUOTE_RECEIVED', '2026-11-11 13:51:00'),
('ev-139-03', 'req-139', 'u-client-004', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-11 20:51:00'),
('ev-139-04', 'req-139', 'u-art-016', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-12 06:51:00'),
('ev-139-05', 'req-139', 'u-art-016', 'SCHEDULED', 'IN_PROGRESS', '2026-11-12 19:51:00'),
('ev-139-06', 'req-139', 'u-client-004', 'IN_PROGRESS', 'DISPUTED', '2026-11-13 11:51:00'),
('ev-140-01', 'req-140', 'u-client-011', NULL, 'SENT', '2026-11-01 11:49:00'),
('ev-140-02', 'req-140', 'u-art-omar', 'SENT', 'QUOTE_RECEIVED', '2026-11-01 15:49:00'),
('ev-140-03', 'req-140', 'u-client-011', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-01 22:49:00'),
('ev-141-01', 'req-141', 'u-client-018', NULL, 'SENT', '2026-11-07 23:04:00'),
('ev-141-02', 'req-141', 'u-art-014', 'SENT', 'QUOTE_RECEIVED', '2026-11-08 03:04:00'),
('ev-141-03', 'req-141', 'u-client-018', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-08 10:04:00'),
('ev-141-04', 'req-141', 'u-art-014', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-08 20:04:00'),
('ev-141-05', 'req-141', 'u-art-014', 'SCHEDULED', 'IN_PROGRESS', '2026-11-09 09:04:00'),
('ev-141-06', 'req-141', 'u-art-014', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-10 01:04:00'),
('ev-142-01', 'req-142', 'u-client-025', NULL, 'SENT', '2026-10-19 15:14:00'),
('ev-142-02', 'req-142', NULL, 'SENT', 'EXPIRED', '2026-10-19 19:14:00'),
('ev-143-01', 'req-143', 'u-client-032', NULL, 'SENT', '2026-11-07 13:43:00'),
('ev-144-01', 'req-144', 'u-client-039', NULL, 'SENT', '2026-11-18 13:02:00'),
('ev-144-02', 'req-144', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 17:02:00'),
('ev-144-03', 'req-144', 'u-client-039', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-19 00:02:00'),
('ev-144-04', 'req-144', 'u-art-mehdi', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-19 10:02:00'),
('ev-145-01', 'req-145', 'u-client-046', NULL, 'SENT', '2026-11-18 21:06:00'),
('ev-145-02', 'req-145', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-11-19 01:06:00'),
('ev-145-03', 'req-145', 'u-client-046', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-19 08:06:00'),
('ev-145-04', 'req-145', 'u-art-033', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-19 18:06:00'),
('ev-145-05', 'req-145', 'u-art-033', 'SCHEDULED', 'IN_PROGRESS', '2026-11-20 07:06:00'),
('ev-145-06', 'req-145', 'u-art-033', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-20 23:06:00'),
('ev-145-07', 'req-145', 'u-client-046', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-21 18:06:00'),
('ev-146-01', 'req-146', 'u-client-053', NULL, 'SENT', '2026-10-28 11:00:00'),
('ev-146-02', 'req-146', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-10-28 15:00:00'),
('ev-146-03', 'req-146', 'u-client-053', 'QUOTE_RECEIVED', 'CANCELLED', '2026-10-28 22:00:00'),
('ev-147-01', 'req-147', 'u-client-003', NULL, 'SENT', '2026-11-24 14:50:00'),
('ev-147-02', 'req-147', 'u-art-029', 'SENT', 'QUOTE_RECEIVED', '2026-11-24 18:50:00'),
('ev-148-01', 'req-148', 'u-client-010', NULL, 'SENT', '2026-10-21 03:53:00'),
('ev-148-02', 'req-148', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-10-21 07:53:00'),
('ev-148-03', 'req-148', 'u-client-010', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-21 14:53:00'),
('ev-148-04', 'req-148', 'u-art-034', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-22 00:53:00'),
('ev-148-05', 'req-148', 'u-art-034', 'SCHEDULED', 'IN_PROGRESS', '2026-10-22 13:53:00'),
('ev-149-01', 'req-149', 'u-client-017', NULL, 'SENT', '2026-11-09 16:26:00'),
('ev-149-02', 'req-149', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-09 20:26:00'),
('ev-149-03', 'req-149', 'u-client-017', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-10 03:26:00'),
('ev-149-04', 'req-149', 'u-art-imane', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-10 13:26:00'),
('ev-149-05', 'req-149', 'u-art-imane', 'SCHEDULED', 'IN_PROGRESS', '2026-11-11 02:26:00'),
('ev-149-06', 'req-149', 'u-art-imane', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-11 18:26:00'),
('ev-149-07', 'req-149', 'u-client-017', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-12 13:26:00'),
('ev-149-08', 'req-149', 'u-art-imane', 'VALIDATED', 'CLOSED', '2026-11-13 11:26:00'),
('ev-150-01', 'req-150', 'u-client-024', NULL, 'SENT', '2026-10-23 06:50:00'),
('ev-150-02', 'req-150', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-10-23 10:50:00'),
('ev-150-03', 'req-150', 'u-client-024', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-23 17:50:00'),
('ev-150-04', 'req-150', 'u-art-amina', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-24 03:50:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-150-05', 'req-150', 'u-art-amina', 'SCHEDULED', 'IN_PROGRESS', '2026-10-24 16:50:00'),
('ev-150-06', 'req-150', 'u-client-024', 'IN_PROGRESS', 'DISPUTED', '2026-10-25 08:50:00'),
('ev-151-01', 'req-151', 'u-client-031', NULL, 'SENT', '2026-12-02 15:52:00'),
('ev-151-02', 'req-151', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-12-02 19:52:00'),
('ev-151-03', 'req-151', 'u-client-031', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-03 02:52:00'),
('ev-152-01', 'req-152', 'u-client-038', NULL, 'SENT', '2026-11-06 19:24:00'),
('ev-152-02', 'req-152', 'u-art-015', 'SENT', 'QUOTE_RECEIVED', '2026-11-06 23:24:00'),
('ev-152-03', 'req-152', 'u-client-038', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-07 06:24:00'),
('ev-152-04', 'req-152', 'u-art-015', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-07 16:24:00'),
('ev-152-05', 'req-152', 'u-art-015', 'SCHEDULED', 'IN_PROGRESS', '2026-11-08 05:24:00'),
('ev-152-06', 'req-152', 'u-art-015', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-08 21:24:00'),
('ev-153-01', 'req-153', 'u-client-045', NULL, 'SENT', '2026-10-29 18:49:00'),
('ev-153-02', 'req-153', NULL, 'SENT', 'EXPIRED', '2026-10-29 22:49:00'),
('ev-154-01', 'req-154', 'u-client-052', NULL, 'SENT', '2026-11-17 17:47:00'),
('ev-155-01', 'req-155', 'u-client-002', NULL, 'SENT', '2026-10-18 19:30:00'),
('ev-155-02', 'req-155', 'u-art-038', 'SENT', 'QUOTE_RECEIVED', '2026-10-18 23:30:00'),
('ev-155-03', 'req-155', 'u-client-002', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-19 06:30:00'),
('ev-155-04', 'req-155', 'u-art-038', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-19 16:30:00'),
('ev-156-01', 'req-156', 'u-client-009', NULL, 'SENT', '2026-10-31 16:21:00'),
('ev-156-02', 'req-156', 'u-art-nadia', 'SENT', 'QUOTE_RECEIVED', '2026-10-31 20:21:00'),
('ev-156-03', 'req-156', 'u-client-009', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-01 03:21:00'),
('ev-156-04', 'req-156', 'u-art-nadia', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-01 13:21:00'),
('ev-156-05', 'req-156', 'u-art-nadia', 'SCHEDULED', 'IN_PROGRESS', '2026-11-02 02:21:00'),
('ev-156-06', 'req-156', 'u-art-nadia', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-02 18:21:00'),
('ev-156-07', 'req-156', 'u-client-009', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-03 13:21:00'),
('ev-157-01', 'req-157', 'u-client-016', NULL, 'SENT', '2026-10-30 00:39:00'),
('ev-157-02', 'req-157', 'u-art-said', 'SENT', 'QUOTE_RECEIVED', '2026-10-30 04:39:00'),
('ev-157-03', 'req-157', 'u-client-016', 'QUOTE_RECEIVED', 'CANCELLED', '2026-10-30 11:39:00'),
('ev-158-01', 'req-158', 'u-client-023', NULL, 'SENT', '2026-10-27 16:06:00'),
('ev-158-02', 'req-158', 'u-art-khalid', 'SENT', 'QUOTE_RECEIVED', '2026-10-27 20:06:00'),
('ev-159-01', 'req-159', 'u-client-030', NULL, 'SENT', '2026-11-13 06:53:00'),
('ev-159-02', 'req-159', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-11-13 10:53:00'),
('ev-159-03', 'req-159', 'u-client-030', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-13 17:53:00'),
('ev-159-04', 'req-159', 'u-art-mehdi', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-14 03:53:00'),
('ev-159-05', 'req-159', 'u-art-mehdi', 'SCHEDULED', 'IN_PROGRESS', '2026-11-14 16:53:00'),
('ev-160-01', 'req-160', 'u-client-037', NULL, 'SENT', '2026-11-24 16:21:00'),
('ev-160-02', 'req-160', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-11-24 20:21:00'),
('ev-160-03', 'req-160', 'u-client-037', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-25 03:21:00'),
('ev-160-04', 'req-160', 'u-art-033', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-25 13:21:00'),
('ev-160-05', 'req-160', 'u-art-033', 'SCHEDULED', 'IN_PROGRESS', '2026-11-26 02:21:00'),
('ev-160-06', 'req-160', 'u-art-033', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-26 18:21:00'),
('ev-160-07', 'req-160', 'u-client-037', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-27 13:21:00'),
('ev-160-08', 'req-160', 'u-art-033', 'VALIDATED', 'CLOSED', '2026-11-28 11:21:00'),
('ev-161-01', 'req-161', 'u-client-044', NULL, 'SENT', '2026-11-23 04:42:00'),
('ev-161-02', 'req-161', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-11-23 08:42:00'),
('ev-161-03', 'req-161', 'u-client-044', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-23 15:42:00'),
('ev-161-04', 'req-161', 'u-art-032', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-24 01:42:00'),
('ev-161-05', 'req-161', 'u-art-032', 'SCHEDULED', 'IN_PROGRESS', '2026-11-24 14:42:00'),
('ev-161-06', 'req-161', 'u-client-044', 'IN_PROGRESS', 'DISPUTED', '2026-11-25 06:42:00'),
('ev-162-01', 'req-162', 'u-client-051', NULL, 'SENT', '2026-11-13 07:06:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-162-02', 'req-162', 'u-art-029', 'SENT', 'QUOTE_RECEIVED', '2026-11-13 11:06:00'),
('ev-162-03', 'req-162', 'u-client-051', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-13 18:06:00'),
('ev-163-01', 'req-163', 'u-client-001', NULL, 'SENT', '2026-11-18 16:16:00'),
('ev-163-02', 'req-163', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 20:16:00'),
('ev-163-03', 'req-163', 'u-client-001', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-19 03:16:00'),
('ev-163-04', 'req-163', 'u-art-034', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-19 13:16:00'),
('ev-163-05', 'req-163', 'u-art-034', 'SCHEDULED', 'IN_PROGRESS', '2026-11-20 02:16:00'),
('ev-163-06', 'req-163', 'u-art-034', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-20 18:16:00'),
('ev-164-01', 'req-164', 'u-client-008', NULL, 'SENT', '2026-11-17 13:55:00'),
('ev-164-02', 'req-164', NULL, 'SENT', 'EXPIRED', '2026-11-17 17:55:00'),
('ev-165-01', 'req-165', 'u-client-015', NULL, 'SENT', '2026-10-31 07:08:00'),
('ev-166-01', 'req-166', 'u-client-022', NULL, 'SENT', '2026-11-01 13:48:00'),
('ev-166-02', 'req-166', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-01 17:48:00'),
('ev-166-03', 'req-166', 'u-client-022', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-02 00:48:00'),
('ev-166-04', 'req-166', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-02 10:48:00'),
('ev-167-01', 'req-167', 'u-client-029', NULL, 'SENT', '2026-11-21 20:51:00'),
('ev-167-02', 'req-167', 'u-art-028', 'SENT', 'QUOTE_RECEIVED', '2026-11-22 00:51:00'),
('ev-167-03', 'req-167', 'u-client-029', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-22 07:51:00'),
('ev-167-04', 'req-167', 'u-art-028', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-22 17:51:00'),
('ev-167-05', 'req-167', 'u-art-028', 'SCHEDULED', 'IN_PROGRESS', '2026-11-23 06:51:00'),
('ev-167-06', 'req-167', 'u-art-028', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-23 22:51:00'),
('ev-167-07', 'req-167', 'u-client-029', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-11-24 17:51:00'),
('ev-168-01', 'req-168', 'u-client-036', NULL, 'SENT', '2026-11-08 07:19:00'),
('ev-168-02', 'req-168', 'u-art-youssef', 'SENT', 'QUOTE_RECEIVED', '2026-11-08 11:19:00'),
('ev-168-03', 'req-168', 'u-client-036', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-08 18:19:00'),
('ev-169-01', 'req-169', 'u-client-043', NULL, 'SENT', '2026-11-29 01:57:00'),
('ev-169-02', 'req-169', 'u-art-rachid', 'SENT', 'QUOTE_RECEIVED', '2026-11-29 05:57:00'),
('ev-170-01', 'req-170', 'u-client-050', NULL, 'SENT', '2026-11-22 13:49:00'),
('ev-170-02', 'req-170', 'u-art-023', 'SENT', 'QUOTE_RECEIVED', '2026-11-22 17:49:00'),
('ev-170-03', 'req-170', 'u-client-050', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-23 00:49:00'),
('ev-170-04', 'req-170', 'u-art-023', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-23 10:49:00'),
('ev-170-05', 'req-170', 'u-art-023', 'SCHEDULED', 'IN_PROGRESS', '2026-11-23 23:49:00'),
('ev-171-01', 'req-171', 'u-client-sarah', NULL, 'SENT', '2026-10-16 17:50:00'),
('ev-171-02', 'req-171', 'u-art-026', 'SENT', 'QUOTE_RECEIVED', '2026-10-16 21:50:00'),
('ev-171-03', 'req-171', 'u-client-sarah', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-17 04:50:00'),
('ev-171-04', 'req-171', 'u-art-026', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-17 14:50:00'),
('ev-171-05', 'req-171', 'u-art-026', 'SCHEDULED', 'IN_PROGRESS', '2026-10-18 03:50:00'),
('ev-171-06', 'req-171', 'u-art-026', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-18 19:50:00'),
('ev-171-07', 'req-171', 'u-client-sarah', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-19 14:50:00'),
('ev-171-08', 'req-171', 'u-art-026', 'VALIDATED', 'CLOSED', '2026-10-20 12:50:00'),
('ev-172-01', 'req-172', 'u-client-007', NULL, 'SENT', '2026-11-24 07:05:00'),
('ev-172-02', 'req-172', 'u-art-017', 'SENT', 'QUOTE_RECEIVED', '2026-11-24 11:05:00'),
('ev-172-03', 'req-172', 'u-client-007', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-24 18:05:00'),
('ev-172-04', 'req-172', 'u-art-017', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-25 04:05:00'),
('ev-172-05', 'req-172', 'u-art-017', 'SCHEDULED', 'IN_PROGRESS', '2026-11-25 17:05:00'),
('ev-172-06', 'req-172', 'u-client-007', 'IN_PROGRESS', 'DISPUTED', '2026-11-26 09:05:00'),
('ev-173-01', 'req-173', 'u-client-014', NULL, 'SENT', '2026-11-14 19:00:00'),
('ev-173-02', 'req-173', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-14 23:00:00'),
('ev-173-03', 'req-173', 'u-client-014', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-15 06:00:00'),
('ev-174-01', 'req-174', 'u-client-021', NULL, 'SENT', '2026-11-16 03:25:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-174-02', 'req-174', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-11-16 07:25:00'),
('ev-174-03', 'req-174', 'u-client-021', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-16 14:25:00'),
('ev-174-04', 'req-174', 'u-art-mehdi', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-17 00:25:00'),
('ev-174-05', 'req-174', 'u-art-mehdi', 'SCHEDULED', 'IN_PROGRESS', '2026-11-17 13:25:00'),
('ev-174-06', 'req-174', 'u-art-mehdi', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-18 05:25:00'),
('ev-175-01', 'req-175', 'u-client-028', NULL, 'SENT', '2026-11-08 11:03:00'),
('ev-175-02', 'req-175', NULL, 'SENT', 'EXPIRED', '2026-11-08 15:03:00'),
('ev-176-01', 'req-176', 'u-client-035', NULL, 'SENT', '2026-10-10 00:35:00'),
('ev-177-01', 'req-177', 'u-client-042', NULL, 'SENT', '2026-10-28 09:13:00'),
('ev-177-02', 'req-177', 'u-art-036', 'SENT', 'QUOTE_RECEIVED', '2026-10-28 13:13:00'),
('ev-177-03', 'req-177', 'u-client-042', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-28 20:13:00'),
('ev-177-04', 'req-177', 'u-art-036', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-29 06:13:00'),
('ev-178-01', 'req-178', 'u-client-049', NULL, 'SENT', '2026-10-19 08:35:00'),
('ev-178-02', 'req-178', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-10-19 12:35:00'),
('ev-178-03', 'req-178', 'u-client-049', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-19 19:35:00'),
('ev-178-04', 'req-178', 'u-art-034', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-20 05:35:00'),
('ev-178-05', 'req-178', 'u-art-034', 'SCHEDULED', 'IN_PROGRESS', '2026-10-20 18:35:00'),
('ev-178-06', 'req-178', 'u-art-034', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-21 10:35:00'),
('ev-178-07', 'req-178', 'u-client-049', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-22 05:35:00'),
('ev-179-01', 'req-179', 'u-client-058', NULL, 'SENT', '2026-11-23 19:13:00'),
('ev-179-02', 'req-179', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-23 23:13:00'),
('ev-179-03', 'req-179', 'u-client-058', 'QUOTE_RECEIVED', 'CANCELLED', '2026-11-24 06:13:00'),
('ev-180-01', 'req-180', 'u-client-006', NULL, 'SENT', '2026-10-17 05:20:00'),
('ev-180-02', 'req-180', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-10-17 09:20:00'),
('ev-181-01', 'req-181', 'u-client-013', NULL, 'SENT', '2026-11-12 16:57:00'),
('ev-181-02', 'req-181', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-12 20:57:00'),
('ev-181-03', 'req-181', 'u-client-013', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-13 03:57:00'),
('ev-181-04', 'req-181', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-13 13:57:00'),
('ev-181-05', 'req-181', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-11-14 02:57:00'),
('ev-182-01', 'req-182', 'u-client-020', NULL, 'SENT', '2026-10-25 13:19:00'),
('ev-182-02', 'req-182', 'u-art-015', 'SENT', 'QUOTE_RECEIVED', '2026-10-25 17:19:00'),
('ev-182-03', 'req-182', 'u-client-020', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-26 00:19:00'),
('ev-182-04', 'req-182', 'u-art-015', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-26 10:19:00'),
('ev-182-05', 'req-182', 'u-art-015', 'SCHEDULED', 'IN_PROGRESS', '2026-10-26 23:19:00'),
('ev-182-06', 'req-182', 'u-art-015', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-27 15:19:00'),
('ev-182-07', 'req-182', 'u-client-020', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-28 10:19:00'),
('ev-182-08', 'req-182', 'u-art-015', 'VALIDATED', 'CLOSED', '2026-10-29 08:19:00'),
('ev-183-01', 'req-183', 'u-client-027', NULL, 'SENT', '2026-11-03 02:47:00'),
('ev-183-02', 'req-183', 'u-art-031', 'SENT', 'QUOTE_RECEIVED', '2026-11-03 06:47:00'),
('ev-183-03', 'req-183', 'u-client-027', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-03 13:47:00'),
('ev-183-04', 'req-183', 'u-art-031', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-03 23:47:00'),
('ev-183-05', 'req-183', 'u-art-031', 'SCHEDULED', 'IN_PROGRESS', '2026-11-04 12:47:00'),
('ev-183-06', 'req-183', 'u-client-027', 'IN_PROGRESS', 'DISPUTED', '2026-11-05 04:47:00'),
('ev-184-01', 'req-184', 'u-client-034', NULL, 'SENT', '2026-11-20 11:35:00'),
('ev-184-02', 'req-184', 'u-art-rachid', 'SENT', 'QUOTE_RECEIVED', '2026-11-20 15:35:00'),
('ev-184-03', 'req-184', 'u-client-034', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-20 22:35:00'),
('ev-185-01', 'req-185', 'u-client-041', NULL, 'SENT', '2026-10-30 03:34:00'),
('ev-185-02', 'req-185', 'u-multi-1', 'SENT', 'QUOTE_RECEIVED', '2026-10-30 07:34:00'),
('ev-185-03', 'req-185', 'u-client-041', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-30 14:34:00'),
('ev-185-04', 'req-185', 'u-multi-1', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-31 00:34:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-185-05', 'req-185', 'u-multi-1', 'SCHEDULED', 'IN_PROGRESS', '2026-10-31 13:34:00'),
('ev-185-06', 'req-185', 'u-multi-1', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-01 05:34:00'),
('ev-186-01', 'req-186', 'u-client-048', NULL, 'SENT', '2026-11-24 08:38:00'),
('ev-186-02', 'req-186', NULL, 'SENT', 'EXPIRED', '2026-11-24 12:38:00'),
('ev-187-01', 'req-187', 'u-client-057', NULL, 'SENT', '2026-11-24 13:38:00'),
('ev-188-01', 'req-188', 'u-client-005', NULL, 'SENT', '2026-11-24 21:32:00'),
('ev-188-02', 'req-188', 'u-art-018', 'SENT', 'QUOTE_RECEIVED', '2026-11-25 01:32:00'),
('ev-188-03', 'req-188', 'u-client-005', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-25 08:32:00'),
('ev-188-04', 'req-188', 'u-art-018', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-25 18:32:00'),
('ev-189-01', 'req-189', 'u-client-012', NULL, 'SENT', '2026-12-02 08:04:00'),
('ev-189-02', 'req-189', 'u-art-mehdi', 'SENT', 'QUOTE_RECEIVED', '2026-12-02 12:04:00'),
('ev-189-03', 'req-189', 'u-client-012', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-12-02 19:04:00'),
('ev-189-04', 'req-189', 'u-art-mehdi', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-12-03 05:04:00'),
('ev-189-05', 'req-189', 'u-art-mehdi', 'SCHEDULED', 'IN_PROGRESS', '2026-12-03 18:04:00'),
('ev-189-06', 'req-189', 'u-art-mehdi', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-12-04 10:04:00'),
('ev-189-07', 'req-189', 'u-client-012', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-12-05 05:04:00'),
('ev-190-01', 'req-190', 'u-client-019', NULL, 'SENT', '2026-10-10 10:46:00'),
('ev-190-02', 'req-190', 'u-art-033', 'SENT', 'QUOTE_RECEIVED', '2026-10-10 14:46:00'),
('ev-190-03', 'req-190', 'u-client-019', 'QUOTE_RECEIVED', 'CANCELLED', '2026-10-10 21:46:00'),
('ev-191-01', 'req-191', 'u-client-026', NULL, 'SENT', '2026-11-14 05:11:00'),
('ev-191-02', 'req-191', 'u-art-032', 'SENT', 'QUOTE_RECEIVED', '2026-11-14 09:11:00'),
('ev-192-01', 'req-192', 'u-client-033', NULL, 'SENT', '2026-11-18 09:02:00'),
('ev-192-02', 'req-192', 'u-art-029', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 13:02:00'),
('ev-192-03', 'req-192', 'u-client-033', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-18 20:02:00'),
('ev-192-04', 'req-192', 'u-art-029', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-19 06:02:00'),
('ev-192-05', 'req-192', 'u-art-029', 'SCHEDULED', 'IN_PROGRESS', '2026-11-19 19:02:00'),
('ev-193-01', 'req-193', 'u-client-040', NULL, 'SENT', '2026-10-27 18:27:00'),
('ev-193-02', 'req-193', 'u-art-034', 'SENT', 'QUOTE_RECEIVED', '2026-10-27 22:27:00'),
('ev-193-03', 'req-193', 'u-client-040', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-28 05:27:00'),
('ev-193-04', 'req-193', 'u-art-034', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-28 15:27:00'),
('ev-193-05', 'req-193', 'u-art-034', 'SCHEDULED', 'IN_PROGRESS', '2026-10-29 04:27:00'),
('ev-193-06', 'req-193', 'u-art-034', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-29 20:27:00'),
('ev-193-07', 'req-193', 'u-client-040', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-30 15:27:00'),
('ev-193-08', 'req-193', 'u-art-034', 'VALIDATED', 'CLOSED', '2026-10-31 13:27:00'),
('ev-194-01', 'req-194', 'u-client-047', NULL, 'SENT', '2026-11-18 16:57:00'),
('ev-194-02', 'req-194', 'u-art-imane', 'SENT', 'QUOTE_RECEIVED', '2026-11-18 20:57:00'),
('ev-194-03', 'req-194', 'u-client-047', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-19 03:57:00'),
('ev-194-04', 'req-194', 'u-art-imane', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-19 13:57:00'),
('ev-194-05', 'req-194', 'u-art-imane', 'SCHEDULED', 'IN_PROGRESS', '2026-11-20 02:57:00'),
('ev-194-06', 'req-194', 'u-client-047', 'IN_PROGRESS', 'DISPUTED', '2026-11-20 18:57:00'),
('ev-195-01', 'req-195', 'u-client-054', NULL, 'SENT', '2026-11-02 00:22:00'),
('ev-195-02', 'req-195', 'u-art-amina', 'SENT', 'QUOTE_RECEIVED', '2026-11-02 04:22:00'),
('ev-195-03', 'req-195', 'u-client-054', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-02 11:22:00'),
('ev-196-01', 'req-196', 'u-client-004', NULL, 'SENT', '2026-11-20 16:19:00'),
('ev-196-02', 'req-196', 'u-art-ahmed', 'SENT', 'QUOTE_RECEIVED', '2026-11-20 20:19:00'),
('ev-196-03', 'req-196', 'u-client-004', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-21 03:19:00'),
('ev-196-04', 'req-196', 'u-art-ahmed', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-21 13:19:00'),
('ev-196-05', 'req-196', 'u-art-ahmed', 'SCHEDULED', 'IN_PROGRESS', '2026-11-22 02:19:00'),
('ev-196-06', 'req-196', 'u-art-ahmed', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-11-22 18:19:00'),
('ev-197-01', 'req-197', 'u-client-011', NULL, 'SENT', '2026-12-02 23:51:00');

INSERT IGNORE INTO `status_event` (`id`, `request_id`, `actor_id`, `from_status`, `to_status`, `occurred_at`) VALUES
('ev-197-02', 'req-197', NULL, 'SENT', 'EXPIRED', '2026-12-03 03:51:00'),
('ev-198-01', 'req-198', 'u-client-018', NULL, 'SENT', '2026-12-05 12:00:00'),
('ev-199-01', 'req-199', 'u-client-025', NULL, 'SENT', '2026-11-27 23:09:00'),
('ev-199-02', 'req-199', 'u-art-016', 'SENT', 'QUOTE_RECEIVED', '2026-11-28 03:09:00'),
('ev-199-03', 'req-199', 'u-client-025', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-11-28 10:09:00'),
('ev-199-04', 'req-199', 'u-art-016', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-11-28 20:09:00'),
('ev-200-01', 'req-200', 'u-client-032', NULL, 'SENT', '2026-10-28 09:45:00'),
('ev-200-02', 'req-200', 'u-art-omar', 'SENT', 'QUOTE_RECEIVED', '2026-10-28 13:45:00'),
('ev-200-03', 'req-200', 'u-client-032', 'QUOTE_RECEIVED', 'QUOTE_ACCEPTED', '2026-10-28 20:45:00'),
('ev-200-04', 'req-200', 'u-art-omar', 'QUOTE_ACCEPTED', 'SCHEDULED', '2026-10-29 06:45:00'),
('ev-200-05', 'req-200', 'u-art-omar', 'SCHEDULED', 'IN_PROGRESS', '2026-10-29 19:45:00'),
('ev-200-06', 'req-200', 'u-art-omar', 'IN_PROGRESS', 'DONE_BY_ARTISAN', '2026-10-30 11:45:00'),
('ev-200-07', 'req-200', 'u-client-032', 'DONE_BY_ARTISAN', 'VALIDATED', '2026-10-31 06:45:00');

-- 12. RENDEZ-VOUS (appointment)
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-ahmed-fut-01', 'u-art-ahmed', 'req-fuite-evier', DATE_ADD(NOW(), INTERVAL 33 HOUR), DATE_ADD(NOW(), INTERVAL 35 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-ahmed-fut-02', 'u-art-ahmed', 'req-002', DATE_ADD(NOW(), INTERVAL 57 HOUR), DATE_ADD(NOW(), INTERVAL 59 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-ahmed-fut-03', 'u-art-ahmed', 'req-003', DATE_ADD(NOW(), INTERVAL 81 HOUR), DATE_ADD(NOW(), INTERVAL 83 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-ahmed-fut-04', 'u-art-ahmed', 'req-004', DATE_ADD(NOW(), INTERVAL 105 HOUR), DATE_ADD(NOW(), INTERVAL 107 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-ahmed-fut-05', 'u-art-ahmed', 'req-005', DATE_ADD(NOW(), INTERVAL 129 HOUR), DATE_ADD(NOW(), INTERVAL 131 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-004', 'u-art-rachid', 'req-004', DATE_ADD(NOW(), INTERVAL 124 HOUR), NULL);
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-005', 'u-multi-1', 'req-005', DATE_ADD(NOW(), INTERVAL 7 HOUR), DATE_ADD(NOW(), INTERVAL 10 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-006', 'u-art-022', 'req-006', DATE_SUB(NOW(), INTERVAL 120 HOUR), DATE_SUB(NOW(), INTERVAL 118 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-007', 'u-art-017', 'req-007', DATE_SUB(NOW(), INTERVAL 168 HOUR), DATE_SUB(NOW(), INTERVAL 166 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-008', 'u-art-018', 'req-008', DATE_SUB(NOW(), INTERVAL 120 HOUR), DATE_SUB(NOW(), INTERVAL 118 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-015', 'u-art-amina', 'req-015', DATE_ADD(NOW(), INTERVAL 103 HOUR), DATE_ADD(NOW(), INTERVAL 105 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-016', 'u-art-ahmed', 'req-016', DATE_ADD(NOW(), INTERVAL 8 HOUR), DATE_ADD(NOW(), INTERVAL 11 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-017', 'u-art-028', 'req-017', DATE_SUB(NOW(), INTERVAL 288 HOUR), DATE_SUB(NOW(), INTERVAL 286 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-018', 'u-art-ahmed', 'req-018', DATE_SUB(NOW(), INTERVAL 168 HOUR), DATE_SUB(NOW(), INTERVAL 166 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-019', 'u-art-ahmed', 'req-019', DATE_SUB(NOW(), INTERVAL 48 HOUR), DATE_SUB(NOW(), INTERVAL 46 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-023', 'u-art-018', 'req-023', DATE_ADD(NOW(), INTERVAL 295 HOUR), DATE_ADD(NOW(), INTERVAL 297 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-024', 'u-art-ahmed', 'req-024', DATE_SUB(NOW(), INTERVAL 48 HOUR), DATE_SUB(NOW(), INTERVAL 46 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-027', 'u-art-036', 'req-027', DATE_ADD(NOW(), INTERVAL 9 HOUR), DATE_ADD(NOW(), INTERVAL 12 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-028', 'u-art-ahmed', 'req-028', DATE_SUB(NOW(), INTERVAL 216 HOUR), DATE_SUB(NOW(), INTERVAL 214 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-031', 'u-art-ahmed', 'req-031', DATE_SUB(NOW(), INTERVAL 96 HOUR), DATE_SUB(NOW(), INTERVAL 94 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-034', 'u-art-rachid', 'req-034', DATE_ADD(NOW(), INTERVAL 266 HOUR), DATE_ADD(NOW(), INTERVAL 268 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-035', 'u-art-ahmed', 'req-035', DATE_SUB(NOW(), INTERVAL 264 HOUR), DATE_SUB(NOW(), INTERVAL 262 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-038', 'u-art-018', 'req-038', DATE_ADD(NOW(), INTERVAL 10 HOUR), DATE_ADD(NOW(), INTERVAL 13 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-039', 'u-art-mehdi', 'req-039', DATE_SUB(NOW(), INTERVAL 384 HOUR), DATE_SUB(NOW(), INTERVAL 382 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-042', 'u-art-029', 'req-042', DATE_SUB(NOW(), INTERVAL 432 HOUR), DATE_SUB(NOW(), INTERVAL 430 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-045', 'u-art-amina', 'req-045', DATE_ADD(NOW(), INTERVAL 245 HOUR), DATE_ADD(NOW(), INTERVAL 247 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-046', 'u-art-ahmed', 'req-046', DATE_SUB(NOW(), INTERVAL 192 HOUR), DATE_SUB(NOW(), INTERVAL 190 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-049', 'u-art-016', 'req-049', DATE_ADD(NOW(), INTERVAL 11 HOUR), DATE_ADD(NOW(), INTERVAL 14 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-050', 'u-art-023', 'req-050', DATE_SUB(NOW(), INTERVAL 144 HOUR), DATE_SUB(NOW(), INTERVAL 142 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-053', 'u-art-018', 'req-053', DATE_SUB(NOW(), INTERVAL 408 HOUR), DATE_SUB(NOW(), INTERVAL 406 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-056', 'u-art-032', 'req-056', DATE_ADD(NOW(), INTERVAL 216 HOUR), NULL);
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-057', 'u-art-036', 'req-057', DATE_SUB(NOW(), INTERVAL 312 HOUR), DATE_SUB(NOW(), INTERVAL 310 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-060', 'u-art-amina', 'req-060', DATE_ADD(NOW(), INTERVAL 2 HOUR), DATE_ADD(NOW(), INTERVAL 5 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-061', 'u-art-ahmed', 'req-061', DATE_SUB(NOW(), INTERVAL 336 HOUR), DATE_SUB(NOW(), INTERVAL 334 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-064', 'u-art-rachid', 'req-064', DATE_SUB(NOW(), INTERVAL 48 HOUR), DATE_SUB(NOW(), INTERVAL 46 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-067', 'u-art-017', 'req-067', DATE_ADD(NOW(), INTERVAL 195 HOUR), DATE_ADD(NOW(), INTERVAL 197 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-068', 'u-art-018', 'req-068', DATE_SUB(NOW(), INTERVAL 96 HOUR), DATE_SUB(NOW(), INTERVAL 94 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-071', 'u-art-032', 'req-071', DATE_ADD(NOW(), INTERVAL 3 HOUR), DATE_ADD(NOW(), INTERVAL 6 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-072', 'u-art-029', 'req-072', DATE_SUB(NOW(), INTERVAL 288 HOUR), DATE_SUB(NOW(), INTERVAL 286 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-075', 'u-art-amina', 'req-075', DATE_SUB(NOW(), INTERVAL 408 HOUR), DATE_SUB(NOW(), INTERVAL 406 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-078', 'u-art-019', 'req-078', DATE_ADD(NOW(), INTERVAL 174 HOUR), DATE_ADD(NOW(), INTERVAL 176 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-079', 'u-art-016', 'req-079', DATE_SUB(NOW(), INTERVAL 48 HOUR), DATE_SUB(NOW(), INTERVAL 46 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-082', 'u-art-017', 'req-082', DATE_ADD(NOW(), INTERVAL 4 HOUR), DATE_ADD(NOW(), INTERVAL 7 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-083', 'u-art-018', 'req-083', DATE_SUB(NOW(), INTERVAL 48 HOUR), DATE_SUB(NOW(), INTERVAL 46 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-086', 'u-art-032', 'req-086', DATE_SUB(NOW(), INTERVAL 360 HOUR), DATE_SUB(NOW(), INTERVAL 358 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-089', 'u-art-imane', 'req-089', DATE_ADD(NOW(), INTERVAL 145 HOUR), DATE_ADD(NOW(), INTERVAL 147 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-090', 'u-art-amina', 'req-090', DATE_SUB(NOW(), INTERVAL 72 HOUR), DATE_SUB(NOW(), INTERVAL 70 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-093', 'u-art-013', 'req-093', DATE_ADD(NOW(), INTERVAL 5 HOUR), DATE_ADD(NOW(), INTERVAL 8 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-094', 'u-art-rachid', 'req-094', DATE_SUB(NOW(), INTERVAL 264 HOUR), DATE_SUB(NOW(), INTERVAL 262 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-097', 'u-art-017', 'req-097', DATE_SUB(NOW(), INTERVAL 384 HOUR), DATE_SUB(NOW(), INTERVAL 382 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-100', 'u-art-033', 'req-100', DATE_ADD(NOW(), INTERVAL 124 HOUR), NULL);
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-101', 'u-art-032', 'req-101', DATE_SUB(NOW(), INTERVAL 48 HOUR), DATE_SUB(NOW(), INTERVAL 46 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-104', 'u-art-imane', 'req-104', DATE_ADD(NOW(), INTERVAL 6 HOUR), DATE_ADD(NOW(), INTERVAL 9 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-105', 'u-art-amina', 'req-105', DATE_SUB(NOW(), INTERVAL 336 HOUR), DATE_SUB(NOW(), INTERVAL 334 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-108', 'u-art-youssef', 'req-108', DATE_SUB(NOW(), INTERVAL 456 HOUR), DATE_SUB(NOW(), INTERVAL 454 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-111', 'u-art-026', 'req-111', DATE_ADD(NOW(), INTERVAL 103 HOUR), DATE_ADD(NOW(), INTERVAL 105 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-112', 'u-art-017', 'req-112', DATE_SUB(NOW(), INTERVAL 192 HOUR), DATE_SUB(NOW(), INTERVAL 190 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-115', 'u-art-033', 'req-115', DATE_ADD(NOW(), INTERVAL 7 HOUR), DATE_ADD(NOW(), INTERVAL 10 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-116', 'u-art-032', 'req-116', DATE_SUB(NOW(), INTERVAL 216 HOUR), DATE_SUB(NOW(), INTERVAL 214 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-119', 'u-art-imane', 'req-119', DATE_SUB(NOW(), INTERVAL 240 HOUR), DATE_SUB(NOW(), INTERVAL 238 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-122', 'u-art-015', 'req-122', DATE_ADD(NOW(), INTERVAL 74 HOUR), DATE_ADD(NOW(), INTERVAL 76 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-123', 'u-art-031', 'req-123', DATE_SUB(NOW(), INTERVAL 360 HOUR), DATE_SUB(NOW(), INTERVAL 358 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-126', 'u-art-022', 'req-126', DATE_ADD(NOW(), INTERVAL 8 HOUR), DATE_ADD(NOW(), INTERVAL 11 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-127', 'u-art-017', 'req-127', DATE_SUB(NOW(), INTERVAL 432 HOUR), DATE_SUB(NOW(), INTERVAL 430 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-130', 'u-art-033', 'req-130', DATE_SUB(NOW(), INTERVAL 120 HOUR), DATE_SUB(NOW(), INTERVAL 118 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-133', 'u-art-034', 'req-133', DATE_ADD(NOW(), INTERVAL 53 HOUR), DATE_ADD(NOW(), INTERVAL 55 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-134', 'u-art-imane', 'req-134', DATE_SUB(NOW(), INTERVAL 192 HOUR), DATE_SUB(NOW(), INTERVAL 190 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-137', 'u-art-028', 'req-137', DATE_ADD(NOW(), INTERVAL 9 HOUR), DATE_ADD(NOW(), INTERVAL 12 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-138', 'u-art-019', 'req-138', DATE_SUB(NOW(), INTERVAL 48 HOUR), DATE_SUB(NOW(), INTERVAL 46 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-141', 'u-art-014', 'req-141', DATE_SUB(NOW(), INTERVAL 288 HOUR), DATE_SUB(NOW(), INTERVAL 286 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-144', 'u-art-mehdi', 'req-144', DATE_ADD(NOW(), INTERVAL 24 HOUR), NULL);
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-145', 'u-art-033', 'req-145', DATE_SUB(NOW(), INTERVAL 96 HOUR), DATE_SUB(NOW(), INTERVAL 94 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-148', 'u-art-034', 'req-148', DATE_ADD(NOW(), INTERVAL 10 HOUR), DATE_ADD(NOW(), INTERVAL 13 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-149', 'u-art-imane', 'req-149', DATE_SUB(NOW(), INTERVAL 408 HOUR), DATE_SUB(NOW(), INTERVAL 406 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-152', 'u-art-015', 'req-152', DATE_SUB(NOW(), INTERVAL 120 HOUR), DATE_SUB(NOW(), INTERVAL 118 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-155', 'u-art-038', 'req-155', DATE_ADD(NOW(), INTERVAL 291 HOUR), DATE_ADD(NOW(), INTERVAL 293 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-156', 'u-art-nadia', 'req-156', DATE_SUB(NOW(), INTERVAL 168 HOUR), DATE_SUB(NOW(), INTERVAL 166 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-159', 'u-art-mehdi', 'req-159', DATE_ADD(NOW(), INTERVAL 11 HOUR), DATE_ADD(NOW(), INTERVAL 14 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-160', 'u-art-033', 'req-160', DATE_SUB(NOW(), INTERVAL 96 HOUR), DATE_SUB(NOW(), INTERVAL 94 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-163', 'u-art-034', 'req-163', DATE_SUB(NOW(), INTERVAL 408 HOUR), DATE_SUB(NOW(), INTERVAL 406 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-166', 'u-art-ahmed', 'req-166', DATE_ADD(NOW(), INTERVAL 270 HOUR), DATE_ADD(NOW(), INTERVAL 272 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-167', 'u-art-028', 'req-167', DATE_SUB(NOW(), INTERVAL 288 HOUR), DATE_SUB(NOW(), INTERVAL 286 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-170', 'u-art-023', 'req-170', DATE_ADD(NOW(), INTERVAL 2 HOUR), DATE_ADD(NOW(), INTERVAL 5 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-171', 'u-art-026', 'req-171', DATE_SUB(NOW(), INTERVAL 72 HOUR), DATE_SUB(NOW(), INTERVAL 70 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-174', 'u-art-mehdi', 'req-174', DATE_SUB(NOW(), INTERVAL 192 HOUR), DATE_SUB(NOW(), INTERVAL 190 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-177', 'u-art-036', 'req-177', DATE_ADD(NOW(), INTERVAL 241 HOUR), DATE_ADD(NOW(), INTERVAL 243 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-178', 'u-art-034', 'req-178', DATE_SUB(NOW(), INTERVAL 120 HOUR), DATE_SUB(NOW(), INTERVAL 118 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-181', 'u-art-ahmed', 'req-181', DATE_ADD(NOW(), INTERVAL 3 HOUR), DATE_ADD(NOW(), INTERVAL 6 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-182', 'u-art-015', 'req-182', DATE_SUB(NOW(), INTERVAL 96 HOUR), DATE_SUB(NOW(), INTERVAL 94 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-185', 'u-multi-1', 'req-185', DATE_SUB(NOW(), INTERVAL 192 HOUR), DATE_SUB(NOW(), INTERVAL 190 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-188', 'u-art-018', 'req-188', DATE_ADD(NOW(), INTERVAL 220 HOUR), NULL);
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-189', 'u-art-mehdi', 'req-189', DATE_SUB(NOW(), INTERVAL 432 HOUR), DATE_SUB(NOW(), INTERVAL 430 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-192', 'u-art-029', 'req-192', DATE_ADD(NOW(), INTERVAL 4 HOUR), DATE_ADD(NOW(), INTERVAL 7 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-193', 'u-art-034', 'req-193', DATE_SUB(NOW(), INTERVAL 96 HOUR), DATE_SUB(NOW(), INTERVAL 94 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-196', 'u-art-ahmed', 'req-196', DATE_SUB(NOW(), INTERVAL 96 HOUR), DATE_SUB(NOW(), INTERVAL 94 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-199', 'u-art-016', 'req-199', DATE_ADD(NOW(), INTERVAL 199 HOUR), DATE_ADD(NOW(), INTERVAL 201 HOUR));
INSERT IGNORE INTO `appointment` (`id`, `artisan_id`, `request_id`, `starts_at`, `ends_at`) VALUES ('app-200', 'u-art-omar', 'req-200', DATE_SUB(NOW(), INTERVAL 288 HOUR), DATE_SUB(NOW(), INTERVAL 286 HOUR));

-- 13. AVIS CLIENTS (review)
INSERT IGNORE INTO `review` (`id`, `artisan_id`, `request_id`, `author_id`, `rating`, `comment`, `published_on`) VALUES
('rev-007', 'u-art-017', 'req-007', 'u-client-sarah', 5, 'Excellent artisan, je recommande vivement !', '2026-11-21'),
('rev-008', 'u-art-018', 'req-008', 'u-client-sarah', 5, 'Rapide, propre et prix conforme au devis.', '2026-11-20'),
('rev-018', 'u-art-ahmed', 'req-018', 'u-client-sarah', 5, 'Travail impeccable, ponctuel et très professionnel.', '2026-11-05'),
('rev-019', 'u-art-ahmed', 'req-019', 'u-client-sarah', 4, 'Sérieux et efficace, bonne communication.', '2026-10-17'),
('rev-024', 'u-art-ahmed', 'req-024', 'u-client-054', 4, 'Bon travail dans l\'ensemble, léger retard mais résultat propre.', '2026-12-06'),
('rev-028', 'u-art-ahmed', 'req-028', 'u-client-025', 5, 'Excellent artisan, je recommande vivement !', '2026-11-16'),
('rev-035', 'u-art-ahmed', 'req-035', 'u-client-017', 3, 'Travail fait, tarif un peu élevé.', '2026-11-28'),
('rev-039', 'u-art-mehdi', 'req-039', 'u-client-045', 4, 'Sérieux et efficace, bonne communication.', '2026-10-17'),
('rev-046', 'u-art-ahmed', 'req-046', 'u-client-037', 5, 'Excellent artisan, je recommande vivement !', '2026-11-19'),
('rev-050', 'u-art-023', 'req-050', 'u-client-008', 2, 'Retard important et chantier laissé poussiéreux.', '2026-12-02'),
('rev-057', 'u-art-036', 'req-057', 'u-client-sarah', 1, 'Intervention incomplète, problème revenu le lendemain.', '2026-11-12'),
('rev-061', 'u-art-ahmed', 'req-061', 'u-client-028', 5, 'Excellent artisan, je recommande vivement !', '2026-10-19'),
('rev-068', 'u-art-018', 'req-068', 'u-client-020', 5, 'Rapide, propre et prix conforme au devis.', '2026-10-22'),
('rev-072', 'u-art-029', 'req-072', 'u-client-048', 5, 'Travail impeccable, ponctuel et très professionnel.', '2026-11-20'),
('rev-079', 'u-art-016', 'req-079', 'u-client-040', 4, 'Sérieux et efficace, bonne communication.', '2026-11-20'),
('rev-083', 'u-art-018', 'req-083', 'u-client-011', 4, 'Sérieux et efficace, bonne communication.', '2026-11-22'),
('rev-090', 'u-art-amina', 'req-090', 'u-client-003', 5, 'Travail impeccable, ponctuel et très professionnel.', '2026-10-15'),
('rev-094', 'u-art-rachid', 'req-094', 'u-client-031', 3, 'Prestation correcte mais finitions perfectibles.', '2026-10-15'),
('rev-101', 'u-art-032', 'req-101', 'u-client-023', 4, 'Sérieux et efficace, bonne communication.', '2026-10-20'),
('rev-105', 'u-art-amina', 'req-105', 'u-client-051', 5, 'Travail impeccable, ponctuel et très professionnel.', '2026-11-24'),
('rev-112', 'u-art-017', 'req-112', 'u-client-043', 2, 'Retard important et chantier laissé poussiéreux.', '2026-12-08'),
('rev-116', 'u-art-032', 'req-116', 'u-client-014', 1, 'Intervention incomplète, problème revenu le lendemain.', '2026-12-02'),
('rev-123', 'u-art-031', 'req-123', 'u-client-006', 5, 'Travail impeccable, ponctuel et très professionnel.', '2026-10-23'),
('rev-127', 'u-art-017', 'req-127', 'u-client-034', 5, 'Excellent artisan, je recommande vivement !', '2026-10-27'),
('rev-134', 'u-art-imane', 'req-134', 'u-client-026', 5, 'Rapide, propre et prix conforme au devis.', '2026-11-13'),
('rev-138', 'u-art-019', 'req-138', 'u-client-054', 4, 'Bon travail dans l\'ensemble, léger retard mais résultat propre.', '2026-10-19'),
('rev-145', 'u-art-033', 'req-145', 'u-client-046', 4, 'Sérieux et efficace, bonne communication.', '2026-11-22'),
('rev-149', 'u-art-imane', 'req-149', 'u-client-017', 5, 'Rapide, propre et prix conforme au devis.', '2026-11-13'),
('rev-156', 'u-art-nadia', 'req-156', 'u-client-009', 3, 'Prestation correcte mais finitions perfectibles.', '2026-11-04'),
('rev-160', 'u-art-033', 'req-160', 'u-client-037', 4, 'Bon travail dans l\'ensemble, léger retard mais résultat propre.', '2026-11-28');

INSERT IGNORE INTO `review` (`id`, `artisan_id`, `request_id`, `author_id`, `rating`, `comment`, `published_on`) VALUES
('rev-167', 'u-art-028', 'req-167', 'u-client-029', 5, 'Rapide, propre et prix conforme au devis.', '2026-11-25'),
('rev-171', 'u-art-026', 'req-171', 'u-client-sarah', 2, NULL, '2026-10-20'),
('rev-178', 'u-art-034', 'req-178', 'u-client-049', 1, 'Intervention incomplète, problème revenu le lendemain.', '2026-10-23'),
('rev-182', 'u-art-015', 'req-182', 'u-client-020', 5, 'Rapide, propre et prix conforme au devis.', '2026-10-29'),
('rev-189', 'u-art-mehdi', 'req-189', 'u-client-012', 5, 'Travail impeccable, ponctuel et très professionnel.', '2026-12-06'),
('rev-193', 'u-art-034', 'req-193', 'u-client-040', 5, 'Excellent artisan, je recommande vivement !', '2026-10-31'),
('rev-200', 'u-art-omar', 'req-200', 'u-client-032', 4, 'Bon travail dans l\'ensemble, léger retard mais résultat propre.', '2026-11-01');

-- 14. CONVERSATIONS (conversation)
INSERT IGNORE INTO `conversation` (`id`, `request_id`, `client_id`, `artisan_id`, `created_at`) VALUES ('conv-sarah-ahmed', 'req-fuite-evier', 'u-client-sarah', 'u-art-ahmed', DATE_SUB(NOW(), INTERVAL 5 DAY));

INSERT IGNORE INTO `conversation` (`id`, `request_id`, `client_id`, `artisan_id`, `created_at`) VALUES
('conv-001', 'req-003', 'u-client-sarah', 'u-art-031', '2026-11-29 22:52:00'),
('conv-002', 'req-004', 'u-client-sarah', 'u-art-rachid', '2026-10-12 01:43:00'),
('conv-003', 'req-005', 'u-client-sarah', 'u-multi-1', '2026-12-01 12:05:00'),
('conv-004', NULL, 'u-client-sarah', 'u-art-022', '2026-11-03 03:08:00'),
('conv-005', 'req-007', 'u-client-sarah', 'u-art-017', '2026-11-17 23:39:00'),
('conv-006', 'req-008', 'u-client-sarah', 'u-art-018', '2026-11-16 23:28:00'),
('conv-007', 'req-011', 'u-client-sarah', 'u-art-032', '2026-10-13 01:23:00'),
('conv-008', NULL, 'u-client-sarah', 'u-art-said', '2026-11-24 21:46:00'),
('conv-009', 'req-013', 'u-client-sarah', 'u-art-imane', '2026-10-21 03:45:00'),
('conv-010', 'req-015', 'u-client-sarah', 'u-art-amina', '2026-12-04 07:57:00'),
('conv-011', 'req-017', 'u-client-sarah', 'u-art-028', '2026-10-10 03:25:00'),
('conv-012', NULL, 'u-client-047', 'u-art-018', '2026-11-24 22:38:00'),
('conv-013', 'req-024', 'u-client-054', 'u-art-ahmed', '2026-12-02 08:26:00'),
('conv-014', 'req-025', 'u-client-004', 'u-art-012', '2026-11-03 04:06:00'),
('conv-015', 'req-026', 'u-client-011', 'u-art-013', '2026-11-30 15:05:00'),
('conv-016', NULL, 'u-client-018', 'u-art-036', '2026-10-30 20:25:00'),
('conv-017', 'req-028', 'u-client-025', 'u-art-ahmed', '2026-11-12 07:29:00'),
('conv-018', 'req-029', 'u-client-032', 'u-art-imane', '2026-10-29 13:34:00'),
('conv-019', 'req-030', 'u-client-039', 'u-art-amina', '2026-10-20 20:57:00'),
('conv-020', NULL, 'u-client-046', 'u-art-ahmed', '2026-10-10 00:25:00'),
('conv-021', 'req-032', 'u-client-053', 'u-art-019', '2026-11-04 03:15:00'),
('conv-022', 'req-033', 'u-client-003', 'u-art-020', '2026-11-19 00:33:00'),
('conv-023', 'req-034', 'u-client-010', 'u-art-rachid', '2026-11-25 17:48:00'),
('conv-024', NULL, 'u-client-017', 'u-art-ahmed', '2026-11-24 14:23:00'),
('conv-025', 'req-036', 'u-client-024', 'u-art-023', '2026-11-18 11:09:00'),
('conv-026', 'req-037', 'u-client-031', 'u-art-024', '2026-10-13 23:06:00'),
('conv-027', 'req-038', 'u-client-038', 'u-art-018', '2026-11-15 10:15:00'),
('conv-028', NULL, 'u-client-045', 'u-art-mehdi', '2026-10-13 16:27:00'),
('conv-029', 'req-040', 'u-client-052', 'u-art-033', '2026-11-20 00:13:00'),
('conv-030', 'req-041', 'u-client-002', 'u-art-032', '2026-11-05 17:45:00');

INSERT IGNORE INTO `conversation` (`id`, `request_id`, `client_id`, `artisan_id`, `created_at`) VALUES
('conv-031', 'req-042', 'u-client-009', 'u-art-029', '2026-10-16 03:52:00'),
('conv-032', NULL, 'u-client-016', 'u-art-030', '2026-10-20 21:10:00'),
('conv-033', 'req-044', 'u-client-023', 'u-art-031', '2026-10-18 07:34:00'),
('conv-034', 'req-045', 'u-client-030', 'u-art-amina', '2026-10-20 01:22:00'),
('conv-035', 'req-046', 'u-client-037', 'u-art-ahmed', '2026-11-15 22:21:00'),
('conv-036', NULL, 'u-client-044', 'u-art-034', '2026-10-18 04:09:00'),
('conv-037', 'req-048', 'u-client-051', 'u-art-035', '2026-10-16 00:18:00'),
('conv-038', 'req-049', 'u-client-001', 'u-art-016', '2026-10-30 05:08:00'),
('conv-039', 'req-050', 'u-client-008', 'u-art-023', '2026-11-28 01:53:00'),
('conv-040', NULL, 'u-client-015', 'u-art-026', '2026-10-10 00:39:00'),
('conv-041', 'req-052', 'u-client-022', 'u-art-017', '2026-10-16 14:23:00'),
('conv-042', 'req-053', 'u-client-029', 'u-art-018', '2026-11-12 16:24:00'),
('conv-043', 'req-054', 'u-client-036', 'u-art-fatima', '2026-10-21 16:01:00'),
('conv-044', NULL, 'u-client-043', 'u-art-youssef', '2026-10-31 21:48:00'),
('conv-045', 'req-056', 'u-client-050', 'u-art-032', '2026-10-29 05:54:00'),
('conv-046', 'req-057', 'u-client-sarah', 'u-art-036', '2026-11-08 00:55:00'),
('conv-047', 'req-058', 'u-client-007', 'u-art-nadia', '2026-10-23 03:27:00'),
('conv-048', NULL, 'u-client-014', 'u-art-rachid', '2026-11-21 05:51:00'),
('conv-049', 'req-060', 'u-client-021', 'u-art-amina', '2026-11-28 14:53:00'),
('conv-050', 'req-061', 'u-client-028', 'u-art-ahmed', '2026-10-15 02:27:00'),
('conv-051', 'req-062', 'u-client-035', 'u-art-015', '2026-10-13 09:58:00'),
('conv-052', NULL, 'u-client-042', 'u-art-031', '2026-11-08 14:06:00'),
('conv-053', 'req-064', 'u-client-049', 'u-art-rachid', '2026-11-07 04:36:00'),
('conv-054', 'req-065', 'u-client-058', 'u-multi-1', '2026-11-30 09:02:00'),
('conv-055', 'req-066', 'u-client-006', 'u-art-012', '2026-11-15 16:13:00'),
('conv-056', NULL, 'u-client-013', 'u-art-017', '2026-10-18 12:06:00'),
('conv-057', 'req-068', 'u-client-020', 'u-art-018', '2026-10-18 10:42:00'),
('conv-058', 'req-069', 'u-client-027', 'u-art-015', '2026-10-10 06:08:00'),
('conv-059', 'req-070', 'u-client-034', 'u-art-016', '2026-11-29 07:06:00'),
('conv-060', NULL, 'u-client-041', 'u-art-032', '2026-11-12 10:45:00');

INSERT IGNORE INTO `conversation` (`id`, `request_id`, `client_id`, `artisan_id`, `created_at`) VALUES
('conv-061', 'req-072', 'u-client-048', 'u-art-029', '2026-11-16 00:46:00'),
('conv-062', 'req-073', 'u-client-057', 'u-art-034', '2026-11-30 15:25:00'),
('conv-063', 'req-074', 'u-client-005', 'u-art-imane', '2026-10-31 23:05:00'),
('conv-064', NULL, 'u-client-012', 'u-art-amina', '2026-10-13 23:10:00'),
('conv-065', 'req-076', 'u-client-019', 'u-art-022', '2026-11-25 02:33:00'),
('conv-066', 'req-077', 'u-client-026', 'u-art-023', '2026-11-28 13:47:00'),
('conv-067', 'req-078', 'u-client-033', 'u-art-019', '2026-11-16 12:05:00'),
('conv-068', NULL, 'u-client-040', 'u-art-016', '2026-11-16 06:35:00'),
('conv-069', 'req-080', 'u-client-047', 'u-art-026', '2026-11-23 11:48:00'),
('conv-070', 'req-081', 'u-client-054', 'u-art-027', '2026-10-12 06:36:00'),
('conv-071', 'req-082', 'u-client-004', 'u-art-017', '2026-12-04 11:05:00'),
('conv-072', NULL, 'u-client-011', 'u-art-018', '2026-11-18 17:31:00'),
('conv-073', 'req-084', 'u-client-018', 'u-art-mehdi', '2026-10-17 00:03:00'),
('conv-074', 'req-085', 'u-client-025', 'u-art-033', '2026-11-25 18:19:00'),
('conv-075', 'req-086', 'u-client-032', 'u-art-032', '2026-11-09 19:37:00'),
('conv-076', 'req-peinture-salon', 'u-client-sarah', 'u-art-youssef', '2026-12-06 12:00:00'),
('conv-077', NULL, 'u-client-sarah', 'u-art-fatima', '2026-12-06 12:00:00'),
('conv-078', NULL, 'u-client-001', 'u-art-ahmed', '2026-12-06 12:00:00'),
('conv-079', NULL, 'u-client-002', 'u-art-ahmed', '2026-12-06 12:00:00'),
('conv-080', NULL, 'u-client-003', 'u-art-ahmed', '2026-12-06 12:00:00');

-- 15. MESSAGES (message)
INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-extra-sa-1', 'conv-sarah-ahmed', 'u-art-ahmed', 'Voici la facture détaillée en pièce jointe.', 'facture_D4587.pdf', '2026-12-08 06:00:00', NULL),
('msg-extra-sa-2', 'conv-sarah-ahmed', 'u-art-ahmed', '', 'photo_reparation.jpg', '2026-12-08 09:00:00', NULL),
('msg-001-01', 'conv-001', 'u-client-sarah', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-29 22:52:00', '2026-11-29 23:02:00'),
('msg-001-02', 'conv-001', 'u-art-031', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-30 00:52:00', '2026-11-30 01:02:00'),
('msg-001-03', 'conv-001', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4593).', NULL, '2026-11-30 03:52:00', NULL),
('msg-001-04', 'conv-001', 'u-art-031', 'Message de suivi #4 concernant l\'intervention (D-4593).', NULL, '2026-11-30 07:52:00', NULL),
('msg-002-01', 'conv-002', 'u-client-sarah', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-10-12 01:43:00', '2026-10-12 01:53:00'),
('msg-002-02', 'conv-002', 'u-art-rachid', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-12 03:43:00', '2026-10-12 03:53:00'),
('msg-002-03', 'conv-002', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4594).', NULL, '2026-10-12 06:43:00', '2026-10-12 06:53:00'),
('msg-002-04', 'conv-002', 'u-art-rachid', 'Message de suivi #4 concernant l\'intervention (D-4594).', NULL, '2026-10-12 10:43:00', NULL),
('msg-002-05', 'conv-002', 'u-client-sarah', 'Message de suivi #5 concernant l\'intervention (D-4594).', NULL, '2026-10-12 15:43:00', NULL),
('msg-003-01', 'conv-003', 'u-client-sarah', 'Je vous envoie les photos du problème en pièce jointe.', 'photo_probleme.jpg', '2026-12-01 12:05:00', '2026-12-01 12:15:00'),
('msg-003-02', 'conv-003', 'u-multi-1', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-12-01 14:05:00', '2026-12-01 14:15:00'),
('msg-003-03', 'conv-003', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4595).', NULL, '2026-12-01 17:05:00', '2026-12-01 17:15:00'),
('msg-003-04', 'conv-003', 'u-multi-1', 'Message de suivi #4 concernant l\'intervention (D-4595).', NULL, '2026-12-01 21:05:00', '2026-12-01 21:15:00'),
('msg-003-05', 'conv-003', 'u-client-sarah', 'Message de suivi #5 concernant l\'intervention (D-4595).', NULL, '2026-12-02 02:05:00', NULL),
('msg-003-06', 'conv-003', 'u-multi-1', 'Message de suivi #6 concernant l\'intervention (D-4595).', NULL, '2026-12-02 08:05:00', NULL),
('msg-004-01', 'conv-004', 'u-client-sarah', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-11-03 03:08:00', '2026-11-03 03:18:00'),
('msg-004-02', 'conv-004', 'u-art-022', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-03 05:08:00', '2026-11-03 05:18:00'),
('msg-004-03', 'conv-004', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4596).', NULL, '2026-11-03 08:08:00', '2026-11-03 08:18:00'),
('msg-004-04', 'conv-004', 'u-art-022', 'Message de suivi #4 concernant l\'intervention (D-4596).', NULL, '2026-11-03 12:08:00', '2026-11-03 12:18:00'),
('msg-004-05', 'conv-004', 'u-client-sarah', 'Message de suivi #5 concernant l\'intervention (D-4596).', NULL, '2026-11-03 17:08:00', '2026-11-03 17:18:00'),
('msg-004-06', 'conv-004', 'u-art-022', 'Message de suivi #6 concernant l\'intervention (D-4596).', NULL, '2026-11-03 23:08:00', NULL),
('msg-004-07', 'conv-004', 'u-client-sarah', 'Message de suivi #7 concernant l\'intervention (D-4596).', NULL, '2026-11-04 06:08:00', NULL),
('msg-005-01', 'conv-005', 'u-client-sarah', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-17 23:39:00', '2026-11-17 23:49:00'),
('msg-005-02', 'conv-005', 'u-art-017', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-18 01:39:00', '2026-11-18 01:49:00'),
('msg-005-03', 'conv-005', 'u-client-sarah', '', 'devis_conv-005.pdf', '2026-11-18 04:39:00', '2026-11-18 04:49:00'),
('msg-006-01', 'conv-006', 'u-client-sarah', 'Merci beaucoup pour la rapidité d\'intervention !', 'photo_probleme.jpg', '2026-11-16 23:28:00', '2026-11-16 23:38:00'),
('msg-006-02', 'conv-006', 'u-art-018', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-17 01:28:00', '2026-11-17 01:38:00'),
('msg-006-03', 'conv-006', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4598).', NULL, '2026-11-17 04:28:00', NULL),
('msg-006-04', 'conv-006', 'u-art-018', 'Message de suivi #4 concernant l\'intervention (D-4598).', NULL, '2026-11-17 08:28:00', NULL),
('msg-007-01', 'conv-007', 'u-client-sarah', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-10-13 01:23:00', '2026-10-13 01:33:00'),
('msg-007-02', 'conv-007', 'u-art-032', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-10-13 03:23:00', '2026-10-13 03:33:00'),
('msg-007-03', 'conv-007', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4601).', NULL, '2026-10-13 06:23:00', '2026-10-13 06:33:00'),
('msg-007-04', 'conv-007', 'u-art-032', 'Message de suivi #4 concernant l\'intervention (D-4601).', NULL, '2026-10-13 10:23:00', NULL),
('msg-007-05', 'conv-007', 'u-client-sarah', 'Message de suivi #5 concernant l\'intervention (D-4601).', NULL, '2026-10-13 15:23:00', NULL),
('msg-008-01', 'conv-008', 'u-client-sarah', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-11-24 21:46:00', '2026-11-24 21:56:00'),
('msg-008-02', 'conv-008', 'u-art-said', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-24 23:46:00', '2026-11-24 23:56:00'),
('msg-008-03', 'conv-008', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4602).', NULL, '2026-11-25 02:46:00', '2026-11-25 02:56:00'),
('msg-008-04', 'conv-008', 'u-art-said', 'Message de suivi #4 concernant l\'intervention (D-4602).', NULL, '2026-11-25 06:46:00', '2026-11-25 06:56:00'),
('msg-008-05', 'conv-008', 'u-client-sarah', 'Message de suivi #5 concernant l\'intervention (D-4602).', NULL, '2026-11-25 11:46:00', NULL),
('msg-008-06', 'conv-008', 'u-art-said', 'Message de suivi #6 concernant l\'intervention (D-4602).', NULL, '2026-11-25 17:46:00', NULL),
('msg-009-01', 'conv-009', 'u-client-sarah', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', 'photo_probleme.jpg', '2026-10-21 03:45:00', '2026-10-21 03:55:00'),
('msg-009-02', 'conv-009', 'u-art-imane', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-10-21 05:45:00', '2026-10-21 05:55:00'),
('msg-009-03', 'conv-009', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4603).', NULL, '2026-10-21 08:45:00', '2026-10-21 08:55:00'),
('msg-009-04', 'conv-009', 'u-art-imane', 'Message de suivi #4 concernant l\'intervention (D-4603).', NULL, '2026-10-21 12:45:00', '2026-10-21 12:55:00'),
('msg-009-05', 'conv-009', 'u-client-sarah', 'Message de suivi #5 concernant l\'intervention (D-4603).', NULL, '2026-10-21 17:45:00', '2026-10-21 17:55:00'),
('msg-009-06', 'conv-009', 'u-art-imane', 'Message de suivi #6 concernant l\'intervention (D-4603).', NULL, '2026-10-21 23:45:00', NULL),
('msg-009-07', 'conv-009', 'u-client-sarah', 'Message de suivi #7 concernant l\'intervention (D-4603).', NULL, '2026-10-22 06:45:00', NULL),
('msg-010-01', 'conv-010', 'u-client-sarah', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-12-04 07:57:00', '2026-12-04 08:07:00');

INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-010-02', 'conv-010', 'u-art-amina', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-12-04 09:57:00', '2026-12-04 10:07:00'),
('msg-010-03', 'conv-010', 'u-client-sarah', '', 'devis_conv-010.pdf', '2026-12-04 12:57:00', '2026-12-04 13:07:00'),
('msg-011-01', 'conv-011', 'u-client-sarah', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-10-10 03:25:00', '2026-10-10 03:35:00'),
('msg-011-02', 'conv-011', 'u-art-028', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-10-10 05:25:00', '2026-10-10 05:35:00'),
('msg-011-03', 'conv-011', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4607).', NULL, '2026-10-10 08:25:00', NULL),
('msg-011-04', 'conv-011', 'u-art-028', 'Message de suivi #4 concernant l\'intervention (D-4607).', NULL, '2026-10-10 12:25:00', NULL),
('msg-012-01', 'conv-012', 'u-client-047', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', 'photo_probleme.jpg', '2026-11-24 22:38:00', '2026-11-24 22:48:00'),
('msg-012-02', 'conv-012', 'u-art-018', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-25 00:38:00', '2026-11-25 00:48:00'),
('msg-012-03', 'conv-012', 'u-client-047', 'Message de suivi #3 concernant l\'intervention (D-4613).', NULL, '2026-11-25 03:38:00', '2026-11-25 03:48:00'),
('msg-012-04', 'conv-012', 'u-art-018', 'Message de suivi #4 concernant l\'intervention (D-4613).', NULL, '2026-11-25 07:38:00', NULL),
('msg-012-05', 'conv-012', 'u-client-047', 'Message de suivi #5 concernant l\'intervention (D-4613).', NULL, '2026-11-25 12:38:00', NULL),
('msg-013-01', 'conv-013', 'u-client-054', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-12-02 08:26:00', '2026-12-02 08:36:00'),
('msg-013-02', 'conv-013', 'u-art-ahmed', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-12-02 10:26:00', '2026-12-02 10:36:00'),
('msg-013-03', 'conv-013', 'u-client-054', 'Message de suivi #3 concernant l\'intervention (D-4614).', NULL, '2026-12-02 13:26:00', '2026-12-02 13:36:00'),
('msg-013-04', 'conv-013', 'u-art-ahmed', 'Message de suivi #4 concernant l\'intervention (D-4614).', NULL, '2026-12-02 17:26:00', '2026-12-02 17:36:00'),
('msg-013-05', 'conv-013', 'u-client-054', 'Message de suivi #5 concernant l\'intervention (D-4614).', NULL, '2026-12-02 22:26:00', NULL),
('msg-013-06', 'conv-013', 'u-art-ahmed', 'Message de suivi #6 concernant l\'intervention (D-4614).', NULL, '2026-12-03 04:26:00', NULL),
('msg-014-01', 'conv-014', 'u-client-004', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-11-03 04:06:00', '2026-11-03 04:16:00'),
('msg-014-02', 'conv-014', 'u-art-012', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-03 06:06:00', '2026-11-03 06:16:00'),
('msg-014-03', 'conv-014', 'u-client-004', 'Message de suivi #3 concernant l\'intervention (D-4615).', NULL, '2026-11-03 09:06:00', '2026-11-03 09:16:00'),
('msg-014-04', 'conv-014', 'u-art-012', 'Message de suivi #4 concernant l\'intervention (D-4615).', NULL, '2026-11-03 13:06:00', '2026-11-03 13:16:00'),
('msg-014-05', 'conv-014', 'u-client-004', 'Message de suivi #5 concernant l\'intervention (D-4615).', NULL, '2026-11-03 18:06:00', '2026-11-03 18:16:00'),
('msg-014-06', 'conv-014', 'u-art-012', 'Message de suivi #6 concernant l\'intervention (D-4615).', NULL, '2026-11-04 00:06:00', NULL),
('msg-014-07', 'conv-014', 'u-client-004', 'Message de suivi #7 concernant l\'intervention (D-4615).', NULL, '2026-11-04 07:06:00', NULL),
('msg-015-01', 'conv-015', 'u-client-011', 'Je vous envoie les photos du problème en pièce jointe.', 'photo_probleme.jpg', '2026-11-30 15:05:00', '2026-11-30 15:15:00'),
('msg-015-02', 'conv-015', 'u-art-013', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-30 17:05:00', '2026-11-30 17:15:00'),
('msg-015-03', 'conv-015', 'u-client-011', '', 'devis_conv-015.pdf', '2026-11-30 20:05:00', '2026-11-30 20:15:00'),
('msg-016-01', 'conv-016', 'u-client-018', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-30 20:25:00', '2026-10-30 20:35:00'),
('msg-016-02', 'conv-016', 'u-art-036', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-30 22:25:00', '2026-10-30 22:35:00'),
('msg-016-03', 'conv-016', 'u-client-018', 'Message de suivi #3 concernant l\'intervention (D-4617).', NULL, '2026-10-31 01:25:00', NULL),
('msg-016-04', 'conv-016', 'u-art-036', 'Message de suivi #4 concernant l\'intervention (D-4617).', NULL, '2026-10-31 05:25:00', NULL),
('msg-017-01', 'conv-017', 'u-client-025', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-12 07:29:00', '2026-11-12 07:39:00'),
('msg-017-02', 'conv-017', 'u-art-ahmed', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-12 09:29:00', '2026-11-12 09:39:00'),
('msg-017-03', 'conv-017', 'u-client-025', 'Message de suivi #3 concernant l\'intervention (D-4618).', NULL, '2026-11-12 12:29:00', '2026-11-12 12:39:00'),
('msg-017-04', 'conv-017', 'u-art-ahmed', 'Message de suivi #4 concernant l\'intervention (D-4618).', NULL, '2026-11-12 16:29:00', NULL),
('msg-017-05', 'conv-017', 'u-client-025', 'Message de suivi #5 concernant l\'intervention (D-4618).', NULL, '2026-11-12 21:29:00', NULL),
('msg-018-01', 'conv-018', 'u-client-032', 'Merci beaucoup pour la rapidité d\'intervention !', 'photo_probleme.jpg', '2026-10-29 13:34:00', '2026-10-29 13:44:00'),
('msg-018-02', 'conv-018', 'u-art-imane', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-29 15:34:00', '2026-10-29 15:44:00'),
('msg-018-03', 'conv-018', 'u-client-032', 'Message de suivi #3 concernant l\'intervention (D-4619).', NULL, '2026-10-29 18:34:00', '2026-10-29 18:44:00'),
('msg-018-04', 'conv-018', 'u-art-imane', 'Message de suivi #4 concernant l\'intervention (D-4619).', NULL, '2026-10-29 22:34:00', '2026-10-29 22:44:00'),
('msg-018-05', 'conv-018', 'u-client-032', 'Message de suivi #5 concernant l\'intervention (D-4619).', NULL, '2026-10-30 03:34:00', NULL),
('msg-018-06', 'conv-018', 'u-art-imane', 'Message de suivi #6 concernant l\'intervention (D-4619).', NULL, '2026-10-30 09:34:00', NULL),
('msg-019-01', 'conv-019', 'u-client-039', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-10-20 20:57:00', '2026-10-20 21:07:00'),
('msg-019-02', 'conv-019', 'u-art-amina', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-10-20 22:57:00', '2026-10-20 23:07:00'),
('msg-019-03', 'conv-019', 'u-client-039', 'Message de suivi #3 concernant l\'intervention (D-4620).', NULL, '2026-10-21 01:57:00', '2026-10-21 02:07:00'),
('msg-019-04', 'conv-019', 'u-art-amina', 'Message de suivi #4 concernant l\'intervention (D-4620).', NULL, '2026-10-21 05:57:00', '2026-10-21 06:07:00'),
('msg-019-05', 'conv-019', 'u-client-039', 'Message de suivi #5 concernant l\'intervention (D-4620).', NULL, '2026-10-21 10:57:00', '2026-10-21 11:07:00'),
('msg-019-06', 'conv-019', 'u-art-amina', 'Message de suivi #6 concernant l\'intervention (D-4620).', NULL, '2026-10-21 16:57:00', NULL),
('msg-019-07', 'conv-019', 'u-client-039', 'Message de suivi #7 concernant l\'intervention (D-4620).', NULL, '2026-10-21 23:57:00', NULL),
('msg-020-01', 'conv-020', 'u-client-046', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-10 00:25:00', '2026-10-10 00:35:00');

INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-020-02', 'conv-020', 'u-art-ahmed', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-10 02:25:00', '2026-10-10 02:35:00'),
('msg-020-03', 'conv-020', 'u-client-046', '', 'devis_conv-020.pdf', '2026-10-10 05:25:00', '2026-10-10 05:35:00'),
('msg-021-01', 'conv-021', 'u-client-053', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', 'photo_probleme.jpg', '2026-11-04 03:15:00', '2026-11-04 03:25:00'),
('msg-021-02', 'conv-021', 'u-art-019', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-04 05:15:00', '2026-11-04 05:25:00'),
('msg-021-03', 'conv-021', 'u-client-053', 'Message de suivi #3 concernant l\'intervention (D-4622).', NULL, '2026-11-04 08:15:00', NULL),
('msg-021-04', 'conv-021', 'u-art-019', 'Message de suivi #4 concernant l\'intervention (D-4622).', NULL, '2026-11-04 12:15:00', NULL),
('msg-022-01', 'conv-022', 'u-client-003', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-11-19 00:33:00', '2026-11-19 00:43:00'),
('msg-022-02', 'conv-022', 'u-art-020', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-19 02:33:00', '2026-11-19 02:43:00'),
('msg-022-03', 'conv-022', 'u-client-003', 'Message de suivi #3 concernant l\'intervention (D-4623).', NULL, '2026-11-19 05:33:00', '2026-11-19 05:43:00'),
('msg-022-04', 'conv-022', 'u-art-020', 'Message de suivi #4 concernant l\'intervention (D-4623).', NULL, '2026-11-19 09:33:00', NULL),
('msg-022-05', 'conv-022', 'u-client-003', 'Message de suivi #5 concernant l\'intervention (D-4623).', NULL, '2026-11-19 14:33:00', NULL),
('msg-023-01', 'conv-023', 'u-client-010', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-11-25 17:48:00', '2026-11-25 17:58:00'),
('msg-023-02', 'conv-023', 'u-art-rachid', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-25 19:48:00', '2026-11-25 19:58:00'),
('msg-023-03', 'conv-023', 'u-client-010', 'Message de suivi #3 concernant l\'intervention (D-4624).', NULL, '2026-11-25 22:48:00', '2026-11-25 22:58:00'),
('msg-023-04', 'conv-023', 'u-art-rachid', 'Message de suivi #4 concernant l\'intervention (D-4624).', NULL, '2026-11-26 02:48:00', '2026-11-26 02:58:00'),
('msg-023-05', 'conv-023', 'u-client-010', 'Message de suivi #5 concernant l\'intervention (D-4624).', NULL, '2026-11-26 07:48:00', NULL),
('msg-023-06', 'conv-023', 'u-art-rachid', 'Message de suivi #6 concernant l\'intervention (D-4624).', NULL, '2026-11-26 13:48:00', NULL),
('msg-024-01', 'conv-024', 'u-client-017', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', 'photo_probleme.jpg', '2026-11-24 14:23:00', '2026-11-24 14:33:00'),
('msg-024-02', 'conv-024', 'u-art-ahmed', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-24 16:23:00', '2026-11-24 16:33:00'),
('msg-024-03', 'conv-024', 'u-client-017', 'Message de suivi #3 concernant l\'intervention (D-4625).', NULL, '2026-11-24 19:23:00', '2026-11-24 19:33:00'),
('msg-024-04', 'conv-024', 'u-art-ahmed', 'Message de suivi #4 concernant l\'intervention (D-4625).', NULL, '2026-11-24 23:23:00', '2026-11-24 23:33:00'),
('msg-024-05', 'conv-024', 'u-client-017', 'Message de suivi #5 concernant l\'intervention (D-4625).', NULL, '2026-11-25 04:23:00', '2026-11-25 04:33:00'),
('msg-024-06', 'conv-024', 'u-art-ahmed', 'Message de suivi #6 concernant l\'intervention (D-4625).', NULL, '2026-11-25 10:23:00', NULL),
('msg-024-07', 'conv-024', 'u-client-017', 'Message de suivi #7 concernant l\'intervention (D-4625).', NULL, '2026-11-25 17:23:00', NULL),
('msg-025-01', 'conv-025', 'u-client-024', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-18 11:09:00', '2026-11-18 11:19:00'),
('msg-025-02', 'conv-025', 'u-art-023', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-18 13:09:00', '2026-11-18 13:19:00'),
('msg-025-03', 'conv-025', 'u-client-024', '', 'devis_conv-025.pdf', '2026-11-18 16:09:00', '2026-11-18 16:19:00'),
('msg-026-01', 'conv-026', 'u-client-031', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-10-13 23:06:00', '2026-10-13 23:16:00'),
('msg-026-02', 'conv-026', 'u-art-024', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-14 01:06:00', '2026-10-14 01:16:00'),
('msg-026-03', 'conv-026', 'u-client-031', 'Message de suivi #3 concernant l\'intervention (D-4627).', NULL, '2026-10-14 04:06:00', NULL),
('msg-026-04', 'conv-026', 'u-art-024', 'Message de suivi #4 concernant l\'intervention (D-4627).', NULL, '2026-10-14 08:06:00', NULL),
('msg-027-01', 'conv-027', 'u-client-038', 'Je vous envoie les photos du problème en pièce jointe.', 'photo_probleme.jpg', '2026-11-15 10:15:00', '2026-11-15 10:25:00'),
('msg-027-02', 'conv-027', 'u-art-018', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-15 12:15:00', '2026-11-15 12:25:00'),
('msg-027-03', 'conv-027', 'u-client-038', 'Message de suivi #3 concernant l\'intervention (D-4628).', NULL, '2026-11-15 15:15:00', '2026-11-15 15:25:00'),
('msg-027-04', 'conv-027', 'u-art-018', 'Message de suivi #4 concernant l\'intervention (D-4628).', NULL, '2026-11-15 19:15:00', NULL),
('msg-027-05', 'conv-027', 'u-client-038', 'Message de suivi #5 concernant l\'intervention (D-4628).', NULL, '2026-11-16 00:15:00', NULL),
('msg-028-01', 'conv-028', 'u-client-045', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-13 16:27:00', '2026-10-13 16:37:00'),
('msg-028-02', 'conv-028', 'u-art-mehdi', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-13 18:27:00', '2026-10-13 18:37:00'),
('msg-028-03', 'conv-028', 'u-client-045', 'Message de suivi #3 concernant l\'intervention (D-4629).', NULL, '2026-10-13 21:27:00', '2026-10-13 21:37:00'),
('msg-028-04', 'conv-028', 'u-art-mehdi', 'Message de suivi #4 concernant l\'intervention (D-4629).', NULL, '2026-10-14 01:27:00', '2026-10-14 01:37:00'),
('msg-028-05', 'conv-028', 'u-client-045', 'Message de suivi #5 concernant l\'intervention (D-4629).', NULL, '2026-10-14 06:27:00', NULL),
('msg-028-06', 'conv-028', 'u-art-mehdi', 'Message de suivi #6 concernant l\'intervention (D-4629).', NULL, '2026-10-14 12:27:00', NULL),
('msg-029-01', 'conv-029', 'u-client-052', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-20 00:13:00', '2026-11-20 00:23:00'),
('msg-029-02', 'conv-029', 'u-art-033', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-20 02:13:00', '2026-11-20 02:23:00'),
('msg-029-03', 'conv-029', 'u-client-052', 'Message de suivi #3 concernant l\'intervention (D-4630).', NULL, '2026-11-20 05:13:00', '2026-11-20 05:23:00'),
('msg-029-04', 'conv-029', 'u-art-033', 'Message de suivi #4 concernant l\'intervention (D-4630).', NULL, '2026-11-20 09:13:00', '2026-11-20 09:23:00'),
('msg-029-05', 'conv-029', 'u-client-052', 'Message de suivi #5 concernant l\'intervention (D-4630).', NULL, '2026-11-20 14:13:00', '2026-11-20 14:23:00'),
('msg-029-06', 'conv-029', 'u-art-033', 'Message de suivi #6 concernant l\'intervention (D-4630).', NULL, '2026-11-20 20:13:00', NULL),
('msg-029-07', 'conv-029', 'u-client-052', 'Message de suivi #7 concernant l\'intervention (D-4630).', NULL, '2026-11-21 03:13:00', NULL),
('msg-030-01', 'conv-030', 'u-client-002', 'Merci beaucoup pour la rapidité d\'intervention !', 'photo_probleme.jpg', '2026-11-05 17:45:00', '2026-11-05 17:55:00');

INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-030-02', 'conv-030', 'u-art-032', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-05 19:45:00', '2026-11-05 19:55:00'),
('msg-030-03', 'conv-030', 'u-client-002', '', 'devis_conv-030.pdf', '2026-11-05 22:45:00', '2026-11-05 22:55:00'),
('msg-031-01', 'conv-031', 'u-client-009', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-10-16 03:52:00', '2026-10-16 04:02:00'),
('msg-031-02', 'conv-031', 'u-art-029', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-10-16 05:52:00', '2026-10-16 06:02:00'),
('msg-031-03', 'conv-031', 'u-client-009', 'Message de suivi #3 concernant l\'intervention (D-4632).', NULL, '2026-10-16 08:52:00', NULL),
('msg-031-04', 'conv-031', 'u-art-029', 'Message de suivi #4 concernant l\'intervention (D-4632).', NULL, '2026-10-16 12:52:00', NULL),
('msg-032-01', 'conv-032', 'u-client-016', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-20 21:10:00', '2026-10-20 21:20:00'),
('msg-032-02', 'conv-032', 'u-art-030', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-20 23:10:00', '2026-10-20 23:20:00'),
('msg-032-03', 'conv-032', 'u-client-016', 'Message de suivi #3 concernant l\'intervention (D-4633).', NULL, '2026-10-21 02:10:00', '2026-10-21 02:20:00'),
('msg-032-04', 'conv-032', 'u-art-030', 'Message de suivi #4 concernant l\'intervention (D-4633).', NULL, '2026-10-21 06:10:00', NULL),
('msg-032-05', 'conv-032', 'u-client-016', 'Message de suivi #5 concernant l\'intervention (D-4633).', NULL, '2026-10-21 11:10:00', NULL),
('msg-033-01', 'conv-033', 'u-client-023', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', 'photo_probleme.jpg', '2026-10-18 07:34:00', '2026-10-18 07:44:00'),
('msg-033-02', 'conv-033', 'u-art-031', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-10-18 09:34:00', '2026-10-18 09:44:00'),
('msg-033-03', 'conv-033', 'u-client-023', 'Message de suivi #3 concernant l\'intervention (D-4634).', NULL, '2026-10-18 12:34:00', '2026-10-18 12:44:00'),
('msg-033-04', 'conv-033', 'u-art-031', 'Message de suivi #4 concernant l\'intervention (D-4634).', NULL, '2026-10-18 16:34:00', '2026-10-18 16:44:00'),
('msg-033-05', 'conv-033', 'u-client-023', 'Message de suivi #5 concernant l\'intervention (D-4634).', NULL, '2026-10-18 21:34:00', NULL),
('msg-033-06', 'conv-033', 'u-art-031', 'Message de suivi #6 concernant l\'intervention (D-4634).', NULL, '2026-10-19 03:34:00', NULL),
('msg-034-01', 'conv-034', 'u-client-030', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-10-20 01:22:00', '2026-10-20 01:32:00'),
('msg-034-02', 'conv-034', 'u-art-amina', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-20 03:22:00', '2026-10-20 03:32:00'),
('msg-034-03', 'conv-034', 'u-client-030', 'Message de suivi #3 concernant l\'intervention (D-4635).', NULL, '2026-10-20 06:22:00', '2026-10-20 06:32:00'),
('msg-034-04', 'conv-034', 'u-art-amina', 'Message de suivi #4 concernant l\'intervention (D-4635).', NULL, '2026-10-20 10:22:00', '2026-10-20 10:32:00'),
('msg-034-05', 'conv-034', 'u-client-030', 'Message de suivi #5 concernant l\'intervention (D-4635).', NULL, '2026-10-20 15:22:00', '2026-10-20 15:32:00'),
('msg-034-06', 'conv-034', 'u-art-amina', 'Message de suivi #6 concernant l\'intervention (D-4635).', NULL, '2026-10-20 21:22:00', NULL),
('msg-034-07', 'conv-034', 'u-client-030', 'Message de suivi #7 concernant l\'intervention (D-4635).', NULL, '2026-10-21 04:22:00', NULL),
('msg-035-01', 'conv-035', 'u-client-037', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-11-15 22:21:00', '2026-11-15 22:31:00'),
('msg-035-02', 'conv-035', 'u-art-ahmed', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-16 00:21:00', '2026-11-16 00:31:00'),
('msg-035-03', 'conv-035', 'u-client-037', '', 'devis_conv-035.pdf', '2026-11-16 03:21:00', '2026-11-16 03:31:00'),
('msg-036-01', 'conv-036', 'u-client-044', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', 'photo_probleme.jpg', '2026-10-18 04:09:00', '2026-10-18 04:19:00'),
('msg-036-02', 'conv-036', 'u-art-034', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-18 06:09:00', '2026-10-18 06:19:00'),
('msg-036-03', 'conv-036', 'u-client-044', 'Message de suivi #3 concernant l\'intervention (D-4637).', NULL, '2026-10-18 09:09:00', NULL),
('msg-036-04', 'conv-036', 'u-art-034', 'Message de suivi #4 concernant l\'intervention (D-4637).', NULL, '2026-10-18 13:09:00', NULL),
('msg-037-01', 'conv-037', 'u-client-051', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-10-16 00:18:00', '2026-10-16 00:28:00'),
('msg-037-02', 'conv-037', 'u-art-035', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-10-16 02:18:00', '2026-10-16 02:28:00'),
('msg-037-03', 'conv-037', 'u-client-051', 'Message de suivi #3 concernant l\'intervention (D-4638).', NULL, '2026-10-16 05:18:00', '2026-10-16 05:28:00'),
('msg-037-04', 'conv-037', 'u-art-035', 'Message de suivi #4 concernant l\'intervention (D-4638).', NULL, '2026-10-16 09:18:00', NULL),
('msg-037-05', 'conv-037', 'u-client-051', 'Message de suivi #5 concernant l\'intervention (D-4638).', NULL, '2026-10-16 14:18:00', NULL),
('msg-038-01', 'conv-038', 'u-client-001', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-10-30 05:08:00', '2026-10-30 05:18:00'),
('msg-038-02', 'conv-038', 'u-art-016', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-30 07:08:00', '2026-10-30 07:18:00'),
('msg-038-03', 'conv-038', 'u-client-001', 'Message de suivi #3 concernant l\'intervention (D-4639).', NULL, '2026-10-30 10:08:00', '2026-10-30 10:18:00'),
('msg-038-04', 'conv-038', 'u-art-016', 'Message de suivi #4 concernant l\'intervention (D-4639).', NULL, '2026-10-30 14:08:00', '2026-10-30 14:18:00'),
('msg-038-05', 'conv-038', 'u-client-001', 'Message de suivi #5 concernant l\'intervention (D-4639).', NULL, '2026-10-30 19:08:00', NULL),
('msg-038-06', 'conv-038', 'u-art-016', 'Message de suivi #6 concernant l\'intervention (D-4639).', NULL, '2026-10-31 01:08:00', NULL),
('msg-039-01', 'conv-039', 'u-client-008', 'Je vous envoie les photos du problème en pièce jointe.', 'photo_probleme.jpg', '2026-11-28 01:53:00', '2026-11-28 02:03:00'),
('msg-039-02', 'conv-039', 'u-art-023', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-28 03:53:00', '2026-11-28 04:03:00'),
('msg-039-03', 'conv-039', 'u-client-008', 'Message de suivi #3 concernant l\'intervention (D-4640).', NULL, '2026-11-28 06:53:00', '2026-11-28 07:03:00'),
('msg-039-04', 'conv-039', 'u-art-023', 'Message de suivi #4 concernant l\'intervention (D-4640).', NULL, '2026-11-28 10:53:00', '2026-11-28 11:03:00'),
('msg-039-05', 'conv-039', 'u-client-008', 'Message de suivi #5 concernant l\'intervention (D-4640).', NULL, '2026-11-28 15:53:00', '2026-11-28 16:03:00'),
('msg-039-06', 'conv-039', 'u-art-023', 'Message de suivi #6 concernant l\'intervention (D-4640).', NULL, '2026-11-28 21:53:00', NULL),
('msg-039-07', 'conv-039', 'u-client-008', 'Message de suivi #7 concernant l\'intervention (D-4640).', NULL, '2026-11-29 04:53:00', NULL),
('msg-040-01', 'conv-040', 'u-client-015', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-10 00:39:00', '2026-10-10 00:49:00');

INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-040-02', 'conv-040', 'u-art-026', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-10 02:39:00', '2026-10-10 02:49:00'),
('msg-040-03', 'conv-040', 'u-client-015', '', 'devis_conv-040.pdf', '2026-10-10 05:39:00', '2026-10-10 05:49:00'),
('msg-041-01', 'conv-041', 'u-client-022', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-10-16 14:23:00', '2026-10-16 14:33:00'),
('msg-041-02', 'conv-041', 'u-art-017', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-10-16 16:23:00', '2026-10-16 16:33:00'),
('msg-041-03', 'conv-041', 'u-client-022', 'Message de suivi #3 concernant l\'intervention (D-4642).', NULL, '2026-10-16 19:23:00', NULL),
('msg-041-04', 'conv-041', 'u-art-017', 'Message de suivi #4 concernant l\'intervention (D-4642).', NULL, '2026-10-16 23:23:00', NULL),
('msg-042-01', 'conv-042', 'u-client-029', 'Merci beaucoup pour la rapidité d\'intervention !', 'photo_probleme.jpg', '2026-11-12 16:24:00', '2026-11-12 16:34:00'),
('msg-042-02', 'conv-042', 'u-art-018', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-12 18:24:00', '2026-11-12 18:34:00'),
('msg-042-03', 'conv-042', 'u-client-029', 'Message de suivi #3 concernant l\'intervention (D-4643).', NULL, '2026-11-12 21:24:00', '2026-11-12 21:34:00'),
('msg-042-04', 'conv-042', 'u-art-018', 'Message de suivi #4 concernant l\'intervention (D-4643).', NULL, '2026-11-13 01:24:00', NULL),
('msg-042-05', 'conv-042', 'u-client-029', 'Message de suivi #5 concernant l\'intervention (D-4643).', NULL, '2026-11-13 06:24:00', NULL),
('msg-043-01', 'conv-043', 'u-client-036', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-10-21 16:01:00', '2026-10-21 16:11:00'),
('msg-043-02', 'conv-043', 'u-art-fatima', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-10-21 18:01:00', '2026-10-21 18:11:00'),
('msg-043-03', 'conv-043', 'u-client-036', 'Message de suivi #3 concernant l\'intervention (D-4644).', NULL, '2026-10-21 21:01:00', '2026-10-21 21:11:00'),
('msg-043-04', 'conv-043', 'u-art-fatima', 'Message de suivi #4 concernant l\'intervention (D-4644).', NULL, '2026-10-22 01:01:00', '2026-10-22 01:11:00'),
('msg-043-05', 'conv-043', 'u-client-036', 'Message de suivi #5 concernant l\'intervention (D-4644).', NULL, '2026-10-22 06:01:00', NULL),
('msg-043-06', 'conv-043', 'u-art-fatima', 'Message de suivi #6 concernant l\'intervention (D-4644).', NULL, '2026-10-22 12:01:00', NULL),
('msg-044-01', 'conv-044', 'u-client-043', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-31 21:48:00', '2026-10-31 21:58:00'),
('msg-044-02', 'conv-044', 'u-art-youssef', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-31 23:48:00', '2026-10-31 23:58:00'),
('msg-044-03', 'conv-044', 'u-client-043', 'Message de suivi #3 concernant l\'intervention (D-4645).', NULL, '2026-11-01 02:48:00', '2026-11-01 02:58:00'),
('msg-044-04', 'conv-044', 'u-art-youssef', 'Message de suivi #4 concernant l\'intervention (D-4645).', NULL, '2026-11-01 06:48:00', '2026-11-01 06:58:00'),
('msg-044-05', 'conv-044', 'u-client-043', 'Message de suivi #5 concernant l\'intervention (D-4645).', NULL, '2026-11-01 11:48:00', '2026-11-01 11:58:00'),
('msg-044-06', 'conv-044', 'u-art-youssef', 'Message de suivi #6 concernant l\'intervention (D-4645).', NULL, '2026-11-01 17:48:00', NULL),
('msg-044-07', 'conv-044', 'u-client-043', 'Message de suivi #7 concernant l\'intervention (D-4645).', NULL, '2026-11-02 00:48:00', NULL),
('msg-045-01', 'conv-045', 'u-client-050', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', 'photo_probleme.jpg', '2026-10-29 05:54:00', '2026-10-29 06:04:00'),
('msg-045-02', 'conv-045', 'u-art-032', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-10-29 07:54:00', '2026-10-29 08:04:00'),
('msg-045-03', 'conv-045', 'u-client-050', '', 'devis_conv-045.pdf', '2026-10-29 10:54:00', '2026-10-29 11:04:00'),
('msg-046-01', 'conv-046', 'u-client-sarah', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-11-08 00:55:00', '2026-11-08 01:05:00'),
('msg-046-02', 'conv-046', 'u-art-036', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-08 02:55:00', '2026-11-08 03:05:00'),
('msg-046-03', 'conv-046', 'u-client-sarah', 'Message de suivi #3 concernant l\'intervention (D-4647).', NULL, '2026-11-08 05:55:00', NULL),
('msg-046-04', 'conv-046', 'u-art-036', 'Message de suivi #4 concernant l\'intervention (D-4647).', NULL, '2026-11-08 09:55:00', NULL),
('msg-047-01', 'conv-047', 'u-client-007', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-10-23 03:27:00', '2026-10-23 03:37:00'),
('msg-047-02', 'conv-047', 'u-art-nadia', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-10-23 05:27:00', '2026-10-23 05:37:00'),
('msg-047-03', 'conv-047', 'u-client-007', 'Message de suivi #3 concernant l\'intervention (D-4648).', NULL, '2026-10-23 08:27:00', '2026-10-23 08:37:00'),
('msg-047-04', 'conv-047', 'u-art-nadia', 'Message de suivi #4 concernant l\'intervention (D-4648).', NULL, '2026-10-23 12:27:00', NULL),
('msg-047-05', 'conv-047', 'u-client-007', 'Message de suivi #5 concernant l\'intervention (D-4648).', NULL, '2026-10-23 17:27:00', NULL),
('msg-048-01', 'conv-048', 'u-client-014', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', 'photo_probleme.jpg', '2026-11-21 05:51:00', '2026-11-21 06:01:00'),
('msg-048-02', 'conv-048', 'u-art-rachid', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-21 07:51:00', '2026-11-21 08:01:00'),
('msg-048-03', 'conv-048', 'u-client-014', 'Message de suivi #3 concernant l\'intervention (D-4649).', NULL, '2026-11-21 10:51:00', '2026-11-21 11:01:00'),
('msg-048-04', 'conv-048', 'u-art-rachid', 'Message de suivi #4 concernant l\'intervention (D-4649).', NULL, '2026-11-21 14:51:00', '2026-11-21 15:01:00'),
('msg-048-05', 'conv-048', 'u-client-014', 'Message de suivi #5 concernant l\'intervention (D-4649).', NULL, '2026-11-21 19:51:00', NULL),
('msg-048-06', 'conv-048', 'u-art-rachid', 'Message de suivi #6 concernant l\'intervention (D-4649).', NULL, '2026-11-22 01:51:00', NULL),
('msg-049-01', 'conv-049', 'u-client-021', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-28 14:53:00', '2026-11-28 15:03:00'),
('msg-049-02', 'conv-049', 'u-art-amina', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-28 16:53:00', '2026-11-28 17:03:00'),
('msg-049-03', 'conv-049', 'u-client-021', 'Message de suivi #3 concernant l\'intervention (D-4650).', NULL, '2026-11-28 19:53:00', '2026-11-28 20:03:00'),
('msg-049-04', 'conv-049', 'u-art-amina', 'Message de suivi #4 concernant l\'intervention (D-4650).', NULL, '2026-11-28 23:53:00', '2026-11-29 00:03:00'),
('msg-049-05', 'conv-049', 'u-client-021', 'Message de suivi #5 concernant l\'intervention (D-4650).', NULL, '2026-11-29 04:53:00', '2026-11-29 05:03:00'),
('msg-049-06', 'conv-049', 'u-art-amina', 'Message de suivi #6 concernant l\'intervention (D-4650).', NULL, '2026-11-29 10:53:00', NULL),
('msg-049-07', 'conv-049', 'u-client-021', 'Message de suivi #7 concernant l\'intervention (D-4650).', NULL, '2026-11-29 17:53:00', NULL),
('msg-050-01', 'conv-050', 'u-client-028', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-10-15 02:27:00', '2026-10-15 02:37:00');

INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-050-02', 'conv-050', 'u-art-ahmed', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-15 04:27:00', '2026-10-15 04:37:00'),
('msg-050-03', 'conv-050', 'u-client-028', '', 'devis_conv-050.pdf', '2026-10-15 07:27:00', '2026-10-15 07:37:00'),
('msg-051-01', 'conv-051', 'u-client-035', 'Je vous envoie les photos du problème en pièce jointe.', 'photo_probleme.jpg', '2026-10-13 09:58:00', '2026-10-13 10:08:00'),
('msg-051-02', 'conv-051', 'u-art-015', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-10-13 11:58:00', '2026-10-13 12:08:00'),
('msg-051-03', 'conv-051', 'u-client-035', 'Message de suivi #3 concernant l\'intervention (D-4652).', NULL, '2026-10-13 14:58:00', NULL),
('msg-051-04', 'conv-051', 'u-art-015', 'Message de suivi #4 concernant l\'intervention (D-4652).', NULL, '2026-10-13 18:58:00', NULL),
('msg-052-01', 'conv-052', 'u-client-042', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-11-08 14:06:00', '2026-11-08 14:16:00'),
('msg-052-02', 'conv-052', 'u-art-031', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-08 16:06:00', '2026-11-08 16:16:00'),
('msg-052-03', 'conv-052', 'u-client-042', 'Message de suivi #3 concernant l\'intervention (D-4653).', NULL, '2026-11-08 19:06:00', '2026-11-08 19:16:00'),
('msg-052-04', 'conv-052', 'u-art-031', 'Message de suivi #4 concernant l\'intervention (D-4653).', NULL, '2026-11-08 23:06:00', NULL),
('msg-052-05', 'conv-052', 'u-client-042', 'Message de suivi #5 concernant l\'intervention (D-4653).', NULL, '2026-11-09 04:06:00', NULL),
('msg-053-01', 'conv-053', 'u-client-049', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-07 04:36:00', '2026-11-07 04:46:00'),
('msg-053-02', 'conv-053', 'u-art-rachid', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-07 06:36:00', '2026-11-07 06:46:00'),
('msg-053-03', 'conv-053', 'u-client-049', 'Message de suivi #3 concernant l\'intervention (D-4654).', NULL, '2026-11-07 09:36:00', '2026-11-07 09:46:00'),
('msg-053-04', 'conv-053', 'u-art-rachid', 'Message de suivi #4 concernant l\'intervention (D-4654).', NULL, '2026-11-07 13:36:00', '2026-11-07 13:46:00'),
('msg-053-05', 'conv-053', 'u-client-049', 'Message de suivi #5 concernant l\'intervention (D-4654).', NULL, '2026-11-07 18:36:00', NULL),
('msg-053-06', 'conv-053', 'u-art-rachid', 'Message de suivi #6 concernant l\'intervention (D-4654).', NULL, '2026-11-08 00:36:00', NULL),
('msg-054-01', 'conv-054', 'u-client-058', 'Merci beaucoup pour la rapidité d\'intervention !', 'photo_probleme.jpg', '2026-11-30 09:02:00', '2026-11-30 09:12:00'),
('msg-054-02', 'conv-054', 'u-multi-1', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-30 11:02:00', '2026-11-30 11:12:00'),
('msg-054-03', 'conv-054', 'u-client-058', 'Message de suivi #3 concernant l\'intervention (D-4655).', NULL, '2026-11-30 14:02:00', '2026-11-30 14:12:00'),
('msg-054-04', 'conv-054', 'u-multi-1', 'Message de suivi #4 concernant l\'intervention (D-4655).', NULL, '2026-11-30 18:02:00', '2026-11-30 18:12:00'),
('msg-054-05', 'conv-054', 'u-client-058', 'Message de suivi #5 concernant l\'intervention (D-4655).', NULL, '2026-11-30 23:02:00', '2026-11-30 23:12:00'),
('msg-054-06', 'conv-054', 'u-multi-1', 'Message de suivi #6 concernant l\'intervention (D-4655).', NULL, '2026-12-01 05:02:00', NULL),
('msg-054-07', 'conv-054', 'u-client-058', 'Message de suivi #7 concernant l\'intervention (D-4655).', NULL, '2026-12-01 12:02:00', NULL),
('msg-055-01', 'conv-055', 'u-client-006', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-11-15 16:13:00', '2026-11-15 16:23:00'),
('msg-055-02', 'conv-055', 'u-art-012', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-15 18:13:00', '2026-11-15 18:23:00'),
('msg-055-03', 'conv-055', 'u-client-006', '', 'devis_conv-055.pdf', '2026-11-15 21:13:00', '2026-11-15 21:23:00'),
('msg-056-01', 'conv-056', 'u-client-013', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-18 12:06:00', '2026-10-18 12:16:00'),
('msg-056-02', 'conv-056', 'u-art-017', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-18 14:06:00', '2026-10-18 14:16:00'),
('msg-056-03', 'conv-056', 'u-client-013', 'Message de suivi #3 concernant l\'intervention (D-4657).', NULL, '2026-10-18 17:06:00', NULL),
('msg-056-04', 'conv-056', 'u-art-017', 'Message de suivi #4 concernant l\'intervention (D-4657).', NULL, '2026-10-18 21:06:00', NULL),
('msg-057-01', 'conv-057', 'u-client-020', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', 'photo_probleme.jpg', '2026-10-18 10:42:00', '2026-10-18 10:52:00'),
('msg-057-02', 'conv-057', 'u-art-018', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-10-18 12:42:00', '2026-10-18 12:52:00'),
('msg-057-03', 'conv-057', 'u-client-020', 'Message de suivi #3 concernant l\'intervention (D-4658).', NULL, '2026-10-18 15:42:00', '2026-10-18 15:52:00'),
('msg-057-04', 'conv-057', 'u-art-018', 'Message de suivi #4 concernant l\'intervention (D-4658).', NULL, '2026-10-18 19:42:00', NULL),
('msg-057-05', 'conv-057', 'u-client-020', 'Message de suivi #5 concernant l\'intervention (D-4658).', NULL, '2026-10-19 00:42:00', NULL),
('msg-058-01', 'conv-058', 'u-client-027', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-10-10 06:08:00', '2026-10-10 06:18:00'),
('msg-058-02', 'conv-058', 'u-art-015', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-10 08:08:00', '2026-10-10 08:18:00'),
('msg-058-03', 'conv-058', 'u-client-027', 'Message de suivi #3 concernant l\'intervention (D-4659).', NULL, '2026-10-10 11:08:00', '2026-10-10 11:18:00'),
('msg-058-04', 'conv-058', 'u-art-015', 'Message de suivi #4 concernant l\'intervention (D-4659).', NULL, '2026-10-10 15:08:00', '2026-10-10 15:18:00'),
('msg-058-05', 'conv-058', 'u-client-027', 'Message de suivi #5 concernant l\'intervention (D-4659).', NULL, '2026-10-10 20:08:00', NULL),
('msg-058-06', 'conv-058', 'u-art-015', 'Message de suivi #6 concernant l\'intervention (D-4659).', NULL, '2026-10-11 02:08:00', NULL),
('msg-059-01', 'conv-059', 'u-client-034', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-11-29 07:06:00', '2026-11-29 07:16:00'),
('msg-059-02', 'conv-059', 'u-art-016', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-29 09:06:00', '2026-11-29 09:16:00'),
('msg-059-03', 'conv-059', 'u-client-034', 'Message de suivi #3 concernant l\'intervention (D-4660).', NULL, '2026-11-29 12:06:00', '2026-11-29 12:16:00'),
('msg-059-04', 'conv-059', 'u-art-016', 'Message de suivi #4 concernant l\'intervention (D-4660).', NULL, '2026-11-29 16:06:00', '2026-11-29 16:16:00'),
('msg-059-05', 'conv-059', 'u-client-034', 'Message de suivi #5 concernant l\'intervention (D-4660).', NULL, '2026-11-29 21:06:00', '2026-11-29 21:16:00'),
('msg-059-06', 'conv-059', 'u-art-016', 'Message de suivi #6 concernant l\'intervention (D-4660).', NULL, '2026-11-30 03:06:00', NULL),
('msg-059-07', 'conv-059', 'u-client-034', 'Message de suivi #7 concernant l\'intervention (D-4660).', NULL, '2026-11-30 10:06:00', NULL),
('msg-060-01', 'conv-060', 'u-client-041', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', 'photo_probleme.jpg', '2026-11-12 10:45:00', '2026-11-12 10:55:00');

INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-060-02', 'conv-060', 'u-art-032', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-12 12:45:00', '2026-11-12 12:55:00'),
('msg-060-03', 'conv-060', 'u-client-041', '', 'devis_conv-060.pdf', '2026-11-12 15:45:00', '2026-11-12 15:55:00'),
('msg-061-01', 'conv-061', 'u-client-048', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-16 00:46:00', '2026-11-16 00:56:00'),
('msg-061-02', 'conv-061', 'u-art-029', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-16 02:46:00', '2026-11-16 02:56:00'),
('msg-061-03', 'conv-061', 'u-client-048', 'Message de suivi #3 concernant l\'intervention (D-4662).', NULL, '2026-11-16 05:46:00', NULL),
('msg-061-04', 'conv-061', 'u-art-029', 'Message de suivi #4 concernant l\'intervention (D-4662).', NULL, '2026-11-16 09:46:00', NULL),
('msg-062-01', 'conv-062', 'u-client-057', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-11-30 15:25:00', '2026-11-30 15:35:00'),
('msg-062-02', 'conv-062', 'u-art-034', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-30 17:25:00', '2026-11-30 17:35:00'),
('msg-062-03', 'conv-062', 'u-client-057', 'Message de suivi #3 concernant l\'intervention (D-4663).', NULL, '2026-11-30 20:25:00', '2026-11-30 20:35:00'),
('msg-062-04', 'conv-062', 'u-art-034', 'Message de suivi #4 concernant l\'intervention (D-4663).', NULL, '2026-12-01 00:25:00', NULL),
('msg-062-05', 'conv-062', 'u-client-057', 'Message de suivi #5 concernant l\'intervention (D-4663).', NULL, '2026-12-01 05:25:00', NULL),
('msg-063-01', 'conv-063', 'u-client-005', 'Je vous envoie les photos du problème en pièce jointe.', 'photo_probleme.jpg', '2026-10-31 23:05:00', '2026-10-31 23:15:00'),
('msg-063-02', 'conv-063', 'u-art-imane', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-01 01:05:00', '2026-11-01 01:15:00'),
('msg-063-03', 'conv-063', 'u-client-005', 'Message de suivi #3 concernant l\'intervention (D-4664).', NULL, '2026-11-01 04:05:00', '2026-11-01 04:15:00'),
('msg-063-04', 'conv-063', 'u-art-imane', 'Message de suivi #4 concernant l\'intervention (D-4664).', NULL, '2026-11-01 08:05:00', '2026-11-01 08:15:00'),
('msg-063-05', 'conv-063', 'u-client-005', 'Message de suivi #5 concernant l\'intervention (D-4664).', NULL, '2026-11-01 13:05:00', NULL),
('msg-063-06', 'conv-063', 'u-art-imane', 'Message de suivi #6 concernant l\'intervention (D-4664).', NULL, '2026-11-01 19:05:00', NULL),
('msg-064-01', 'conv-064', 'u-client-012', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-10-13 23:10:00', '2026-10-13 23:20:00'),
('msg-064-02', 'conv-064', 'u-art-amina', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-10-14 01:10:00', '2026-10-14 01:20:00'),
('msg-064-03', 'conv-064', 'u-client-012', 'Message de suivi #3 concernant l\'intervention (D-4665).', NULL, '2026-10-14 04:10:00', '2026-10-14 04:20:00'),
('msg-064-04', 'conv-064', 'u-art-amina', 'Message de suivi #4 concernant l\'intervention (D-4665).', NULL, '2026-10-14 08:10:00', '2026-10-14 08:20:00'),
('msg-064-05', 'conv-064', 'u-client-012', 'Message de suivi #5 concernant l\'intervention (D-4665).', NULL, '2026-10-14 13:10:00', '2026-10-14 13:20:00'),
('msg-064-06', 'conv-064', 'u-art-amina', 'Message de suivi #6 concernant l\'intervention (D-4665).', NULL, '2026-10-14 19:10:00', NULL),
('msg-064-07', 'conv-064', 'u-client-012', 'Message de suivi #7 concernant l\'intervention (D-4665).', NULL, '2026-10-15 02:10:00', NULL),
('msg-065-01', 'conv-065', 'u-client-019', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-11-25 02:33:00', '2026-11-25 02:43:00'),
('msg-065-02', 'conv-065', 'u-art-022', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-25 04:33:00', '2026-11-25 04:43:00'),
('msg-065-03', 'conv-065', 'u-client-019', '', 'devis_conv-065.pdf', '2026-11-25 07:33:00', '2026-11-25 07:43:00'),
('msg-066-01', 'conv-066', 'u-client-026', 'Merci beaucoup pour la rapidité d\'intervention !', 'photo_probleme.jpg', '2026-11-28 13:47:00', '2026-11-28 13:57:00'),
('msg-066-02', 'conv-066', 'u-art-023', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-28 15:47:00', '2026-11-28 15:57:00'),
('msg-066-03', 'conv-066', 'u-client-026', 'Message de suivi #3 concernant l\'intervention (D-4667).', NULL, '2026-11-28 18:47:00', NULL),
('msg-066-04', 'conv-066', 'u-art-023', 'Message de suivi #4 concernant l\'intervention (D-4667).', NULL, '2026-11-28 22:47:00', NULL),
('msg-067-01', 'conv-067', 'u-client-033', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-11-16 12:05:00', '2026-11-16 12:15:00'),
('msg-067-02', 'conv-067', 'u-art-019', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-16 14:05:00', '2026-11-16 14:15:00'),
('msg-067-03', 'conv-067', 'u-client-033', 'Message de suivi #3 concernant l\'intervention (D-4668).', NULL, '2026-11-16 17:05:00', '2026-11-16 17:15:00'),
('msg-067-04', 'conv-067', 'u-art-019', 'Message de suivi #4 concernant l\'intervention (D-4668).', NULL, '2026-11-16 21:05:00', NULL),
('msg-067-05', 'conv-067', 'u-client-033', 'Message de suivi #5 concernant l\'intervention (D-4668).', NULL, '2026-11-17 02:05:00', NULL),
('msg-068-01', 'conv-068', 'u-client-040', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', NULL, '2026-11-16 06:35:00', '2026-11-16 06:45:00'),
('msg-068-02', 'conv-068', 'u-art-016', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-16 08:35:00', '2026-11-16 08:45:00'),
('msg-068-03', 'conv-068', 'u-client-040', 'Message de suivi #3 concernant l\'intervention (D-4669).', NULL, '2026-11-16 11:35:00', '2026-11-16 11:45:00'),
('msg-068-04', 'conv-068', 'u-art-016', 'Message de suivi #4 concernant l\'intervention (D-4669).', NULL, '2026-11-16 15:35:00', '2026-11-16 15:45:00'),
('msg-068-05', 'conv-068', 'u-client-040', 'Message de suivi #5 concernant l\'intervention (D-4669).', NULL, '2026-11-16 20:35:00', NULL),
('msg-068-06', 'conv-068', 'u-art-016', 'Message de suivi #6 concernant l\'intervention (D-4669).', NULL, '2026-11-17 02:35:00', NULL),
('msg-069-01', 'conv-069', 'u-client-047', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', 'photo_probleme.jpg', '2026-11-23 11:48:00', '2026-11-23 11:58:00'),
('msg-069-02', 'conv-069', 'u-art-026', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-11-23 13:48:00', '2026-11-23 13:58:00'),
('msg-069-03', 'conv-069', 'u-client-047', 'Message de suivi #3 concernant l\'intervention (D-4670).', NULL, '2026-11-23 16:48:00', '2026-11-23 16:58:00'),
('msg-069-04', 'conv-069', 'u-art-026', 'Message de suivi #4 concernant l\'intervention (D-4670).', NULL, '2026-11-23 20:48:00', '2026-11-23 20:58:00'),
('msg-069-05', 'conv-069', 'u-client-047', 'Message de suivi #5 concernant l\'intervention (D-4670).', NULL, '2026-11-24 01:48:00', '2026-11-24 01:58:00'),
('msg-069-06', 'conv-069', 'u-art-026', 'Message de suivi #6 concernant l\'intervention (D-4670).', NULL, '2026-11-24 07:48:00', NULL),
('msg-069-07', 'conv-069', 'u-client-047', 'Message de suivi #7 concernant l\'intervention (D-4670).', NULL, '2026-11-24 14:48:00', NULL),
('msg-070-01', 'conv-070', 'u-client-054', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-10-12 06:36:00', '2026-10-12 06:46:00');

INSERT IGNORE INTO `message` (`id`, `conversation_id`, `sender_id`, `body`, `attachment_name`, `sent_at`, `read_at`) VALUES
('msg-070-02', 'conv-070', 'u-art-027', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-10-12 08:36:00', '2026-10-12 08:46:00'),
('msg-070-03', 'conv-070', 'u-client-054', '', 'devis_conv-070.pdf', '2026-10-12 11:36:00', '2026-10-12 11:46:00'),
('msg-071-01', 'conv-071', 'u-client-004', 'Je vous envoie les photos du problème en pièce jointe.', NULL, '2026-12-04 11:05:00', '2026-12-04 11:15:00'),
('msg-071-02', 'conv-071', 'u-art-017', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-12-04 13:05:00', '2026-12-04 13:15:00'),
('msg-071-03', 'conv-071', 'u-client-004', 'Message de suivi #3 concernant l\'intervention (D-4672).', NULL, '2026-12-04 16:05:00', NULL),
('msg-071-04', 'conv-071', 'u-art-017', 'Message de suivi #4 concernant l\'intervention (D-4672).', NULL, '2026-12-04 20:05:00', NULL),
('msg-072-01', 'conv-072', 'u-client-011', 'Bonjour, êtes-vous disponible cette semaine pour intervenir ?', 'photo_probleme.jpg', '2026-11-18 17:31:00', '2026-11-18 17:41:00'),
('msg-072-02', 'conv-072', 'u-art-018', 'Oui bonjour ! Je suis disponible demain matin à 9h30 ou jeudi après-midi.', NULL, '2026-11-18 19:31:00', '2026-11-18 19:41:00'),
('msg-072-03', 'conv-072', 'u-client-011', 'Message de suivi #3 concernant l\'intervention (D-4673).', NULL, '2026-11-18 22:31:00', '2026-11-18 22:41:00'),
('msg-072-04', 'conv-072', 'u-art-018', 'Message de suivi #4 concernant l\'intervention (D-4673).', NULL, '2026-11-19 02:31:00', NULL),
('msg-072-05', 'conv-072', 'u-client-011', 'Message de suivi #5 concernant l\'intervention (D-4673).', NULL, '2026-11-19 07:31:00', NULL),
('msg-073-01', 'conv-073', 'u-client-018', 'Pouvez-vous me confirmer votre tarif estimatif avant déplacement ?', NULL, '2026-10-17 00:03:00', '2026-10-17 00:13:00'),
('msg-073-02', 'conv-073', 'u-art-mehdi', 'Le devis dépend de l\'état sur place, entre 200 et 350 DH hors pièces.', NULL, '2026-10-17 02:03:00', '2026-10-17 02:13:00'),
('msg-073-03', 'conv-073', 'u-client-018', 'Message de suivi #3 concernant l\'intervention (D-4674).', NULL, '2026-10-17 05:03:00', '2026-10-17 05:13:00'),
('msg-073-04', 'conv-073', 'u-art-mehdi', 'Message de suivi #4 concernant l\'intervention (D-4674).', NULL, '2026-10-17 09:03:00', '2026-10-17 09:13:00'),
('msg-073-05', 'conv-073', 'u-client-018', 'Message de suivi #5 concernant l\'intervention (D-4674).', NULL, '2026-10-17 14:03:00', NULL),
('msg-073-06', 'conv-073', 'u-art-mehdi', 'Message de suivi #6 concernant l\'intervention (D-4674).', NULL, '2026-10-17 20:03:00', NULL),
('msg-074-01', 'conv-074', 'u-client-025', 'Merci beaucoup pour la rapidité d\'intervention !', NULL, '2026-11-25 18:19:00', '2026-11-25 18:29:00'),
('msg-074-02', 'conv-074', 'u-art-033', 'Avec plaisir, n\'hésitez pas à me contacter si besoin.', NULL, '2026-11-25 20:19:00', '2026-11-25 20:29:00'),
('msg-074-03', 'conv-074', 'u-client-025', 'Message de suivi #3 concernant l\'intervention (D-4675).', NULL, '2026-11-25 23:19:00', '2026-11-25 23:29:00'),
('msg-074-04', 'conv-074', 'u-art-033', 'Message de suivi #4 concernant l\'intervention (D-4675).', NULL, '2026-11-26 03:19:00', '2026-11-26 03:29:00'),
('msg-074-05', 'conv-074', 'u-client-025', 'Message de suivi #5 concernant l\'intervention (D-4675).', NULL, '2026-11-26 08:19:00', '2026-11-26 08:29:00'),
('msg-074-06', 'conv-074', 'u-art-033', 'Message de suivi #6 concernant l\'intervention (D-4675).', NULL, '2026-11-26 14:19:00', NULL),
('msg-074-07', 'conv-074', 'u-client-025', 'Message de suivi #7 concernant l\'intervention (D-4675).', NULL, '2026-11-26 21:19:00', NULL),
('msg-075-01', 'conv-075', 'u-client-032', 'Je vous envoie les photos du problème en pièce jointe.', 'photo_probleme.jpg', '2026-11-09 19:37:00', '2026-11-09 19:47:00'),
('msg-075-02', 'conv-075', 'u-art-032', 'Bien reçu, c\'est très clair. Je ramène le matériel adapté.', NULL, '2026-11-09 21:37:00', '2026-11-09 21:47:00'),
('msg-075-03', 'conv-075', 'u-client-032', '', 'devis_conv-075.pdf', '2026-11-10 00:37:00', '2026-11-10 00:47:00'),
('msg-076-01', 'conv-076', 'u-client-sarah', 'Bonjour, j\'aurais besoin d\'un devis pour un travail urgent.', NULL, '2026-12-06 12:00:00', '2026-12-06 12:05:00'),
('msg-076-02', 'conv-076', 'u-art-youssef', 'Bonjour ! Pouvez-vous m\'envoyer plus de détails ?', NULL, '2026-12-06 13:00:00', NULL),
('msg-077-01', 'conv-077', 'u-client-sarah', 'Bonjour, j\'aurais besoin d\'un devis pour un travail urgent.', NULL, '2026-12-06 12:00:00', '2026-12-06 12:05:00'),
('msg-077-02', 'conv-077', 'u-art-fatima', 'Bonjour ! Pouvez-vous m\'envoyer plus de détails ?', NULL, '2026-12-06 13:00:00', NULL),
('msg-078-01', 'conv-078', 'u-client-001', 'Bonjour, j\'aurais besoin d\'un devis pour un travail urgent.', NULL, '2026-12-06 12:00:00', '2026-12-06 12:05:00'),
('msg-078-02', 'conv-078', 'u-art-ahmed', 'Bonjour ! Pouvez-vous m\'envoyer plus de détails ?', NULL, '2026-12-06 13:00:00', NULL),
('msg-079-01', 'conv-079', 'u-client-002', 'Bonjour, j\'aurais besoin d\'un devis pour un travail urgent.', NULL, '2026-12-06 12:00:00', '2026-12-06 12:05:00'),
('msg-079-02', 'conv-079', 'u-art-ahmed', 'Bonjour ! Pouvez-vous m\'envoyer plus de détails ?', NULL, '2026-12-06 13:00:00', NULL),
('msg-080-01', 'conv-080', 'u-client-003', 'Bonjour, j\'aurais besoin d\'un devis pour un travail urgent.', NULL, '2026-12-06 12:00:00', '2026-12-06 12:05:00'),
('msg-080-02', 'conv-080', 'u-art-ahmed', 'Bonjour ! Pouvez-vous m\'envoyer plus de détails ?', NULL, '2026-12-06 13:00:00', NULL);

COMMIT;
