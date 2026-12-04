-- Session 4: Wildcards & Pattern Matching (LIKE, BETWEEN, IN)

USE coaching_class_db;

-- Task 2a: Name search for students whose name starts with 'A' or contains 'sh' anywhere
SELECT student_name, subject, marks_out_of_100
FROM class_marks
WHERE student_name LIKE 'A%'
   OR student_name LIKE '%sh%';

-- Task 2b: Match student names with exactly five letters using _
SELECT student_name, subject, marks_out_of_100
FROM class_marks
WHERE student_name LIKE '_____';

-- Task 3: Papers with marks between 60 and 80 inclusive and exam_date in September 2026
-- Row count: 13 rows
SELECT mark_id, student_name, marks_out_of_100
FROM class_marks
WHERE marks_out_of_100 BETWEEN 60 AND 80
  AND exam_date BETWEEN '2026-09-01' AND '2026-09-30';

-- Task 4: Scholarship shortlist using IN (no OR used)
SELECT mark_id, student_name, batch, subject, marks_out_of_100
FROM class_marks
WHERE subject IN ('Maths', 'Science')
  AND batch IN ('Morning', 'Weekend')
  AND marks_out_of_100 >= 75;
