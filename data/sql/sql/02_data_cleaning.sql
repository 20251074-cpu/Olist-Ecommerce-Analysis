-- Olist E-Commerce Data Cleaning

-- Check total orders
SELECT COUNT(*)
FROM olist_orders_dataset;

-- Check missing customer IDs
SELECT COUNT(*)
FROM olist_orders_dataset
WHERE customer_id IS NULL;

-- Check order status distribution
SELECT order_status, COUNT(*)
FROM olist_orders_dataset
GROUP BY order_status;

-- Check duplicate order IDs
SELECT order_id, COUNT(*)
FROM olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;
