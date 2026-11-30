-- 1. Total Revenue & Orders Overview
-- Goal: How much revenue have we generated so far, and how many orders/customers do we have?

-- 1. Overall KPIs

SELECT 
    COUNT(DISTINCT fo.order_id) AS total_orders,
    COUNT(DISTINCT fo.customer_id) AS total_customers,
    SUM(fo.total_amount) AS total_revenue,
    AVG(fo.total_amount) AS avg_order_value
FROM analytics.fact_orders fo;


-- 2. Monthly Revenue Trend

SELECT 
    DATE_FORMAT(order_date, '%Y-%m-01') AS month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_amount) AS revenue
FROM analytics.fact_orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m-01')
ORDER BY month;


-- 3. Top 10 Best-Selling Products by Revenue

SELECT 
    p.name,
    p.category,
    SUM(oi.qty) AS total_units_sold,
    SUM(oi.line_total) AS revenue
FROM analytics.fact_order_items oi
INNER JOIN analytics.dim_products p 
    ON oi.product_id = p.product_id
GROUP BY p.name, p.category
ORDER BY revenue DESC
LIMIT 10;


-- 4. Top 5 Customers by Lifetime Value

SELECT 
    c.customer_id,
    c.email,
    SUM(fo.total_amount) AS lifetime_value,
    COUNT(DISTINCT fo.order_id) AS total_orders
FROM analytics.fact_orders fo
JOIN analytics.dim_customers c 
    ON fo.customer_id = c.customer_id
GROUP BY c.customer_id, c.email
ORDER BY lifetime_value DESC
LIMIT 5;


-- 5. Repeat vs One-Time Customers

WITH customer_orders AS (
    SELECT 
        customer_id,
        COUNT(order_id) AS order_count
    FROM analytics.fact_orders
    GROUP BY customer_id
)
SELECT 
    SUM(CASE WHEN order_count = 1 THEN 1 ELSE 0 END) AS one_time_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    COUNT(*) AS total_customers,
    ROUND(
        100.0 * SUM(CASE WHEN order_count = 1 THEN 1 ELSE 0 END) 
        / COUNT(*), 2
    ) AS one_time_customer_percentage,
    ROUND(
        100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) 
        / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM customer_orders;


-- 6. Revenue by Category

SELECT 
    p.category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.qty) AS total_units_sold,
    SUM(oi.line_total) AS revenue
FROM analytics.fact_order_items oi
JOIN analytics.dim_products p 
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- 7. Payment Method Analysis

SELECT 
    payment_method,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_revenue,
    ROUND(
        100.0 * COUNT(*) / 
        (SELECT COUNT(*) FROM analytics.fact_orders), 
        2
    ) AS percentage_of_orders
FROM analytics.fact_orders
GROUP BY payment_method
ORDER BY total_orders DESC;


-- 8. Promo Code Effectiveness

SELECT 
    CASE 
        WHEN promo_code IS NULL 
             OR promo_code = '' 
             OR promo_code = 'No Promo' 
        THEN 'No Promo'
        ELSE 'Used Promo'
    END AS promo_usage,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_order_value
FROM analytics.fact_orders
GROUP BY promo_usage;


-- 9. Customer Acquisition Trend

SELECT 
    DATE_FORMAT(signup_date, '%Y-%m-01') AS month,
    COUNT(*) AS new_customers
FROM analytics.dim_customers
GROUP BY DATE_FORMAT(signup_date, '%Y-%m-01')
ORDER BY month;


-- 10. Churn Analysis
-- Customers who haven't ordered in the last 6 months

WITH last_order AS (
    SELECT 
        customer_id,
        MAX(order_date) AS last_order_date
    FROM analytics.fact_orders
    GROUP BY customer_id
)
SELECT 
    COUNT(*) AS inactive_customers
FROM last_order
WHERE last_order_date < NOW() - INTERVAL 6 MONTH;


-- 11. Order Status Breakdown

SELECT 
    status,
    COUNT(*) AS total_orders,
    ROUND(
        100.0 * COUNT(*) / 
        (SELECT COUNT(*) FROM analytics.fact_orders), 
        2
    ) AS percentage
FROM analytics.fact_orders
GROUP BY status;


-- 12. Revenue per Customer Segment

WITH cust_orders AS (
    SELECT 
        customer_id,
        COUNT(order_id) AS order_count,
        SUM(total_amount) AS revenue
    FROM analytics.fact_orders
    GROUP BY customer_id
)
SELECT 
    CASE 
        WHEN order_count = 1 THEN 'One-time'
        WHEN order_count BETWEEN 2 AND 5 THEN 'Repeat (2-5)'
        ELSE 'Loyal (5+)'
    END AS customer_segment,
    COUNT(*) AS num_customers,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS avg_revenue_per_customer
FROM cust_orders
GROUP BY customer_segment;


-- 13. Category Trends Over Time

SELECT 
    DATE_FORMAT(f.order_date, '%Y-%m-01') AS month,
    p.category,
    SUM(oi.line_total) AS revenue
FROM analytics.fact_order_items oi
JOIN analytics.fact_orders f 
    ON oi.order_id = f.order_id
JOIN analytics.dim_products p 
    ON oi.product_id = p.product_id
GROUP BY DATE_FORMAT(f.order_date, '%Y-%m-01'), p.category
ORDER BY month, revenue DESC;


-- 14. Return Rate by Category

SELECT 
    p.category,
    COUNT(CASE WHEN f.status = 'Returned' THEN 1 END) AS returned_orders,
    COUNT(*) AS total_orders,
    ROUND(
        100.0 * COUNT(CASE WHEN f.status = 'Returned' THEN 1 END) 
        / COUNT(*), 
        2
    ) AS return_rate
FROM analytics.fact_orders f
JOIN analytics.fact_order_items oi 
    ON f.order_id = oi.order_id
JOIN analytics.dim_products p 
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY return_rate DESC;


-- 15. Average Order Value by Payment Method

SELECT
    payment_method,
    AVG(total_amount) AS avg_order_value,
    COUNT(*) AS total_orders
FROM analytics.fact_orders
GROUP BY payment_method
ORDER BY avg_order_value DESC;


-- 16. Average Delivery Basket Size

SELECT 
    ROUND(AVG(item_count), 2) AS avg_items_per_order
FROM (
    SELECT 
        order_id,
        SUM(qty) AS item_count
    FROM analytics.fact_order_items
    GROUP BY order_id
) t;


-- 17. Seasonal Sales Patterns

SELECT 
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month,
    SUM(total_amount) AS revenue
FROM analytics.fact_orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_number;


-- 18. Profitability / Estimated Gross Profit

SELECT 
    SUM(oi.line_total) AS gross_sales,
    SUM(oi.line_total * 0.25) AS estimated_profit
FROM analytics.fact_order_items oi;