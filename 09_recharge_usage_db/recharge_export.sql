-- Session 20: Export Query Results (Circle & Plan Summary)
-- Database: recharge_usage_db

USE recharge_usage_db;

-- Task 2: Subscriber count and average data_gb_used (rounded to 1 decimal) by circle and plan_inr
SELECT
    circle,
    plan_inr,
    COUNT(*) AS subscriber_count,
    ROUND(AVG(data_gb_used), 1) AS avg_data_gb_used
FROM subscribers
GROUP BY circle, plan_inr
ORDER BY circle ASC, plan_inr ASC;
