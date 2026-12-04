-- Session 15: Date Functions
-- Database: gym_membership_db

DROP DATABASE IF EXISTS gym_membership_db;
CREATE DATABASE gym_membership_db;
USE gym_membership_db;

-- Task 1: Create members table and insert 15 fictional members
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    joined_on DATE NOT NULL,
    plan_months INT NOT NULL,
    last_visit DATE NOT NULL
);

-- joined_on: 2025-06-01 to 2026-10-31 | plan_months: 1, 3, 6, or 12 | last_visit: 2026-09-01 to 2026-11-15
-- Members 3, 7, 11, and 14 expire in December 2026 (within 30 days after 2026-11-30)
INSERT INTO members (member_id, member_name, joined_on, plan_months, last_visit) VALUES
    (1,  'Aarav Shah',     '2025-06-05', 12, '2026-09-04'),
    (2,  'Bhavna Patel',   '2025-08-18', 12, '2026-09-12'),
    (3,  'Chirag Mehta',   '2025-12-10', 12, '2026-11-10'),
    (4,  'Divya Desai',    '2026-01-20',  6, '2026-09-18'),
    (5,  'Eshan Joshi',    '2026-03-14',  6, '2026-10-02'),
    (6,  'Forum Trivedi',  '2026-05-01', 12, '2026-11-05'),
    (7,  'Gaurav Nair',    '2026-06-15',  6, '2026-11-12'),
    (8,  'Hetal Parmar',   '2026-07-08',  3, '2026-10-15'),
    (9,  'Ishaan Verma',   '2026-08-05', 12, '2026-11-14'),
    (10, 'Jinal Solanki',  '2026-08-22',  6, '2026-10-28'),
    (11, 'Karan Kulkarni', '2026-09-20',  3, '2026-11-11'),
    (12, 'Lavanya Iyer',   '2026-09-28',  1, '2026-10-25'),
    (13, 'Manan Chauhan',  '2026-10-05',  6, '2026-11-09'),
    (14, 'Nidhi Gohil',    '2026-09-25',  3, '2026-11-15'),
    (15, 'Omkar Bhatt',    '2026-10-31',  3, '2026-11-13');

-- Task 2: Extract join_year, join_month, join_day plus checked_at and today_only (15 rows)
SELECT
    member_name,
    YEAR(joined_on) AS join_year,
    MONTH(joined_on) AS join_month,
    DAY(joined_on) AS join_day,
    NOW() AS checked_at,
    DATE(NOW()) AS today_only
FROM members
ORDER BY member_id;

-- Task 3: Calculate expiry_date and 7-day reminder_date for all 15 members
SELECT
    member_name,
    joined_on,
    plan_months,
    DATE_ADD(joined_on, INTERVAL plan_months MONTH) AS expiry_date,
    DATE_SUB(DATE_ADD(joined_on, INTERVAL plan_months MONTH), INTERVAL 7 DAY) AS reminder_date
FROM members
ORDER BY member_id;

-- Task 4: Members expiring within 30 days after 2026-11-30 using DATEDIFF
SELECT
    member_name,
    joined_on,
    plan_months,
    DATE_ADD(joined_on, INTERVAL plan_months MONTH) AS expiry_date,
    DATEDIFF(DATE_ADD(joined_on, INTERVAL plan_months MONTH), '2026-11-30') AS days_left
FROM members
WHERE DATEDIFF(DATE_ADD(joined_on, INTERVAL plan_months MONTH), '2026-11-30') BETWEEN 1 AND 30
ORDER BY days_left ASC;
