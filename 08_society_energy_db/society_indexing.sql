-- Session 19: Indexing & Query Optimization
-- Database: society_energy_db

USE society_energy_db;

-- Task 1: Create meter_readings_big and populate 100,000 rows using a recursive CTE
DROP TABLE IF EXISTS meter_readings_big;
CREATE TABLE meter_readings_big (
    reading_id INT PRIMARY KEY,
    flat_no VARCHAR(10) NOT NULL,
    reading_date DATE NOT NULL,
    units_kwh INT NOT NULL
);

SET SESSION cte_max_recursion_depth = 100000;

INSERT INTO meter_readings_big (reading_id, flat_no, reading_date, units_kwh)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 100000
)
SELECT
    n AS reading_id,
    CONCAT(ELT((MOD(n, 200) DIV 50) + 1, 'A', 'B', 'C', 'D'), '-', 101 + MOD(n, 50)) AS flat_no,
    DATE_ADD('2024-01-01', INTERVAL MOD(n, 731) DAY) AS reading_date,
    90 + MOD(n * 37, 361) AS units_kwh
FROM seq;

ANALYZE TABLE meter_readings_big;

-- Task 2: Lookup query before indexing (EXPLAIN shows full table scan)
-- EXPLAIN before index -> type: ALL | key: NULL | rows: 100345
EXPLAIN SELECT * FROM meter_readings_big WHERE flat_no = 'B-107';

-- Task 3: Create idx_flat_no and re-run EXPLAIN on the same lookup query
CREATE INDEX idx_flat_no ON meter_readings_big (flat_no);
ANALYZE TABLE meter_readings_big;

-- EXPLAIN after idx_flat_no -> type: ref | key: idx_flat_no | rows: 500
EXPLAIN SELECT * FROM meter_readings_big WHERE flat_no = 'B-107';
SELECT * FROM meter_readings_big WHERE flat_no = 'B-107';

-- Task 4: Create idx_reading_date and compare non-SARGable vs SARGable October 2025 queries
CREATE INDEX idx_reading_date ON meter_readings_big (reading_date);
ANALYZE TABLE meter_readings_big;

-- Query 4a (YEAR/MONTH on column - cannot use index) -> key: NULL | rows: 100345 (type: ALL)
EXPLAIN SELECT * FROM meter_readings_big WHERE YEAR(reading_date) = 2025 AND MONTH(reading_date) = 10;

-- Query 4b (date range - uses idx_reading_date) -> key: idx_reading_date | rows: 4216 (type: range)
EXPLAIN SELECT * FROM meter_readings_big WHERE reading_date >= '2025-10-01' AND reading_date < '2025-11-01';
