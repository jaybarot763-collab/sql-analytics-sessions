/*
 * Shop Name: Shree Ganesh Kirana Store
 * File Purpose: Session 2 - Basic SELECT, FROM, column aliases (AS),
 *               calculated columns, and SQL comments on kirana_store_db
 * Date: 2026-12-03
 */

USE kirana_store_db;

-- Business Question 1: Which items do we sell, what section are they in, and what is each item's price in Rs?
SELECT
    product_name AS Item,
    category AS Section,
    unit_price_inr AS `Price (Rs)`
FROM products;

-- Business Question 2: What is the total stock value of each product, and what will its price be after a 5% hike?
SELECT
    product_name,
    unit_price_inr * stock_qty AS stock_value_inr,
    unit_price_inr * 1.05 AS price_after_5pct_hike
FROM products;

-- Old test query switched off with a # comment
# SELECT product_id, product_name, stock_qty FROM products;

-- Business Question 3: What are all the sales transactions recorded in the store?
SELECT * FROM sales;
