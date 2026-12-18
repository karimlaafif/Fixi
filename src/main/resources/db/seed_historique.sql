-- FACULTATIF : 600 demandes FICTIVES réparties sur deux ans, pour que les graphiques du portail
-- opérateur soient lisibles en démonstration. À exécuter après seed_iteration3.sql.
-- Les lignes ont une référence « H-… » et appartiennent au compte « Historique (démo) ».
-- Pour tout retirer :  DELETE FROM review WHERE request_id LIKE 'hist-%';
--                      DELETE FROM service_request WHERE id LIKE 'hist-%';
SET NAMES utf8mb4;
USE fixi;

INSERT IGNORE INTO user (id, full_name, client_type, email, password_hash, account_status) VALUES
('u-hist-part', 'Historique (démo)', 'PARTICULIER', 'historique.particulier@fixi.invalid', '!', 'SUSPENDED'),
('u-hist-synd', 'Historique syndic (démo)', 'SYNDIC', 'historique.syndic@fixi.invalid', '!', 'SUSPENDED');
INSERT IGNORE INTO user_role (user_id, role_code) VALUES ('u-hist-part', 'CLIENT'), ('u-hist-synd', 'CLIENT');

-- CRC32 donne un tirage pseudo-aléatoire stable : le même résultat à chaque exécution.
INSERT IGNORE INTO service_request (id, reference, client_id, trade_id, city_id, title, description, urgency, preferred_date, status, assigned_artisan_id, accepted_quote_total, created_at)
WITH RECURSIVE n AS (SELECT 1 i UNION ALL SELECT i + 1 FROM n WHERE i < 600),
d AS (SELECT i, CRC32(CONCAT('a', i)) % 100 a, CRC32(CONCAT('s', i)) % 100 s, CRC32(CONCAT('p', i)) % 100 p,
             FLOOR(POW(i / 600, 1.5) * 725) + 4 age FROM n),
art AS (SELECT ap.user_id, at.trade_id, at.indicative_rate_min, ap.city_id, ROW_NUMBER() OVER (ORDER BY ap.user_id) rn, COUNT(*) OVER () total
        FROM artisan_profile ap JOIN artisan_trade at ON at.artisan_id = ap.user_id WHERE ap.user_id LIKE 'u-art-%'),
x AS (SELECT d.*, art.*, CASE WHEN s < 60 THEN 'CLOSED' WHEN s < 74 THEN 'VALIDATED' WHEN s < 85 THEN 'EXPIRED' WHEN s < 96 THEN 'CANCELLED' ELSE 'DISPUTED' END st
      FROM d JOIN art ON art.rn = CRC32(CONCAT('r', i)) % art.total + 1)
SELECT CONCAT('hist-', LPAD(i, 4, '0')), CONCAT('H-', LPAD(i, 4, '0')), IF(a < 17, 'u-hist-synd', 'u-hist-part'), trade_id, city_id,
       'Intervention (historique de démonstration)', 'Donnée fictive.', IF(p < 22, 'URGENT', 'NORMAL'),
       DATE_SUB(CURDATE(), INTERVAL age - 3 DAY), st,
       IF(st IN ('CLOSED', 'VALIDATED', 'DISPUTED'), user_id, NULL),
       IF(st IN ('CLOSED', 'VALIDATED', 'DISPUTED'), ROUND(indicative_rate_min * (1.5 + p / 20) / 10) * 10, NULL),
       DATE_SUB(TIMESTAMP(CURDATE(), '09:00:00'), INTERVAL age DAY)
FROM x;

INSERT IGNORE INTO quote (id, request_id, artisan_id, status, created_at)
SELECT CONCAT('q-', id), id, assigned_artisan_id, 'ACCEPTED', DATE_ADD(created_at, INTERVAL 30 + CRC32(id) % 420 MINUTE)
FROM service_request WHERE id LIKE 'hist-%' AND assigned_artisan_id IS NOT NULL;
INSERT IGNORE INTO quote_version (id, quote_id, version_no, total, created_at)
SELECT CONCAT('qv-', r.id), q.id, 1, r.accepted_quote_total, q.created_at FROM quote q JOIN service_request r ON r.id = q.request_id WHERE r.id LIKE 'hist-%';
INSERT IGNORE INTO quote_line (version_id, position, label, quantity, unit_price)
SELECT CONCAT('qv-', id), 1, 'Forfait (historique)', 1, accepted_quote_total FROM service_request WHERE id LIKE 'hist-%' AND assigned_artisan_id IS NOT NULL;

INSERT IGNORE INTO review (id, artisan_id, request_id, author_id, rating, comment, published_on)
SELECT CONCAT('rv-', id), assigned_artisan_id, id, client_id, ELT(CRC32(CONCAT('n', id)) % 10 + 1, 5, 5, 5, 5, 5, 4, 4, 4, 3, 2), NULL, DATE(DATE_ADD(created_at, INTERVAL 5 DAY))
FROM service_request WHERE id LIKE 'hist-%' AND status = 'CLOSED';
