CREATE OR REPLACE VIEW eligible_donors AS
WITH last_donations AS (
    SELECT donor_id, MAX(donation_date) AS last_date
    FROM donations
    GROUP BY donor_id
)
SELECT d.donor_id, d.full_name, d.phone, d.city, d.blood_type_id, ld.last_date
FROM donors d
LEFT JOIN last_donations ld ON ld.donor_id = d.donor_id
WHERE EXTRACT(YEAR FROM AGE(d.birth_date)) BETWEEN 18 AND 65
  AND (ld.last_date IS NULL OR ld.last_date + 56 <= CURRENT_DATE);

SELECT e.full_name, e.phone, e.last_date
FROM blood_requests r
JOIN hospitals h       ON h.hospital_id = r.hospital_id
JOIN compatibility c   ON c.recipient_type_id = r.blood_type_id
JOIN eligible_donors e ON e.blood_type_id = c.donor_type_id
                      AND e.city = h.city
WHERE r.request_id = 1
ORDER BY e.full_name;

CREATE INDEX IF NOT EXISTS idx_donors_city_blood_type ON donors (city, blood_type_id);

SELECT request_id, units_needed, status FROM blood_requests WHERE request_id = 3;

BEGIN;

INSERT INTO donations (donor_id, center_id, request_id, donation_date)
VALUES (11, 3, 3, CURRENT_DATE);

UPDATE blood_requests
SET status = CASE
                 WHEN (SELECT COUNT(*) FROM donations WHERE request_id = 3) >= units_needed
                 THEN 'completed'
                 ELSE 'partially_filled'
             END
WHERE request_id = 3;

SELECT request_id, units_needed, status FROM blood_requests WHERE request_id = 3;

ROLLBACK;

SELECT request_id, units_needed, status FROM blood_requests WHERE request_id = 3;

BEGIN;

INSERT INTO donations (donor_id, center_id, request_id, donation_date)
VALUES (11, 3, 3, CURRENT_DATE);

UPDATE blood_requests
SET status = CASE
                 WHEN (SELECT COUNT(*) FROM donations WHERE request_id = 3) >= units_needed
                 THEN 'completed'
                 ELSE 'partially_filled'
             END
WHERE request_id = 3;

COMMIT;

SELECT request_id, units_needed, status FROM blood_requests WHERE request_id = 3;
