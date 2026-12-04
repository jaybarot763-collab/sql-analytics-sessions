-- Session 4: Wildcards & Pattern Matching
-- Database: coaching_class_db

DROP DATABASE IF EXISTS coaching_class_db;
CREATE DATABASE coaching_class_db;
USE coaching_class_db;

CREATE TABLE class_marks (
    mark_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    batch VARCHAR(30) NOT NULL,
    subject VARCHAR(30) NOT NULL,
    marks_out_of_100 INT NOT NULL,
    attendance_pct INT NOT NULL,
    exam_date DATE NOT NULL
);

INSERT INTO class_marks (mark_id, student_name, batch, subject, marks_out_of_100, attendance_pct, exam_date) VALUES
    (1,  'Aarav',    'Morning', 'Maths',   88, 92, '2026-09-05'),
    (2,  'Aarav',    'Morning', 'Science', 82, 90, '2026-09-12'),
    (3,  'Aarav',    'Morning', 'English', 76, 88, '2026-09-20'),
    (4,  'Ananya',   'Morning', 'Maths',   78, 85, '2026-09-05'),
    (5,  'Ananya',   'Morning', 'Science', 72, 84, '2026-09-12'),
    (6,  'Ananya',   'Morning', 'English', 80, 86, '2026-10-03'),
    (7,  'Harsh',    'Morning', 'Maths',   64, 72, '2026-09-05'),
    (8,  'Harsh',    'Morning', 'Science', 58, 70, '2026-08-18'),
    (9,  'Harsh',    'Morning', 'English', 62, 75, '2026-09-20'),
    (10, 'Priyanka', 'Morning', 'Maths',   95, 98, '2026-08-15'),
    (11, 'Priyanka', 'Morning', 'Science', 91, 96, '2026-09-12'),
    (12, 'Priyanka', 'Morning', 'English', 85, 94, '2026-10-10'),
    (13, 'Aditi',    'Evening', 'Maths',   68, 80, '2026-09-06'),
    (14, 'Aditi',    'Evening', 'Science', 74, 82, '2026-09-14'),
    (15, 'Aditi',    'Evening', 'English', 79, 81, '2026-09-22'),
    (16, 'Roshni',   'Evening', 'Maths',   42, 62, '2026-08-20'),
    (17, 'Roshni',   'Evening', 'Science', 55, 68, '2026-09-14'),
    (18, 'Roshni',   'Evening', 'English', 65, 70, '2026-09-22'),
    (19, 'Vikram',   'Evening', 'Maths',   28, 55, '2026-08-20'),
    (20, 'Vikram',   'Evening', 'Science', 39, 58, '2026-09-14'),
    (21, 'Vikram',   'Evening', 'English', 48, 60, '2026-10-15'),
    (22, 'Aryan',    'Weekend', 'Maths',   98, 95, '2026-09-07'),
    (23, 'Aryan',    'Weekend', 'Science', 84, 91, '2026-09-19'),
    (24, 'Aryan',    'Weekend', 'English', 75, 89, '2026-09-26'),
    (25, 'Nisha',    'Weekend', 'Maths',   76, 83, '2026-09-07'),
    (26, 'Nisha',    'Weekend', 'Science', 69, 79, '2026-09-19'),
    (27, 'Nisha',    'Weekend', 'English', 71, 81, '2026-10-25'),
    (28, 'Devika',   'Weekend', 'Maths',   52, 66, '2026-08-25'),
    (29, 'Devika',   'Weekend', 'Science', 60, 72, '2026-09-19'),
    (30, 'Devika',   'Weekend', 'English', 58, 74, '2026-10-31');
