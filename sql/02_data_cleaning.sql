
-- =====================================
-- OLIST E-COMMERCE DATA CLEANING
-- =====================================

-- 1. Check total number of orders
SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;

-- 2. Check missing customer IDs
SELECT COUNT(*) AS missing_customer_ids
FROM olist_orders_dataset
WHERE customer_id IS NULL;

-- 3. Check order status distribution
SELECT order_status, COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status;

-- 4. Check duplicate order IDs
SELECT order_id, COUNT(*) AS duplicate_count
FROM olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 5. Check missing product prices
SELECT COUNT(*) AS missing_prices
FROM olist_order_items_dataset
WHERE price IS NULL;
