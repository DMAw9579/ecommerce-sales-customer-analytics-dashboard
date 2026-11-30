-- Transform and load data into dimension table dim_customers
INSERT INTO analytics.dim_customers (customer_id, email, signup_date, city, country)
SELECT DISTINCT
    customer_id,
    email,
    NULLIF(signup_date,'')::date AS signup_date,
    city,
    country
FROM analytics.stg_customers
WHERE customer_id IS NOT NULL;


-- Transform and load data into dimension table dim_products
INSERT INTO analytics.dim_products (product_id, name, category, brand, price)
SELECT DISTINCT
    product_id,
    name,
    category,
    brand,
    NULLIF(price,'')::numeric(10,2) AS price
FROM analytics.stg_products
WHERE product_id IS NOT NULL;

-- Transform and load data into fact table fact_orders
INSERT INTO analytics.fact_orders (order_id, customer_id, order_date, status, total_amount, payment_method, promo_code)
SELECT DISTINCT
    order_id,
    customer_id,
    NULLIF(order_date,'')::timestamp AS order_date,
    status,
    NULLIF(total_amount,'')::numeric(12,2) AS total_amount,
    payment_method,
    promo_code
FROM analytics.stg_orders
WHERE order_id IS NOT NULL;

-- Transform and load data into fact table fact_order_items
INSERT INTO analytics.fact_order_items (order_item_id, order_id, product_id, qty, unit_price, line_total)
SELECT DISTINCT
    order_item_id,
    order_id,
    product_id,
    NULLIF(qty,'')::int AS qty,
    NULLIF(unit_price,'')::numeric(10,2) AS unit_price,
    (NULLIF(qty,'')::int * NULLIF(unit_price,'')::numeric(10,2)) AS line_total
FROM analytics.stg_order_items
WHERE order_item_id IS NOT NULL;

-- validate the data load by counting records
SELECT COUNT(*) AS customer_count FROM analytics.dim_customers;
SELECT COUNT(*) AS product_count FROM analytics.dim_products; 
SELECT COUNT(*) AS order_count FROM analytics.fact_orders;
SELECT COUNT(*) AS order_item_count FROM analytics.fact_order_items;


-- validate the data load by sampling records
SELECT * 
FROM analytics.dim_customers 
ORDER BY customer_id
LIMIT 10;

SELECT * 
FROM analytics.dim_products
ORDER BY product_id
LIMIT 10;

SELECT * 
FROM analytics.fact_orders
ORDER BY order_id
LIMIT 10;

SELECT * 
FROM analytics.fact_order_items
ORDER BY order_item_id
LIMIT 10;

