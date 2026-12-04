-- Session 21: SQL + Excel Integration (Insert 20 new subscribers S0201-S0220)
-- Database: recharge_usage_db

USE recharge_usage_db;

-- Ensure idempotency if re-run
DELETE FROM subscribers
WHERE subscriber_id BETWEEN 'S0201' AND 'S0220';

INSERT INTO subscribers (subscriber_id, circle, plan_inr, data_gb_used, recharge_date, churned) VALUES
    ('S0201', 'Gujarat',     299, 24.5, '2026-10-02', 0),
    ('S0202', 'Maharashtra', 479, 41.2, '2026-10-04', 1),
    ('S0203', 'Rajasthan',   239, 15.8, '2026-10-05', 0),
    ('S0204', 'MP',          149,  6.4, '2026-10-06', 1),
    ('S0205', 'Gujarat',     719, 53.0, '2026-10-08', 0),
    ('S0206', 'Maharashtra', 299, 28.7, '2026-10-09', 0),
    ('S0207', 'Rajasthan',   479, 36.1, '2026-10-11', 1),
    ('S0208', 'MP',          239, 19.3, '2026-10-12', 0),
    ('S0209', 'Gujarat',     149,  4.9, '2026-10-14', 1),
    ('S0210', 'Maharashtra', 719, 57.6, '2026-10-15', 0),
    ('S0211', 'Rajasthan',   299, 22.0, '2026-10-17', 0),
    ('S0212', 'MP',          479, 39.4, '2026-10-18', 1),
    ('S0213', 'Gujarat',     239, 18.2, '2026-10-20', 0),
    ('S0214', 'Maharashtra', 149,  8.5, '2026-10-21', 1),
    ('S0215', 'Rajasthan',   719, 49.8, '2026-10-23', 0),
    ('S0216', 'MP',          299, 31.0, '2026-10-24', 0),
    ('S0217', 'Gujarat',     479, 44.3, '2026-10-26', 1),
    ('S0218', 'Maharashtra', 239, 14.1, '2026-10-27', 0),
    ('S0219', 'Rajasthan',   149,  5.2, '2026-10-29', 1),
    ('S0220', 'MP',          719, 55.9, '2026-10-30', 0);

SELECT COUNT(*) AS total_subscribers FROM subscribers;
