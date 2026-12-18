-- Jeu d'essai de l'itération 3 : opérateur, devis, avenants, agenda, justificatifs, notifications.
-- À exécuter APRÈS schema.sql, seed.sql et seed_iteration2.sql. Peut être relancé sans créer de doublons.
SET NAMES utf8mb4;
USE fixi;

INSERT IGNORE INTO user (id, full_name, client_type, email, phone, password_hash, account_status) VALUES
('u-operator',     'Yasmine Alaoui', NULL,          'operateur@fixi.ma', '+212663000001', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE'),
('u-client-leila', 'Leila Mansouri', 'PARTICULIER', 'leila@fixi.ma',     '+212663000002', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE'),
('u-client-andalous', 'Résidence Al Andalous', 'SYNDIC', 'andalous@fixi.ma', '+212663000003', '$2a$10$6qBIEfXPQ/Drds0ixppNoek13EZQz.qnNvWHxvKlr2BmDVF5ECKrO', 'ACTIVE');
INSERT IGNORE INTO user_role (user_id, role_code) VALUES
('u-operator', 'OPERATOR'), ('u-client-leila', 'CLIENT'), ('u-client-andalous', 'CLIENT');

-- Profils des artisans créés sans profil à l'itération 2. Saïd et Mehdi restent à valider par l'administrateur.
INSERT IGNORE INTO artisan_profile (user_id, display_name, description, city_id, years_of_experience, verification_status, average_rating, review_count, next_available_on)
SELECT v.id, v.name, v.description, c.id, v.years, v.status, 0, 0, CURDATE()
FROM (SELECT 'u-art-rachid' id, 'Rachid Ouazzani' name, 'Menuiserie bois sur mesure : portes, placards, cuisines.' description, 'Fès' city, 15 years, 'VERIFIED' status
      UNION ALL SELECT 'u-art-said',   'Saïd Amrani',   'Petits travaux électriques, prises, luminaires et interrupteurs.', 'Rabat', 3, 'PENDING'
      UNION ALL SELECT 'u-art-imane',  'Imane Berrada', 'Peinture et décoration intérieure, conseils couleurs inclus.', 'Tanger', 4, 'VERIFIED'
      UNION ALL SELECT 'u-art-khalid', 'Khalid Naciri', 'Ouverture de portes, changement de serrures et blindage.', 'Casablanca', 11, 'VERIFIED'
      UNION ALL SELECT 'u-art-mehdi',  'Mehdi Fassi',   'Montage de meubles, fixations murales et petites réparations.', 'Témara', 2, 'PENDING'
      UNION ALL SELECT 'u-art-amina',  'Amina Kettani', 'Climatisation résidentielle : installation, recharge de gaz, entretien.', 'Agadir', 6, 'VERIFIED') v
JOIN city c ON c.name_fr = v.city;

INSERT IGNORE INTO artisan_trade (artisan_id, trade_id, indicative_rate_min, indicative_rate_max)
SELECT v.id, t.id, v.lo, v.hi
FROM (SELECT 'u-art-rachid' id, 'Menuiserie' trade, 250 lo, 600 hi
      UNION ALL SELECT 'u-art-said', 'Électricité', 150, 300   UNION ALL SELECT 'u-art-imane', 'Peinture', 110, 240
      UNION ALL SELECT 'u-art-khalid', 'Serrurerie', 200, 450  UNION ALL SELECT 'u-art-mehdi', 'Bricolage', 100, 200
      UNION ALL SELECT 'u-art-amina', 'Climatisation', 280, 550) v
JOIN trade t ON t.name_fr = v.trade
WHERE EXISTS (SELECT 1 FROM artisan_profile ap WHERE ap.user_id = v.id);

-- Demandes reçues par Ahmed (plomberie) et une demande de Sarah avec deux devis à comparer.
INSERT IGNORE INTO service_request (id, reference, client_id, trade_id, city_id, title, description, urgency, budget, preferred_date, status, created_at)
SELECT v.id, v.ref, v.client, t.id, c.id, v.title, v.description, v.urgency, v.budget, DATE_ADD(CURDATE(), INTERVAL v.days DAY), v.status, DATE_SUB(NOW(), INTERVAL v.age HOUR)
FROM (SELECT 'req-chauffe-eau' id, 'D-4590' ref, 'u-client-leila' client, 'Rabat' city, 'Chauffe-eau qui ne chauffe plus' title, 'Chauffe-eau électrique de 80 L, l''eau reste froide depuis ce matin.' description, 'URGENT' urgency, 600 budget, 1 days, 'SENT' status, 3 age
      UNION ALL SELECT 'req-lavabo', 'D-4591', 'u-client-andalous', 'Témara', 'Installation d''un lavabo', 'Pose d''un lavabo neuf avec mitigeur dans les sanitaires du rez-de-chaussée.', 'NORMAL', 900, 6, 'SENT', 26
      UNION ALL SELECT 'req-salle-bain', 'D-4592', 'u-client-sarah', 'Rabat', 'Rénovation de la salle de bain', 'Remplacer la baignoire par une douche à l''italienne et changer la robinetterie.', 'NORMAL', 6000, 12, 'QUOTE_RECEIVED', 50) v
JOIN city c ON c.name_fr = v.city JOIN trade t ON t.name_fr = 'Plomberie';

INSERT IGNORE INTO request_recipient (request_id, artisan_id, response_status) VALUES
('req-chauffe-eau', 'u-art-ahmed', 'PENDING'), ('req-lavabo', 'u-art-ahmed', 'PENDING'),
('req-salle-bain', 'u-art-ahmed', 'QUOTED'), ('req-salle-bain', 'u-art-hicham', 'QUOTED'),
('req-peinture-salon', 'u-art-youssef', 'QUOTED'), ('req-pc-panne', 'u-art-omar', 'QUOTED');

INSERT IGNORE INTO quote (id, request_id, artisan_id, status, created_at)
SELECT v.id, v.req, v.art, v.status, DATE_ADD(r.created_at, INTERVAL v.delay HOUR)
FROM (SELECT 'q-evier' id, 'req-fuite-evier' req, 'u-art-ahmed' art, 'ACCEPTED' status, 2 delay
      UNION ALL SELECT 'q-peinture', 'req-peinture-salon', 'u-art-youssef', 'ACCEPTED', 5
      UNION ALL SELECT 'q-pc', 'req-pc-panne', 'u-art-omar', 'ACCEPTED', 3
      UNION ALL SELECT 'q-bain-ahmed', 'req-salle-bain', 'u-art-ahmed', 'SENT', 4
      UNION ALL SELECT 'q-bain-hicham', 'req-salle-bain', 'u-art-hicham', 'SENT', 9) v
JOIN service_request r ON r.id = v.req;

INSERT IGNORE INTO quote_version (id, quote_id, version_no, total, duration_days, note, created_at)
SELECT v.id, v.quote, v.no, v.total, v.days, v.note, q.created_at
FROM (SELECT 'qv-evier-1' id, 'q-evier' quote, 1 no, 350 total, 1 days, NULL note
      UNION ALL SELECT 'qv-peinture-1', 'q-peinture', 1, 2400, 3, 'Protection des sols et des meubles comprise.'
      UNION ALL SELECT 'qv-pc-1', 'q-pc', 1, 450, 2, NULL
      UNION ALL SELECT 'qv-bain-ahmed-1', 'q-bain-ahmed', 1, 5900, 5, NULL
      UNION ALL SELECT 'qv-bain-ahmed-2', 'q-bain-ahmed', 2, 5600, 4, 'Remise sur la pose après la visite.'
      UNION ALL SELECT 'qv-bain-hicham-1', 'q-bain-hicham', 1, 6200, 3, 'Robinetterie garantie 5 ans.') v
JOIN quote q ON q.id = v.quote;

INSERT IGNORE INTO quote_line (version_id, position, label, quantity, unit_price) VALUES
('qv-evier-1', 1, 'Remplacement du siphon et des joints', 1, 200), ('qv-evier-1', 2, 'Main-d''œuvre (heure)', 1, 150),
('qv-peinture-1', 1, 'Peinture acrylique blanc cassé (pot 10 L)', 2, 450), ('qv-peinture-1', 2, 'Main-d''œuvre (journée)', 3, 500),
('qv-pc-1', 1, 'Diagnostic', 1, 100), ('qv-pc-1', 2, 'Remplacement du bloc d''alimentation', 1, 350),
('qv-bain-ahmed-1', 1, 'Receveur et paroi de douche', 1, 2600), ('qv-bain-ahmed-1', 2, 'Robinetterie', 1, 900), ('qv-bain-ahmed-1', 3, 'Main-d''œuvre (journée)', 5, 480),
('qv-bain-ahmed-2', 1, 'Receveur et paroi de douche', 1, 2600), ('qv-bain-ahmed-2', 2, 'Robinetterie', 1, 900), ('qv-bain-ahmed-2', 3, 'Main-d''œuvre (journée)', 4, 525),
('qv-bain-hicham-1', 1, 'Douche à l''italienne complète', 1, 3400), ('qv-bain-hicham-1', 2, 'Robinetterie thermostatique', 1, 1300), ('qv-bain-hicham-1', 3, 'Main-d''œuvre (journée)', 3, 500);

INSERT IGNORE INTO appointment (id, artisan_id, request_id, starts_at, ends_at) VALUES
('apt-peinture', 'u-art-youssef', 'req-peinture-salon', TIMESTAMP(DATE_ADD(CURDATE(), INTERVAL 5 DAY), '09:00:00'), TIMESTAMP(DATE_ADD(CURDATE(), INTERVAL 5 DAY), '17:00:00'));

-- Travaux déjà déclarés terminés : leur rendez-vous est passé.
UPDATE appointment a JOIN service_request sr ON sr.id = a.request_id
SET a.starts_at = TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 1 DAY), '10:00:00'), a.ends_at = TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 1 DAY), '12:00:00')
WHERE a.request_id = 'req-fuite-evier' AND sr.status = 'DONE_BY_ARTISAN' AND a.ends_at > NOW();

INSERT IGNORE INTO notification (id, user_id, title, body, created_at) VALUES
('notif-sarah-devis', 'u-client-sarah', 'Nouveau devis', 'Hicham Tazi a envoyé un devis pour « Rénovation de la salle de bain ».', DATE_SUB(NOW(), INTERVAL 40 HOUR)),
('notif-ahmed-demande', 'u-art-ahmed', 'Nouvelle demande', 'Chauffe-eau qui ne chauffe plus, à Rabat.', DATE_SUB(NOW(), INTERVAL 3 HOUR));
