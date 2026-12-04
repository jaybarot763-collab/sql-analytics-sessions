-- Session 18: Views (CREATE VIEW, Updating Views, View Limitations)
-- Fictional Housing Society: Shantiniketan Residency
-- Database: society_energy_db

DROP DATABASE IF EXISTS society_energy_db;
CREATE DATABASE society_energy_db;
USE society_energy_db;

-- Task 1: Create meter_readings table and insert 36 rows (12 flats across Wings A, B, C x Jul/Aug/Sep 2026)
CREATE TABLE meter_readings (
    reading_id INT PRIMARY KEY,
    flat_no VARCHAR(20) NOT NULL,
    wing CHAR(1) NOT NULL,
    reading_date DATE NOT NULL,
    units_kwh INT NOT NULL,
    rate_per_unit DECIMAL(4, 2) NOT NULL
);

INSERT INTO meter_readings (reading_id, flat_no, wing, reading_date, units_kwh, rate_per_unit) VALUES
    -- Wing A (4 flats x 3 months)
    (1,  'A-101', 'A', '2026-07-28', 180, 6.00),
    (2,  'A-101', 'A', '2026-08-28', 210, 6.25),
    (3,  'A-101', 'A', '2026-09-28', 195, 6.25),
    (4,  'A-102', 'A', '2026-07-28', 240, 6.50),
    (5,  'A-102', 'A', '2026-08-28', 265, 6.50),
    (6,  'A-102', 'A', '2026-09-28', 230, 6.50),
    (7,  'A-103', 'A', '2026-07-29',  90, 5.50),
    (8,  'A-103', 'A', '2026-08-29', 115, 5.50),
    (9,  'A-103', 'A', '2026-09-29', 105, 5.50),
    (10, 'A-104', 'A', '2026-07-29', 320, 7.00),
    (11, 'A-104', 'A', '2026-08-29', 350, 7.25),
    (12, 'A-104', 'A', '2026-09-29', 310, 7.00),
    -- Wing B (4 flats x 3 months)
    (13, 'B-201', 'B', '2026-07-28', 145, 5.75),
    (14, 'B-201', 'B', '2026-08-28', 160, 6.00),
    (15, 'B-201', 'B', '2026-09-28', 150, 6.00),
    (16, 'B-202', 'B', '2026-07-28', 290, 6.75),
    (17, 'B-202', 'B', '2026-08-28', 315, 7.00),
    (18, 'B-202', 'B', '2026-09-28', 280, 6.75),
    (19, 'B-203', 'B', '2026-07-29', 410, 7.50),
    (20, 'B-203', 'B', '2026-08-29', 450, 7.50),
    (21, 'B-203', 'B', '2026-09-29', 395, 7.50),
    (22, 'B-204', 'B', '2026-07-29', 125, 5.50),
    (23, 'B-204', 'B', '2026-08-29', 140, 5.75),
    (24, 'B-204', 'B', '2026-09-29', 130, 5.75),
    -- Wing C (4 flats x 3 months)
    (25, 'C-301', 'C', '2026-07-28', 205, 6.25),
    (26, 'C-301', 'C', '2026-08-28', 225, 6.50),
    (27, 'C-301', 'C', '2026-09-28', 215, 6.50),
    (28, 'C-302', 'C', '2026-07-28', 360, 7.25),
    (29, 'C-302', 'C', '2026-08-28', 385, 7.50),
    (30, 'C-302', 'C', '2026-09-28', 340, 7.25),
    (31, 'C-303', 'C', '2026-07-29', 110, 5.50),
    (32, 'C-303', 'C', '2026-08-29', 135, 5.75),
    (33, 'C-303', 'C', '2026-09-29', 120, 5.75),
    (34, 'C-304', 'C', '2026-07-29', 275, 6.75),
    (35, 'C-304', 'C', '2026-08-29', 300, 7.00),
    (36, 'C-304', 'C', '2026-09-29', 260, 6.75);

-- Task 2: View v_monthly_flat_bill (36 rows)
CREATE OR REPLACE VIEW v_monthly_flat_bill AS
SELECT
    flat_no,
    wing,
    MONTH(reading_date) AS bill_month,
    units_kwh,
    ROUND(units_kwh * rate_per_unit, 2) AS bill_amount_inr
FROM meter_readings;

SELECT * FROM v_monthly_flat_bill;

-- Task 3: Updatable simple view v_wing_a_readings (Wing A only)
CREATE OR REPLACE VIEW v_wing_a_readings AS
SELECT reading_id, flat_no, wing, reading_date, units_kwh, rate_per_unit
FROM meter_readings
WHERE wing = 'A';

-- Update one Wing A reading through the view and verify in the base table
UPDATE v_wing_a_readings
SET units_kwh = 215
WHERE reading_id = 1;

SELECT reading_id, flat_no, wing, reading_date, units_kwh, rate_per_unit
FROM meter_readings
WHERE reading_id = 1;

-- Task 4: Dashboard summary view v_wing_summary using GROUP BY
CREATE OR REPLACE VIEW v_wing_summary AS
SELECT
    wing,
    SUM(units_kwh) AS total_units,
    ROUND(AVG(units_kwh * rate_per_unit), 2) AS avg_bill_inr
FROM meter_readings
GROUP BY wing;

SELECT * FROM v_wing_summary;

-- Updating an aggregated view fails in MySQL with ERROR 1288 (HY000):
-- The target table v_wing_summary of the UPDATE is not updatable
-- UPDATE v_wing_summary SET total_units = 3000 WHERE wing = 'A';

-- Confirm all three views exist
SHOW FULL TABLES WHERE Table_type = 'VIEW';
