-- Session 1: Introduction to Databases & Installation
-- Fictional Kirana Shop: Shree Ganesh Kirana Store
-- Complete clean-start setup script for kirana_store_db

DROP DATABASE IF EXISTS kirana_store_db;
CREATE DATABASE kirana_store_db;
USE kirana_store_db;

-- Task 1: Create products table and insert 12 products across 4 categories
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price_inr DECIMAL(8, 2) NOT NULL,
    stock_qty INT NOT NULL
);

INSERT INTO products (product_id, product_name, category, unit_price_inr, stock_qty) VALUES
    (1, 'Toor Dal (1 kg)', 'Pulses', 165.00, 40),
    (2, 'Moong Dal (1 kg)', 'Pulses', 135.00, 15),
    (3, 'Chana Dal (1 kg)', 'Pulses', 95.00, 32),
    (4, 'Basmati Rice (5 kg)', 'Grains', 580.00, 12),
    (5, 'Sona Masoori Rice (1 kg)', 'Grains', 72.00, 50),
    (6, 'Chakki Atta (5 kg)', 'Grains', 240.00, 18),
    (7, 'Mustard Oil (1 L)', 'Oils', 180.00, 25),
    (8, 'Groundnut Oil (5 L)', 'Oils', 640.00, 8),
    (9, 'Sunflower Oil (1 L)', 'Oils', 145.00, 30),
    (10, 'Masala Roasted Peanuts (200 g)', 'Snacks', 45.00, 60),
    (11, 'Aloo Bhujia (200 g)', 'Snacks', 55.00, 14),
    (12, 'Parle-G Family Pack', 'Snacks', 25.00, 75);

-- Task 2: Create sales table and insert 15 sales rows (1-5 October 2026)
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    sale_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO sales (product_id, quantity, sale_date) VALUES
    (1, 2, '2026-10-01'),
    (12, 5, '2026-10-01'),
    (5, 3, '2026-10-01'),
    (2, 2, '2026-10-02'),
    (4, 1, '2026-10-02'),
    (10, 6, '2026-10-02'),
    (7, 2, '2026-10-02'),
    (3, 4, '2026-10-03'),
    (6, 1, '2026-10-03'),
    (11, 8, '2026-10-03'),
    (8, 1, '2026-10-04'),
    (9, 3, '2026-10-04'),
    (12, 10, '2026-10-04'),
    (1, 3, '2026-10-05'),
    (5, 4, '2026-10-05');

-- Task 3: Verification queries
SHOW TABLES;
DESCRIBE products;
DESCRIBE sales;
SELECT * FROM products;
SELECT * FROM sales;
