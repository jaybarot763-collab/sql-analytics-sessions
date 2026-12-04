-- Session 5: DISTINCT, ORDER BY, LIMIT

USE coaching_class_db;

-- Task 1a: Unique student names (expected: 10 rows)
SELECT DISTINCT student_name
FROM class_marks;

-- Task 1b: Unique batch and subject pairs (expected: 9 rows)
SELECT DISTINCT batch, subject
FROM class_marks;

-- Task 2: Full leaderboard sorted by marks DESC, then student_name ASC for ties
SELECT student_name, subject, marks_out_of_100
FROM class_marks
ORDER BY marks_out_of_100 DESC, student_name ASC;

-- Task 3: Top 5 Maths papers by marks_out_of_100 (no aggregate functions)
SELECT student_name, batch, subject, marks_out_of_100
FROM class_marks
WHERE subject = 'Maths'
ORDER BY marks_out_of_100 DESC, student_name ASC
LIMIT 5;

-- Task 4a: Page 2 of the full leaderboard (rows 6 to 10)
SELECT student_name, subject, marks_out_of_100
FROM class_marks
ORDER BY marks_out_of_100 DESC, student_name ASC
LIMIT 5 OFFSET 5;

-- Task 4b: 3 lowest attendance_pct papers
SELECT mark_id, student_name, batch, subject, attendance_pct
FROM class_marks
ORDER BY attendance_pct ASC, mark_id ASC
LIMIT 3;
