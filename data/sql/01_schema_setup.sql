-- =====================================
-- OLIST E-COMMERCE PROJECT
-- DATABASE SCHEMA SETUP
-- =====================================

-- Create project schema
CREATE SCHEMA IF NOT EXISTS olist;

-- Check available tables
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

-- Database setup completed
