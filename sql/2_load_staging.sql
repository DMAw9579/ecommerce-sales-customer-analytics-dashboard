-- load data into staging
copy analytics.stg_customers FROM 'F:\Data Analytics\Projects\ecommerce-analytics\data\customers.csv' DELIMITER ',' CSV HEADER;
copy analytics.stg_products FROM 'F:\Data Analytics\Projects\ecommerce-analytics\data\products.csv' DELIMITER ',' CSV HEADER;
copy analytics.stg_orders FROM 'F:\Data Analytics\Projects\ecommerce-analytics\data\orders.csv' DELIMITER ',' CSV HEADER;
copy analytics.stg_order_items FROM 'F:\Data Analytics\Projects\ecommerce-analytics\data\order_items.csv' DELIMITER ',' CSV HEADER;


-- Verify staging tables:

SELECT COUNT(*) FROM analytics.stg_customers;
SELECT COUNT(*) FROM analytics.stg_products;
SELECT COUNT(*) FROM analytics.stg_orders;
SELECT COUNT(*) FROM analytics.stg_order_items;

SELECT * FROM analytics.stg_customers LIMIT 5;
SELECT * FROM analytics.stg_orders LIMIT 5;
SELECT * FROM analytics.stg_products LIMIT 5;
SELECT * FROM analytics.stg_order_items LIMIT 5;

