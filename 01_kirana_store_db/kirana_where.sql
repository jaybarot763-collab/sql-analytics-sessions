/*
 * Shop Name: Shree Ganesh Kirana Store
 * File Purpose: Session 3 - WHERE clause, comparison operators, and logical operators (AND, OR, NOT)
 * Date: 2026-12-03
 */

USE kirana_store_db;

-- Task 1a: Restock alert for products with stock_qty below 20 (expected: 5 rows)
SELECT product_name, category, stock_qty
FROM products
WHERE stock_qty < 20;

-- Task 1b: Products priced at or above 150 INR using >= (expected: 5 rows)
SELECT product_name, category, unit_price_inr
FROM products
WHERE unit_price_inr >= 150;

-- Task 2a: Diwali offer (with parentheses) - Snacks or Oils priced at most 200
-- Row count: 5 rows
SELECT product_id, product_name, category, unit_price_inr
FROM products
WHERE (category = 'Snacks' OR category = 'Oils')
  AND unit_price_inr <= 200;

-- Task 2b: Diwali offer (without parentheses - AND is evaluated before OR)
-- Row count: 5 rows (in our dataset all 3 Snacks are <= 200; if any Snack exceeded 200 it would still match without parentheses)
SELECT product_id, product_name, category, unit_price_inr
FROM products
WHERE category = 'Snacks' OR category = 'Oils'
  AND unit_price_inr <= 200;

-- Task 3a: Sales where sale_date is not 2026-10-02 and quantity is not 1 (using NOT; expected: 9 rows)
SELECT *
FROM sales
WHERE NOT (sale_date = '2026-10-02')
  AND NOT (quantity = 1);

-- Task 3b: Sales where sale_date is not 2026-10-02 and quantity is not 1 (using <>; expected: 9 rows)
SELECT *
FROM sales
WHERE sale_date <> '2026-10-02'
  AND quantity <> 1;
