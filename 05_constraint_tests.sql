INSERT INTO donors (full_name, birth_date, phone, city, blood_type_id)
VALUES ('Тест Ребёнок', CURRENT_DATE - INTERVAL '10 years', '+996000000101', 'Ош', 1);

INSERT INTO donors (full_name, birth_date, phone, city, blood_type_id)
VALUES ('Тест Группа', '1990-01-01', '+996000000102', 'Ош', 99);

INSERT INTO donors (full_name, birth_date, phone, city, blood_type_id)
VALUES ('Тест Телефон', '1990-01-01', '+996000000001', 'Ош', 1);

INSERT INTO donors (full_name, birth_date, phone, city, blood_type_id)
VALUES (NULL, '1990-01-01', '+996000000104', 'Ош', 1);

INSERT INTO blood_requests (hospital_id, blood_type_id, units_needed)
VALUES (1, 4, 0);

UPDATE blood_requests SET status = 'full' WHERE request_id = 1;

INSERT INTO donations (donor_id, center_id, donation_date)
VALUES (1, 1, CURRENT_DATE + 1);

INSERT INTO compatibility (donor_type_id, recipient_type_id) VALUES (1, 2);

DELETE FROM hospitals WHERE hospital_id = 1;

SELECT (SELECT COUNT(*) FROM donors) AS donors,
       (SELECT COUNT(*) FROM hospitals) AS hospitals;
