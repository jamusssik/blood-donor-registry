TRUNCATE donations, blood_requests, donors, compatibility,
         hospitals, donation_centers, blood_types RESTART IDENTITY;

INSERT INTO blood_types (blood_type_id, name) VALUES
    (1, 'O-'), (2, 'O+'),
    (3, 'A-'), (4, 'A+'),
    (5, 'B-'), (6, 'B+'),
    (7, 'AB-'), (8, 'AB+');

INSERT INTO compatibility (donor_type_id, recipient_type_id) VALUES
    (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7), (1, 8),
    (2, 2), (2, 4), (2, 6), (2, 8),
    (3, 3), (3, 4), (3, 7), (3, 8),
    (4, 4), (4, 8),
    (5, 5), (5, 6), (5, 7), (5, 8),
    (6, 6), (6, 8),
    (7, 7), (7, 8),
    (8, 8);

INSERT INTO donation_centers (name, city) VALUES
    ('Центр крови №1', 'Бишкек'),
    ('Центр крови №2', 'Бишкек'),
    ('Центр крови Ош', 'Ош'),
    ('Центр крови Джалал-Абад', 'Джалал-Абад'),
    ('Центр крови Каракол', 'Каракол'),
    ('Центр крови Нарын', 'Нарын');

INSERT INTO hospitals (name, city) VALUES
    ('Больница Ала-Тоо', 'Бишкек'),
    ('Больница Достук', 'Бишкек'),
    ('Больница Сулайман', 'Ош'),
    ('Больница Арстанбап', 'Джалал-Абад'),
    ('Больница Тянь-Шань', 'Каракол');

INSERT INTO donors (full_name, birth_date, phone, city, blood_type_id) VALUES
    ('Айбек Асанов',         '1990-03-14', '+996000000001', 'Бишкек', 2),
    ('Нургуль Токтосунова',  '1995-07-22', '+996000000002', 'Бишкек', 4),
    ('Бакыт Жумабеков',      '1985-11-02', '+996000000003', 'Бишкек', 1),
    ('Айгерим Садыкова',     '2000-01-19', '+996000000004', 'Бишкек', 3),
    ('Эрлан Мамытов',        '1978-09-30', '+996000000005', 'Бишкек', 4),
    ('Жылдыз Абдыраева',     '1959-05-05', '+996000000006', 'Бишкек', 2),
    ('Тимур Исаков',         '1992-12-11', '+996000000007', 'Бишкек', 6),
    ('Мээрим Кадырова',      '1998-04-08', '+996000000008', 'Бишкек', 8),
    ('Улан Бейшеналиев',     '1988-06-17', '+996000000009', 'Бишкек', 2),
    ('Азамат Сыдыков',       '1983-02-25', '+996000000010', 'Ош', 2),
    ('Гүлзат Эргешова',      '1991-10-03', '+996000000011', 'Ош', 6),
    ('Нурлан Орозов',        '1975-08-21', '+996000000012', 'Ош', 5),
    ('Динара Маматова',      '1997-05-29', '+996000000013', 'Ош', 4),
    ('Санжар Абдуллаев',     '2002-03-07', '+996000000014', 'Ош', 1),
    ('Чолпон Исмаилова',     '1986-01-12', '+996000000015', 'Ош', 7),
    ('Алмаз Турдубаев',      '1993-09-18', '+996000000016', 'Джалал-Абад', 4),
    ('Бегимай Осмонова',     '1999-11-26', '+996000000017', 'Джалал-Абад', 2),
    ('Руслан Калыков',       '1980-07-04', '+996000000018', 'Джалал-Абад', 3),
    ('Айпери Жолдошева',     '2001-02-15', '+996000000019', 'Каракол', 6),
    ('Максат Дуйшеев',       '1987-12-20', '+996000000020', 'Каракол', 2),
    ('Эльмира Байматова',    '1994-06-09', '+996000000021', 'Каракол', 8),
    ('Канат Шаршенов',       '1982-04-30', '+996000000022', 'Каракол', 1),
    ('Жаркынай Усенова',     '1996-08-13', '+996000000023', 'Нарын', 4),
    ('Данияр Молдобаев',     '1989-10-27', '+996000000024', 'Талас', 2);

INSERT INTO blood_requests (hospital_id, blood_type_id, units_needed, is_urgent, request_date, status) VALUES
    (1, 4, 3, TRUE,  CURRENT_DATE - 2,   'open'),
    (2, 1, 2, TRUE,  CURRENT_DATE - 5,   'open'),
    (3, 6, 2, TRUE,  CURRENT_DATE - 10,  'partially_filled'),
    (1, 4, 2, FALSE, CURRENT_DATE - 200, 'completed'),
    (2, 2, 3, FALSE, CURRENT_DATE - 150, 'completed'),
    (3, 4, 2, FALSE, CURRENT_DATE - 120, 'completed'),
    (4, 3, 1, TRUE,  CURRENT_DATE - 90,  'completed'),
    (4, 4, 4, FALSE, CURRENT_DATE - 40,  'partially_filled'),
    (5, 6, 3, FALSE, CURRENT_DATE - 60,  'partially_filled'),
    (5, 8, 2, FALSE, CURRENT_DATE - 15,  'open'),
    (1, 2, 2, TRUE,  CURRENT_DATE - 25,  'partially_filled'),
    (2, 7, 1, FALSE, CURRENT_DATE - 70,  'completed');

INSERT INTO donations (donor_id, center_id, request_id, donation_date) VALUES
    (1, 1, NULL, CURRENT_DATE - 400),
    (3, 2, NULL, CURRENT_DATE - 380),
    (5, 1, NULL, CURRENT_DATE - 350),
    (2, 1, NULL, CURRENT_DATE - 330),
    (11, 3, NULL, CURRENT_DATE - 310),
    (1, 1, NULL, CURRENT_DATE - 300),
    (10, 3, NULL, CURRENT_DATE - 290),
    (5, 1, NULL, CURRENT_DATE - 270),
    (3, 2, NULL, CURRENT_DATE - 260),
    (19, 5, NULL, CURRENT_DATE - 250),
    (7, 2, NULL, CURRENT_DATE - 240),
    (12, 3, NULL, CURRENT_DATE - 220),
    (22, 5, NULL, CURRENT_DATE - 210),
    (13, 3, NULL, CURRENT_DATE - 205),
    (10, 3, NULL, CURRENT_DATE - 200),
    (1, 1, 4, CURRENT_DATE - 195),
    (5, 1, 4, CURRENT_DATE - 190),
    (20, 5, NULL, CURRENT_DATE - 180),
    (14, 3, NULL, CURRENT_DATE - 170),
    (11, 3, NULL, CURRENT_DATE - 160),
    (9, 2, 5, CURRENT_DATE - 148),
    (3, 2, 5, CURRENT_DATE - 145),
    (16, 4, NULL, CURRENT_DATE - 140),
    (1, 2, 5, CURRENT_DATE - 130),
    (10, 3, 6, CURRENT_DATE - 118),
    (13, 3, 6, CURRENT_DATE - 115),
    (7, 1, NULL, CURRENT_DATE - 100),
    (21, 5, NULL, CURRENT_DATE - 90),
    (18, 4, 7, CURRENT_DATE - 89),
    (22, 5, NULL, CURRENT_DATE - 75),
    (4, 2, 12, CURRENT_DATE - 68),
    (19, 5, 9, CURRENT_DATE - 58),
    (20, 5, 9, CURRENT_DATE - 55),
    (16, 4, 8, CURRENT_DATE - 38),
    (17, 4, 8, CURRENT_DATE - 35),
    (2, 2, NULL, CURRENT_DATE - 30),
    (9, 1, 11, CURRENT_DATE - 20),
    (14, 3, 3, CURRENT_DATE - 8);

SELECT COUNT(*) AS compatibility_pairs FROM compatibility;

SELECT (SELECT COUNT(*) FROM donors)         AS donors,
       (SELECT COUNT(*) FROM blood_requests) AS requests,
       (SELECT COUNT(*) FROM donations)      AS donations;
