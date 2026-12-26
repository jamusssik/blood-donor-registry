SELECT request_id, hospital_id, units_needed, request_date, status
FROM blood_requests
WHERE is_urgent = TRUE
  AND status <> 'completed'
ORDER BY request_date;

SELECT d.full_name, d.phone, bt.name AS blood_type
FROM donors d
JOIN blood_types bt ON bt.blood_type_id = d.blood_type_id
WHERE d.city = 'Бишкек'
ORDER BY d.full_name;

SELECT donor_bt.name AS donor_type, recipient_bt.name AS recipient_type
FROM compatibility c
JOIN blood_types donor_bt     ON donor_bt.blood_type_id = c.donor_type_id
JOIN blood_types recipient_bt ON recipient_bt.blood_type_id = c.recipient_type_id
WHERE recipient_bt.name = 'A+'
ORDER BY donor_bt.name;

SELECT d.full_name, dc.name AS center, dn.donation_date, dn.request_id
FROM donations dn
JOIN donors d            ON d.donor_id = dn.donor_id
JOIN donation_centers dc ON dc.center_id = dn.center_id
WHERE d.full_name = 'Айбек Асанов'
ORDER BY dn.donation_date DESC;

SELECT d.full_name, d.city, d.phone
FROM donors d
LEFT JOIN donations dn ON dn.donor_id = d.donor_id
WHERE dn.donation_id IS NULL
ORDER BY d.full_name;

SELECT bt.name AS blood_type,
       COUNT(*) AS requests_count,
       SUM(r.units_needed) AS total_units
FROM blood_requests r
JOIN blood_types bt ON bt.blood_type_id = r.blood_type_id
GROUP BY bt.name
ORDER BY total_units DESC, bt.name;

SELECT dc.name, dc.city, COUNT(dn.donation_id) AS donations_count
FROM donation_centers dc
LEFT JOIN donations dn ON dn.center_id = dc.center_id
GROUP BY dc.center_id, dc.name, dc.city
ORDER BY donations_count DESC, dc.name;

SELECT d.full_name, COUNT(*) AS donations_count
FROM donors d
JOIN donations dn ON dn.donor_id = d.donor_id
GROUP BY d.donor_id, d.full_name
HAVING COUNT(*) >= 3
ORDER BY donations_count DESC, d.full_name;

SELECT r.request_id, h.name AS hospital, r.units_needed,
       COUNT(dn.donation_id) AS units_collected,
       r.units_needed - COUNT(dn.donation_id) AS units_left,
       r.status
FROM blood_requests r
JOIN hospitals h       ON h.hospital_id = r.hospital_id
LEFT JOIN donations dn ON dn.request_id = r.request_id
GROUP BY r.request_id, h.name, r.units_needed, r.status
ORDER BY r.request_id;

SELECT r.request_id, h.name AS hospital, r.units_needed
FROM blood_requests r
JOIN hospitals h ON h.hospital_id = r.hospital_id
WHERE r.units_needed > (SELECT AVG(units_needed) FROM blood_requests)
ORDER BY r.units_needed DESC, r.request_id;

WITH last_donations AS (
    SELECT donor_id, MAX(donation_date) AS last_date
    FROM donations
    GROUP BY donor_id
)
SELECT d.full_name, d.city, ld.last_date, ld.last_date + 56 AS next_date
FROM last_donations ld
JOIN donors d ON d.donor_id = ld.donor_id
WHERE ld.last_date + 56 > CURRENT_DATE
ORDER BY next_date;

WITH last_donations AS (
    SELECT donor_id, MAX(donation_date) AS last_date
    FROM donations
    GROUP BY donor_id
)
SELECT d.full_name, d.phone, bt.name AS blood_type,
       EXTRACT(YEAR FROM AGE(d.birth_date)) AS age,
       ld.last_date
FROM blood_requests r
JOIN hospitals h      ON h.hospital_id = r.hospital_id
JOIN compatibility c  ON c.recipient_type_id = r.blood_type_id
JOIN donors d         ON d.blood_type_id = c.donor_type_id
                     AND d.city = h.city
JOIN blood_types bt   ON bt.blood_type_id = d.blood_type_id
LEFT JOIN last_donations ld ON ld.donor_id = d.donor_id
WHERE r.request_id = 1
  AND EXTRACT(YEAR FROM AGE(d.birth_date)) BETWEEN 18 AND 65
  AND (ld.last_date IS NULL OR ld.last_date + 56 <= CURRENT_DATE)
ORDER BY d.full_name;
