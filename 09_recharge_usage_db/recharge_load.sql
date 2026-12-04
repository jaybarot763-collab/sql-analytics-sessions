-- Session 20: Import/Export Data (Load CSV into MySQL)
-- Database: recharge_usage_db

DROP DATABASE IF EXISTS recharge_usage_db;
CREATE DATABASE recharge_usage_db;
USE recharge_usage_db;

CREATE TABLE subscribers (
    subscriber_id VARCHAR(10) PRIMARY KEY,
    circle VARCHAR(30) NOT NULL,
    plan_inr INT NOT NULL,
    data_gb_used DECIMAL(5, 1) NOT NULL,
    recharge_date DATE NOT NULL,
    churned TINYINT NOT NULL
);

-- Enable local_infile if your client is started with --local-infile=1
-- (Alternatively, import recharge_usage.csv via MySQL Workbench Table Data Import Wizard)
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/jayba/.gemini/antigravity/scratch/sql_session_20/recharge_usage.csv'
INTO TABLE subscribers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(subscriber_id, circle, plan_inr, data_gb_used, recharge_date, churned);

SELECT COUNT(*) AS total_subscribers FROM subscribers;
