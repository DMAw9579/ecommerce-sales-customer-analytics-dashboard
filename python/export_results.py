import psycopg2
import pandas as pd

# Database connection
conn = psycopg2.connect(
    dbname="ecommerce_analytics",
    user="postgres",
    password="5767",
    host="localhost",
    port="5432"
)

# All queries in a dictionary
queries = {
    "1_Total_Revenue_Orders_Overview": """
        SELECT 
            COUNT(DISTINCT fo.order_id) AS total_orders,
            COUNT(DISTINCT fo.customer_id) AS total_customers,
            SUM(fo.total_amount) AS total_revenue,
            AVG(fo.total_amount) AS avg_order_value
        FROM analytics.fact_orders fo;
    """,

    "2_Monthly_Revenue_Trend": """
        SELECT DATE_TRUNC('month', order_date) AS month, 
               COUNT(DISTINCT order_id) AS total_orders,
               SUM(total_amount) AS revenue
        FROM analytics.fact_orders
        GROUP BY month
        ORDER BY month;
    """,

    "3_Top_10_Best_Selling_Products": """
        SELECT p.name, p.category,
               SUM(oi.qty) AS total_units_sold,
               SUM(oi.line_total) AS revenue
        FROM analytics.fact_order_items oi
        INNER JOIN analytics.dim_products p ON oi.product_id = p.product_id
        GROUP BY p.name, p.category
        ORDER BY revenue DESC
        LIMIT 10;
    """,

    "4_Top_5_Customers_Lifetime_Value": """
        SELECT c.customer_id, c.email,
               SUM(fo.total_amount) AS lifetime_value,
               COUNT(DISTINCT fo.order_id) AS total_orders
        FROM analytics.fact_orders fo
        JOIN analytics.dim_customers c ON fo.customer_id = c.customer_id
        GROUP BY c.customer_id, c.email
        ORDER BY lifetime_value DESC
        LIMIT 5;
    """,

    "5_Repeat_vs_OneTime_Customers": """
        WITH customer_orders AS (
            SELECT customer_id, COUNT(order_id) AS order_count
            FROM analytics.fact_orders
            GROUP BY customer_id
        )
        SELECT 
            SUM(CASE WHEN order_count = 1 THEN 1 ELSE 0 END) AS one_time_customers,
            SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
            COUNT(*) AS total_customers,
            ROUND(100.0 * SUM(CASE WHEN order_count = 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS one_time_customer_percentage,
            ROUND(100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_customer_percentage
        FROM customer_orders;
    """,

    "6_Revenue_by_Category": """
        SELECT p.category,
               COUNT(DISTINCT oi.order_id) AS total_orders,
               SUM(oi.qty) AS total_units_sold,
               SUM(oi.line_total) AS revenue
        FROM analytics.fact_order_items oi
        JOIN analytics.dim_products p ON oi.product_id = p.product_id
        GROUP BY p.category
        ORDER BY revenue DESC;
    """,

    "7_Payment_Method_Analysis": """
        SELECT payment_method,
               COUNT(*) AS total_orders,
               SUM(total_amount) AS total_revenue,
               ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM analytics.fact_orders), 2) AS percentage_of_orders
        FROM analytics.fact_orders
        GROUP BY payment_method
        ORDER BY total_orders DESC;
    """,

    "8_Promo_Code_Effectiveness": """
        SELECT 
            CASE WHEN promo_code IS NULL OR promo_code = '' OR promo_code = 'No Promo' THEN 'No Promo'
                ELSE 'Used Promo' END AS promo_usage,
            COUNT(*) AS total_orders,
            SUM(total_amount) AS total_revenue,
            AVG(total_amount) AS avg_order_value
        FROM analytics.fact_orders
        GROUP BY promo_usage;
    """,

    "9_Customer_Acquisition_Trend": """
        SELECT DATE_TRUNC('month', signup_date) AS month,
               COUNT(*) AS new_customers
        FROM analytics.dim_customers
        GROUP BY month
        ORDER BY month;
    """,

    "10_Churn_Analysis_Inactive_Customers": """
        WITH last_order AS (
            SELECT customer_id, MAX(order_date) AS last_order_date
            FROM analytics.fact_orders
            GROUP BY customer_id
        )
        SELECT COUNT(*) AS inactive_customers
        FROM last_order
        WHERE last_order_date < NOW() - INTERVAL '6 months';
    """,

    "11_Order_Status_Breakdown": """
        SELECT status,
               COUNT(*) AS total_orders,
               ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM analytics.fact_orders), 2) AS percentage
        FROM analytics.fact_orders
        GROUP BY status;
    """,

    "12_Revenue_per_Customer_Segment": """
        WITH cust_orders AS (
            SELECT customer_id, COUNT(order_id) AS order_count, SUM(total_amount) AS revenue
            FROM analytics.fact_orders
            GROUP BY customer_id
        )
        SELECT CASE 
                 WHEN order_count = 1 THEN 'One-time'
                 WHEN order_count BETWEEN 2 AND 5 THEN 'Repeat (2-5)'
                 ELSE 'Loyal (5+)' 
               END AS customer_segment,
               COUNT(*) AS num_customers,
               SUM(revenue) AS total_revenue,
               AVG(revenue) AS avg_revenue_per_customer
        FROM cust_orders
        GROUP BY customer_segment;
    """,

    "13_Category_Trends_Over_Time": """
        SELECT DATE_TRUNC('month', f.order_date) AS month,
               p.category,
               SUM(oi.line_total) AS revenue
        FROM analytics.fact_order_items oi
        JOIN analytics.fact_orders f ON oi.order_id = f.order_id
        JOIN analytics.dim_products p ON oi.product_id = p.product_id
        GROUP BY month, p.category
        ORDER BY month, revenue DESC;
    """,

    "14_Return_Rate_by_Category": """
        SELECT p.category,
               COUNT(CASE WHEN f.status = 'Returned' THEN 1 END) AS returned_orders,
               COUNT(*) AS total_orders,
               ROUND(100.0 * COUNT(CASE WHEN f.status = 'Returned' THEN 1 END) / COUNT(*), 2) AS return_rate
        FROM analytics.fact_orders f
        JOIN analytics.fact_order_items oi ON f.order_id = oi.order_id
        JOIN analytics.dim_products p ON oi.product_id = p.product_id
        GROUP BY p.category
        ORDER BY return_rate DESC;
    """,

    "15_AOV_by_Payment_Method": """
        SELECT payment_method,
               AVG(total_amount) AS avg_order_value,
               COUNT(*) AS total_orders
        FROM analytics.fact_orders
        GROUP BY payment_method
        ORDER BY avg_order_value DESC;
    """,

    "16_Avg_Delivery_Basket_Size": """
        SELECT ROUND(AVG(item_count),2) AS avg_items_per_order
        FROM (
            SELECT order_id, SUM(qty) AS item_count
            FROM analytics.fact_order_items
            GROUP BY order_id
        ) t;
    """,

    "17_Seasonal_Sales_Patterns": """
        SELECT 
            EXTRACT(MONTH FROM order_date) AS month_number,
            TO_CHAR(order_date, 'Month') AS month,
            SUM(total_amount) AS revenue
        FROM analytics.fact_orders
        GROUP BY month_number, month
        ORDER BY month_number;

    """,

    "18_Profitability": """
        SELECT SUM(oi.line_total) AS total_revenue,
               SUM(oi.line_total * 0.25) AS estimated_profit
        FROM analytics.fact_order_items oi;
    """
}

# --- Run queries and export ---
all_results = []

with pd.ExcelWriter("results/kpis_raw_results.xlsx", engine="xlsxwriter") as writer:
    for name, query in queries.items():
        df = pd.read_sql(query, conn)
        
        # Check for datetime columns and make them timezone-unaware
        for col in df.select_dtypes(include=['datetimetz']).columns:
            df[col] = df[col].dt.tz_localize(None)

        df.to_excel(writer, sheet_name=name[:30], index=False)  # sheet names max 31 chars
        df.insert(0, "Metric", name)  # add label for CSV
        all_results.append(df)
conn.close()
print("✅ Export complete: results/kpis_raw_results.xlsx (18 sheets)")