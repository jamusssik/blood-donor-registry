DROP VIEW IF EXISTS eligible_donors;
DROP TABLE IF EXISTS donations;
DROP TABLE IF EXISTS blood_requests;
DROP TABLE IF EXISTS donors;
DROP TABLE IF EXISTS compatibility;
DROP TABLE IF EXISTS hospitals;
DROP TABLE IF EXISTS donation_centers;
DROP TABLE IF EXISTS blood_types;

CREATE TABLE blood_types (
    blood_type_id INTEGER PRIMARY KEY,
    name          VARCHAR(3) NOT NULL UNIQUE
);

CREATE TABLE donation_centers (
    center_id SERIAL PRIMARY KEY,
    name      VARCHAR(100) NOT NULL,
    city      VARCHAR(50) NOT NULL
);

CREATE TABLE hospitals (
    hospital_id SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    city        VARCHAR(50) NOT NULL
);

CREATE TABLE compatibility (
    donor_type_id     INTEGER NOT NULL REFERENCES blood_types (blood_type_id),
    recipient_type_id INTEGER NOT NULL REFERENCES blood_types (blood_type_id),
    PRIMARY KEY (donor_type_id, recipient_type_id)
);

CREATE TABLE donors (
    donor_id      SERIAL PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    birth_date    DATE NOT NULL CHECK (birth_date <= CURRENT_DATE - INTERVAL '18 years'),
    phone         VARCHAR(20) NOT NULL UNIQUE,
    city          VARCHAR(50) NOT NULL,
    blood_type_id INTEGER NOT NULL REFERENCES blood_types (blood_type_id)
);

CREATE TABLE blood_requests (
    request_id    SERIAL PRIMARY KEY,
    hospital_id   INTEGER NOT NULL REFERENCES hospitals (hospital_id),
    blood_type_id INTEGER NOT NULL REFERENCES blood_types (blood_type_id),
    units_needed  INTEGER NOT NULL CHECK (units_needed > 0),
    is_urgent     BOOLEAN NOT NULL DEFAULT FALSE,
    request_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    status        VARCHAR(20) NOT NULL DEFAULT 'open'
                  CHECK (status IN ('open', 'partially_filled', 'completed'))
);

CREATE TABLE donations (
    donation_id   SERIAL PRIMARY KEY,
    donor_id      INTEGER NOT NULL REFERENCES donors (donor_id),
    center_id     INTEGER NOT NULL REFERENCES donation_centers (center_id),
    request_id    INTEGER REFERENCES blood_requests (request_id),
    donation_date DATE NOT NULL DEFAULT CURRENT_DATE CHECK (donation_date <= CURRENT_DATE)
);
