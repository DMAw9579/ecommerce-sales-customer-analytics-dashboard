# E-Commerce Sales & Customer Analytics Dashboard

An end-to-end data analytics portfolio project using Python, PostgreSQL, SQL, Excel, and Power BI to analyze e-commerce sales, customer behavior, product performance, orders, payment methods, promotions, returns, and estimated profitability.

> **Dataset Note:** The datasets included in this project are synthetic sample data generated for analysis. They do not represent real customers, transactions, or company performance. The profitability calculation uses an assumed 25% margin for demonstration purposes.

## 📌 Table of Contents

1. Project Overview
2. Business Problem
3. Project Objectives
4. Business Questions
5. Tools and Technologies
6. Project Workflow
7. Project Folder Structure
8. Dataset Description
9. Data Cleaning and Transformation
10. SQL Analysis and KPIs
11. Power BI Dashboard
12. Installation and Setup
13. How to Run the Project
14. Export KPI Results to Excel
15. Key Skills Demonstrated
16. Limitations and Future Improvements
17. Author

## 1. Project Overview

The E-Commerce Sales & Customer Analytics Dashboard is an end-to-end data analytics project developed to explore sales performance, customer purchasing behavior, product performance, and business KPIs.

The project uses Python to generate and process sample datasets, PostgreSQL to store and transform data, SQL to perform business analysis, and Power BI to create interactive dashboards.

The complete workflow includes data generation, data loading, ETL, SQL analysis, KPI calculation, Excel reporting, and dashboard visualization.

## 2. Business Problem

E-commerce businesses generate large amounts of data through customer registrations, orders, products, payments, and returns.

Without proper analysis, it becomes difficult to understand:

- Which products generate the highest revenue?
- Which customers purchase repeatedly?
- Which product categories perform best?
- How does sales performance change over time?
- Which payment methods are most frequently used?
- What is the order return rate?
- How can business performance be monitored through KPIs?

This project addresses these questions through SQL-based analysis and Power BI visualizations.

## 3. Project Objectives

- Analyze overall e-commerce sales performance.
- Understand customer purchasing patterns.
- Identify top-performing products and categories.
- Calculate important business KPIs.
- Analyze repeat and one-time customers.
- Track monthly and seasonal revenue trends.
- Analyze payment methods, promotions, and returns.
- Develop interactive dashboards for business reporting.

## 4. Business Questions

1. What are the total revenue, orders, and customers?
2. What is the Average Order Value (AOV)?
3. Which months generate the highest revenue?
4. Which products generate the highest sales?
5. Who are the top customers by lifetime spending?
6. What percentage of customers are repeat buyers?
7. Which categories contribute the most revenue?
8. Which payment methods are most popular?
9. How effective are promotional codes?
10. How many customers are inactive based on a six-month rule?
11. What is the distribution of order statuses?
12. Which customer segments generate the most revenue?
13. How do category sales change over time?
14. Which categories have higher return rates?
15. What is the AOV by payment method?
16. What is the average number of items per order?
17. What are the seasonal sales patterns?
18. What is the estimated profit using an assumed 25% margin?

## 5. Tools and Technologies

| Technology | Purpose |
|---|---|
| Python | Data generation and automation |
| Pandas | Data processing and analysis |
| Faker | Synthetic dataset generation |
| PostgreSQL | Database management |
| SQL | Data transformation and KPI analysis |
| Joins and CTEs | Combining and analyzing datasets |
| psycopg2 | Python-PostgreSQL connectivity |
| Excel | KPI result reporting |
| Power BI | Interactive dashboards |
| Git and GitHub | Version control and project hosting |

## 6. Project Workflow

```text
Synthetic Data Generation
          |
          v
      Python + Faker
          |
          v
       CSV Datasets
          |
          v
   PostgreSQL Staging Tables
          |
          v
    SQL Data Transformation
          |
          v
 Analytics Dimension & Fact Tables
          |
          v
       SQL KPI Analysis
          |
          v
    Python + Excel Export
          |
          v
    Power BI Dashboard
          |
          v
 Business Insights & Reporting
```

## 7. Project Folder Structure

```text
ecommerce-analytics-dashboard/
│
├── README.md
├── requirements.txt
├── .env.example
├── .gitignore
│
├── data/
│   ├── customers.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── products.csv
│   └── kpis_raw_results.xlsx
│
├── python/
│   ├── generate_data_realistic.py
│   └── export_results.py
│
├── sql/
│   ├── 1_create_tables.sql
│   ├── 2_load_staging.sql
│   ├── 3_etl_transform.sql
│   └── 4_kpi_queries.sql
│
└── dashboard/
    ├── layouts/
    │   ├── CI_Layout.SVG
    │   ├── ES_Layout.SVG
    │   ├── Fp_Layout.png
    │   ├── Fp_layout.svg
    │   ├── PC_Layout.SVG
    │   ├── Pft_Layout.SVG
    │   └── analytics_Layout.pptx
    │
    └── visuals/
        ├── ecommerce_analytics_dashboard.pbix
        ├── ecommerce_analytics_dashboard.pdf
        └── images/
            ├── home.jpg
            ├── 1_executive_summary.jpg
            ├── 2_customer_insights.jpg
            ├── 3_products_&_categories.jpg
            └── 4_profitability.jpg
```

## 8. Dataset Description

The project includes four main CSV datasets.

| Dataset | Description | Important Columns |
|---|---|---|
| customers.csv | Customer information | customer_id, email, signup_date, city, country |
| products.csv | Product details | product_id, name, category, brand, price |
| orders.csv | Order information | order_id, customer_id, order_date, status, total_amount, payment_method, promo_code |
| order_items.csv | Individual order items | order_item_id, order_id, product_id, qty, unit_price |

An Excel workbook containing KPI results is also included.

## 9. Data Cleaning and Transformation

The project uses a PostgreSQL-based ETL workflow.

**Step 1: Data Loading**
- Load CSV datasets into PostgreSQL staging tables.
- Store raw values before transformation.

**Step 2: Data Transformation**
- Convert date and timestamp fields.
- Convert text values into numeric and integer types.
- Handle empty values using NULLIF.
- Remove duplicate records through DISTINCT in transformation queries.

**Step 3: Analytics Tables**
- Create customer and product dimension tables.
- Create order and order-item fact tables.
- Calculate line totals using quantity and unit price.

**Step 4: Validation**
- Verify record counts.
- Review sample records.
- Check the transformed analytics tables.

## 10. SQL Analysis and KPIs

The SQL analysis includes 18 business analysis areas:

| No. | KPI / Analysis |
|---|---|
| 1 | Total Revenue, Orders and Customers |
| 2 | Monthly Revenue Trend |
| 3 | Top 10 Best-Selling Products |
| 4 | Top 5 Customers by Lifetime Value |
| 5 | Repeat vs One-Time Customers |
| 6 | Revenue by Product Category |
| 7 | Payment Method Analysis |
| 8 | Promo Code Effectiveness |
| 9 | Customer Acquisition Trend |
| 10 | Inactive Customer Analysis |
| 11 | Order Status Breakdown |
| 12 | Revenue per Customer Segment |
| 13 | Category Trends Over Time |
| 14 | Return Rate by Category |
| 15 | Average Order Value by Payment Method |
| 16 | Average Basket Size |
| 17 | Seasonal Sales Patterns |
| 18 | Estimated Profitability |

SQL concepts used:

- SELECT and WHERE
- GROUP BY and HAVING
- ORDER BY
- INNER JOIN
- LEFT JOIN
- Common Table Expressions (CTEs)
- Aggregate Functions
- CASE WHEN
- Date and Time Functions
- Subqueries

## 11. Power BI Dashboard

The project includes a four-page Power BI dashboard.
### Page 1: Executive Summary
Provides a high-level overview of e-commerce performance and sales KPIs.

### Page 2: Customer Insights
Focuses on customer behavior, purchasing patterns, and customer-related analysis.

### Page 3: Products and Categories

Analyzes product performance, category revenue, and sales contribution

### Page 4: Profitability

Displays illustrative profitability analysis using the assumed 25% margin.

## 12. Installation and Setup

### Prerequisites

- Python 3.9 or later
- PostgreSQL
- PostgreSQL command-line tool (psql)
- Power BI Desktop
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR-USERNAME/ecommerce-analytics-dashboard.git

cd ecommerce-analytics-dashboard
```

### Step 2: Create a Virtual Environment

```bash
python -m venv .venv
```

Activate on Windows:

```powershell
.venv\Scripts\Activate.ps1
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure PostgreSQL

Create a database named:

```sql
CREATE DATABASE ecommerce_analytics;
```

Configure your local PostgreSQL connection using the environment variables described in `.env.example`.

Do not upload your actual database password or private credentials to GitHub.

## 13. How to Run the Project

Execute the following SQL scripts from the project root directory in the specified order.

**Step 1: Create Tables**

```bash
psql -U postgres -d ecommerce_analytics -f sql/1_create_tables.sql
```

**Step 2: Load CSV Data**

```bash
psql -U postgres -d ecommerce_analytics -f sql/2_load_staging.sql
```

**Step 3: Perform ETL Transformation**

```bash
psql -U postgres -d ecommerce_analytics -f sql/3_etl_transform.sql
```

**Step 4: Execute KPI Queries**

```bash
psql -U postgres -d ecommerce_analytics -f sql/4_kpi_queries.sql
```

The CSV-loading script uses PostgreSQL's psql `\copy` command and expects the project root as the current working directory. For pgAdmin, import the CSV files into the staging tables manually.

## 14. Export KPI Results to Excel

The Python export script connects to PostgreSQL and exports query results into an Excel workbook.

Configure the database environment variables in Windows PowerShell:

```powershell
$env:PGDATABASE="ecommerce_analytics"
$env:PGUSER="postgres"
$env:PGPASSWORD="your_local_password"
$env:PGHOST="localhost"
$env:PGPORT="5432"
```

Run:

```bash
python python/export_results.py
```

The exported workbook is saved in:

```text
results/kpis_raw_results.xlsx
```

The analytics tables must be populated before running the export script.

## 15. Key Skills Demonstrated

- Data Analysis using Python
- Data manipulation using Pandas
- PostgreSQL database management
- SQL querying and optimization fundamentals
- ETL and data transformation
- Data cleaning and validation
- KPI development
- Customer behavior analysis
- Sales and revenue analysis
- Excel reporting
- Power BI dashboard development
- Data visualization and business reporting

## 16. Limitations and Future Improvements

**Current limitations:**
- The datasets are synthetic and not real business data.
- Profitability is estimated using an assumed 25% margin.
- Power BI may require local data-source configuration before refreshing.

**Future improvements:**
- Add actual product cost data for more accurate profit analysis.
- Implement scheduled ETL workflows.
- Add customer cohort and retention analysis.
- Improve automated data-quality checks.
- Add automated Power BI refresh.
- Expand business KPI reporting.

## 17. Author

Deepika Awachar

B.Tech – Computer Science and Engineering  
Aspiring Data Analyst

- GitHub: https://github.com/DMAw9579
- LinkedIn: https://linkdin.com/in/deepikaawachar718

---

⭐ Thank you for visiting my project! Feel free to explore the SQL scripts, Python workflows, sample datasets, and Power BI dashboard.
