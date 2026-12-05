
-- =====================================
-- OLIST E-COMMERCE ANALYTICAL QUERIES
-- =====================================

-- 1. Total Orders
SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;

-- 2. Total Sales
SELECT ROUND(SUM(price)::numeric, 2) AS total_sales
FROM olist_order_items_dataset;

-- 3. Average Order Value
SELECT ROUND(
    SUM(price)::numeric / COUNT(DISTINCT order_id), 2
) AS average_order_value
FROM olist_order_items_dataset;

-- 4. Order Status Analysis
SELECT order_status, COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;

-- 5. Payment Type Analysis
SELECT payment_type, COUNT(*) AS total_transactions
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_transactions DESC;

-- 6. Average Customer Review
SELECT ROUND(AVG(review_score)::numeric, 2) AS average_review
FROM olist_order_reviews_dataset;

-- 7. Top 10 Selling Products
SELECT product_id, COUNT(*) AS items_sold
FROM olist_order_items_dataset
GROUP BY product_id
ORDER BY items_sold DESC
LIMIT 10;
