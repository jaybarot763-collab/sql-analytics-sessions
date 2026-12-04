-- Session 10: UNION & UNION ALL
-- Fictional College Fest: Udaan 2026
-- Database: fest_registrations_db

DROP DATABASE IF EXISTS fest_registrations_db;
CREATE DATABASE fest_registrations_db;
USE fest_registrations_db;

-- Task 1: Create online_registrations and counter_registrations
CREATE TABLE online_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    college VARCHAR(100) NOT NULL,
    event_name VARCHAR(80) NOT NULL,
    fee_inr DECIMAL(8, 2) NOT NULL,
    reg_date DATE NOT NULL
);

CREATE TABLE counter_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    college VARCHAR(100) NOT NULL,
    event_name VARCHAR(80) NOT NULL,
    fee_inr DECIMAL(8, 2) NOT NULL,
    reg_date DATE NOT NULL
);

-- 12 online registrations (IDs 1-4 are the 4 duplicate student+college+event pairs also in counter_registrations)
INSERT INTO online_registrations (reg_id, student_name, college, event_name, fee_inr, reg_date) VALUES
    (101, 'Aarav Mehta',    'Sunrise Arts College',       'Hackathon',      500.00, '2026-10-01'),
    (102, 'Diya Patel',     'Horizon Commerce Institute', 'Quiz Mania',     150.00, '2026-10-01'),
    (103, 'Kabir Shah',     'Silver Oak Tech College',    'Code Sprint',    300.00, '2026-10-02'),
    (104, 'Meera Desai',    'Crestview Science Academy',  'Poster Design',  200.00, '2026-10-02'),
    (105, 'Rohan Joshi',    'Sunrise Arts College',       'Solo Singing',   250.00, '2026-10-03'),
    (106, 'Ananya Iyer',    'Horizon Commerce Institute', 'Debate Cup',     100.00, '2026-10-03'),
    (107, 'Vivaan Nair',    'Silver Oak Tech College',    'Robo Race',      450.00, '2026-10-04'),
    (108, 'Sneha Verma',    'Crestview Science Academy',  'Photography',    200.00, '2026-10-04'),
    (109, 'Karan Kulkarni', 'Sunrise Arts College',       'Street Dance',   350.00, '2026-10-05'),
    (110, 'Pooja Trivedi',  'Horizon Commerce Institute', 'Ad Mad Show',    250.00, '2026-10-05'),
    (111, 'Nikhil Rao',     'Silver Oak Tech College',    'Gaming Arena',   400.00, '2026-10-06'),
    (112, 'Tanvi Parmar',   'Crestview Science Academy',  'Treasure Hunt',  150.00, '2026-10-06');

-- 12 counter registrations (first 4 match online_registrations for the same student + college + event)
INSERT INTO counter_registrations (reg_id, student_name, college, event_name, fee_inr, reg_date) VALUES
    (201, 'Aarav Mehta',    'Sunrise Arts College',       'Hackathon',      500.00, '2026-10-02'),
    (202, 'Diya Patel',     'Horizon Commerce Institute', 'Quiz Mania',     150.00, '2026-10-02'),
    (203, 'Kabir Shah',     'Silver Oak Tech College',    'Code Sprint',    300.00, '2026-10-03'),
    (204, 'Meera Desai',    'Crestview Science Academy',  'Poster Design',  200.00, '2026-10-03'),
    (205, 'Siddharth Basu', 'Sunrise Arts College',       'Stand-up Mic',   200.00, '2026-10-04'),
    (206, 'Neha Chawla',    'Horizon Commerce Institute', 'Case Study',     300.00, '2026-10-04'),
    (207, 'Arjun Menon',    'Silver Oak Tech College',    'Drone Challenge',500.00, '2026-10-05'),
    (208, 'Riya Kapoor',    'Crestview Science Academy',  'Rangoli Art',    100.00, '2026-10-05'),
    (209, 'Devansh Modi',   'Sunrise Arts College',       'Chess Blitz',    150.00, '2026-10-06'),
    (210, 'Ishita Saxena',  'Horizon Commerce Institute', 'Mock Stock',     250.00, '2026-10-06'),
    (211, 'Pranav Shetty',  'Silver Oak Tech College',    'UI/UX Sprint',   350.00, '2026-10-07'),
    (212, 'Kriti Solanki',  'Crestview Science Academy',  'Short Film',     400.00, '2026-10-07');

-- Task 2: UNION ALL combining both tables with a source column, sorted by reg_date (expected: 24 rows)
SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Online' AS source
FROM online_registrations
UNION ALL
SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Counter' AS source
FROM counter_registrations
ORDER BY reg_date, reg_id;

-- Task 3: UNION returning unique (student_name, college, event_name) across both tables (expected: 20 rows)
-- Matching UNION ALL row count: 24 rows (4 duplicate registrations deduplicated by UNION)
SELECT student_name, college, event_name
FROM online_registrations
UNION
SELECT student_name, college, event_name
FROM counter_registrations
ORDER BY student_name;

-- Task 4: workshop_registrations with columns in a different order (6 rows)
CREATE TABLE workshop_registrations (
    event_name VARCHAR(80) NOT NULL,
    reg_date DATE NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    fee_inr DECIMAL(8, 2) NOT NULL,
    college VARCHAR(100) NOT NULL,
    reg_id INT PRIMARY KEY
);

INSERT INTO workshop_registrations (event_name, reg_date, student_name, fee_inr, college, reg_id) VALUES
    ('SQL Bootcamp',    '2026-10-01', 'Harshil Dave',   300.00, 'Silver Oak Tech College',    301),
    ('Python AI Lab',   '2026-10-02', 'Nandini Bhatt',  450.00, 'Crestview Science Academy',  302),
    ('Excel Analytics', '2026-10-03', 'Yashwant Rana',  250.00, 'Horizon Commerce Institute', 303),
    ('UI Design Lab',   '2026-10-04', 'Mansi Gohil',    350.00, 'Sunrise Arts College',       304),
    ('Cloud Basics',    '2026-10-05', 'Omkar Kulkarni', 400.00, 'Silver Oak Tech College',    305),
    ('Data Viz Studio', '2026-10-06', 'Priyal Shah',    300.00, 'Horizon Commerce Institute', 306);

-- Combine all 3 tables with UNION ALL using identical column order and source column (expected: 30 rows)
SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Online' AS source
FROM online_registrations
UNION ALL
SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Counter' AS source
FROM counter_registrations
UNION ALL
SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Workshop' AS source
FROM workshop_registrations
ORDER BY reg_date, reg_id;
