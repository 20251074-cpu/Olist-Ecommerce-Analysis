-- Olist E-Commerce Analytical Queries

-- 1. Total number of orders
SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;

-- 2. Order status analysis
SELECT order_status, COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;

-- 3. Total sales value
SELECT ROUND(SUM(price)::numeric, 2) AS total_sales
FROM olist_order_items_dataset;

-- 4. Average review score
SELECT ROUND(AVG(review_score)::numeric, 2) AS average_review
FROM olist_order_reviews_dataset;

-- 5. Payment type analysis
SELECT payment_type, COUNT(*) AS transactions
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY transactions DESC;
