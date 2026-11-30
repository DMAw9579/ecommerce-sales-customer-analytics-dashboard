-- schema
CREATE SCHEMA IF NOT EXISTS analytics;
SET search_path TO analytics, public;

-- Staging tables (raw CSV load)
CREATE TABLE IF NOT EXISTS stg_customers (
  customer_id TEXT,
  email TEXT,
  signup_date TEXT,
  city TEXT,
  country TEXT
);

CREATE TABLE IF NOT EXISTS stg_products (
  product_id TEXT,
  name TEXT,
  category TEXT,
  brand TEXT,
  price TEXT
);

CREATE TABLE IF NOT EXISTS stg_orders (
  order_id TEXT,
  customer_id TEXT,
  order_date TEXT,
  status TEXT,
  total_amount TEXT,
  payment_method TEXT,
  promo_code TEXT
);

CREATE TABLE IF NOT EXISTS stg_order_items (
  order_item_id TEXT,
  order_id TEXT,
  product_id TEXT,
  qty TEXT,
  unit_price TEXT
);

-- Final analytics tables
CREATE TABLE IF NOT EXISTS dim_customers (
  customer_id TEXT PRIMARY KEY,
  email TEXT,
  signup_date DATE,
  city TEXT,
  country TEXT
);

CREATE TABLE IF NOT EXISTS dim_products (
  product_id TEXT PRIMARY KEY,
  name TEXT,
  category TEXT,
  brand TEXT,
  price NUMERIC(10,2)
);

CREATE TABLE IF NOT EXISTS fact_orders (
  order_id TEXT PRIMARY KEY,
  customer_id TEXT REFERENCES dim_customers(customer_id),
  order_date TIMESTAMP,
  status TEXT,
  total_amount NUMERIC(12,2),
  payment_method TEXT,
  promo_code TEXT
);

CREATE TABLE IF NOT EXISTS fact_order_items (
  order_item_id TEXT PRIMARY KEY,
  order_id TEXT REFERENCES fact_orders(order_id),
  product_id TEXT REFERENCES dim_products(product_id),
  qty INT,
  unit_price NUMERIC(10,2),
  line_total NUMERIC(12,2)
);



TRUNCATE TABLE analytics.stg_customers;
TRUNCATE TABLE analytics.stg_products;
TRUNCATE TABLE analytics.stg_orders;
TRUNCATE TABLE analytics.stg_order_items;
TRUNCATE TABLE analytics.dim_customers CASCADE; -- CASCADE is needed because of foreign key constraints
TRUNCATE TABLE analytics.dim_products CASCADE;
TRUNCATE TABLE analytics.fact_orders CASCADE;
TRUNCATE TABLE analytics.fact_order_items CASCADE
