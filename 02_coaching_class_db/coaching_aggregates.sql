-- Session 6: Aggregate Functions (SUM, COUNT, AVG, MIN, MAX, ROUND)

USE coaching_class_db;

-- Task 1: Overall summary across all 30 papers
SELECT
    COUNT(*) AS total_papers,
    SUM(marks_out_of_100) AS total_marks,
    ROUND(AVG(marks_out_of_100), 2) AS avg_marks,
    MIN(marks_out_of_100) AS lowest_mark,
    MAX(marks_out_of_100) AS highest_mark
FROM class_marks;

-- Task 2a: Evening batch attendance summary (average rounded to 1 decimal)
SELECT
    MIN(attendance_pct) AS lowest_attendance_pct,
    MAX(attendance_pct) AS highest_attendance_pct,
    ROUND(AVG(attendance_pct), 1) AS avg_attendance_pct
FROM class_marks
WHERE batch = 'Evening';

-- Task 2b: Count of papers in the whole table scoring below 35
SELECT COUNT(*) AS papers_below_35
FROM class_marks
WHERE marks_out_of_100 < 35;

-- Task 3: Percentage of papers scoring 75 or more, rounded to 2 decimals
SELECT ROUND(AVG(marks_out_of_100 >= 75) * 100, 2) AS distinction_pct
FROM class_marks;
