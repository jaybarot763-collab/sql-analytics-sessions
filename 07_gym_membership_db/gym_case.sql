-- Session 17: CASE WHEN (Conditional Logic & Binning)
-- Database: gym_membership_db

USE gym_membership_db;

-- Task 1: Create gym_activity and insert 15 rows (one per member)
DROP TABLE IF EXISTS gym_activity;
CREATE TABLE gym_activity (
    member_id INT PRIMARY KEY,
    visits_last_30_days INT NOT NULL,
    monthly_fee_inr INT NOT NULL,
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- visits: 0 to 28 (4 rows < 4, 4 rows >= 16) | fees: 800 to 2,500 across Basic/Standard/Premium
INSERT INTO gym_activity (member_id, visits_last_30_days, monthly_fee_inr) VALUES
    (1,   0,  800),
    (2,   2,  950),
    (3,  20, 2200),
    (4,   3, 1100),
    (5,   5, 1350),
    (6,  14, 1800),
    (7,  24, 2500),
    (8,   6, 1200),
    (9,  28, 2400),
    (10, 10, 1500),
    (11, 16, 1950),
    (12,  1, 1000),
    (13, 12, 1650),
    (14,  7, 1799),
    (15,  9, 1400);

-- Task 2: Engagement classification using CASE WHEN (highest threshold first; 15 rows)
SELECT
    member_id,
    CASE
        WHEN visits_last_30_days >= 16 THEN 'Regular'
        WHEN visits_last_30_days >= 8  THEN 'Occasional'
        ELSE 'Dormant'
    END AS engagement
FROM gym_activity
ORDER BY member_id;

-- Task 3: Bin monthly_fee_inr into Basic / Standard / Premium and aggregate with GROUP BY
SELECT
    CASE
        WHEN monthly_fee_inr < 1200 THEN 'Basic'
        WHEN monthly_fee_inr BETWEEN 1200 AND 1799 THEN 'Standard'
        ELSE 'Premium'
    END AS fee_tier,
    COUNT(*) AS member_count,
    SUM(monthly_fee_inr) AS total_fees_inr
FROM gym_activity
GROUP BY fee_tier
ORDER BY MIN(monthly_fee_inr);

-- Task 4: Join members and gym_activity for churn risk label sorted by visits ASC
SELECT
    m.member_name,
    CASE
        WHEN ga.visits_last_30_days < 4 THEN 'Churn Risk'
        WHEN ga.visits_last_30_days < 8 THEN 'Watch'
        ELSE 'Healthy'
    END AS risk_label
FROM members m
INNER JOIN gym_activity ga
    ON m.member_id = ga.member_id
ORDER BY ga.visits_last_30_days ASC, m.member_id ASC;
