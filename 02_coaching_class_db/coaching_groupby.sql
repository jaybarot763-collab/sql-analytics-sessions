-- Session 7: GROUP BY & HAVING

USE coaching_class_db;

-- Task 1: Batch summary sorted by avg_marks descending (expected: 3 rows)
SELECT
    batch,
    COUNT(*) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks,
    MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY batch
ORDER BY avg_marks DESC;

-- Task 2: Subject + Batch groups with avg_marks >= 60 and at least 3 papers
-- Groups removed by HAVING compared with the 9 unfiltered groups: 2 groups (Maths-Evening avg 46.0, Science-Evening avg 56.0)
SELECT
    subject,
    batch,
    COUNT(*) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks
FROM class_marks
GROUP BY subject, batch
HAVING AVG(marks_out_of_100) >= 60
   AND COUNT(*) >= 3
ORDER BY subject ASC, avg_marks DESC;

-- Task 3: Papers on or after 2026-09-01 grouped by batch with avg_attendance > 70
SELECT
    batch,
    COUNT(*) AS papers,
    ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE exam_date >= '2026-09-01'
GROUP BY batch
HAVING AVG(attendance_pct) > 70;

-- Task 4: Toppers query (avg_marks >= 70, sorted descending, LIMIT 5)
SELECT
    student_name,
    COUNT(*) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks,
    MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY student_name
HAVING AVG(marks_out_of_100) >= 70
ORDER BY avg_marks DESC
LIMIT 5;
