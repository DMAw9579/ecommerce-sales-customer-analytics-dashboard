# generate_data_realistic.py
import pandas as pd
import random
import os
from faker import Faker
from datetime import datetime

fake = Faker()
random.seed(42)

# Random counts
n_customers = random.randint(4900, 5200)
n_products = random.randint(480, 520)
n_orders = random.randint(9500, 10500)
n_order_items = random.randint(19000, 21000)

output_dir = "data"
os.makedirs(output_dir, exist_ok=True)

# Categories and brands
categories = [
    ("Electronics", 0.12),
    ("Clothing", 0.30),
    ("Books", 0.08),
    ("Home", 0.15),
    ("Sports", 0.18),
    ("Toys", 0.10)
]
brands = ["BrandA","BrandB","BrandC","BrandD","BrandE"]

# Product name pool for realism
product_names = {
    "Electronics": ["Laptop", "Smartphone", "Headphones", "Smartwatch", "Camera", "Tablet", "Speaker", "Monitor", "Keyboard", "Mouse"],
    "Books": ["Novel", "Textbook", "Cookbook", "Thriller", "Biography", "Guide", "Dictionary", "Science Book", "Comic", "Poetry Collection"],
    "Clothing": ["T-Shirt", "Jeans", "Jacket", "Dress", "Hoodie", "Sweater", "Skirt", "Shorts", "Shirt", "Blazer"],
    "Home": ["Lamp", "Chair", "Rug", "Blender", "Coffee Maker", "Sofa", "Table", "Cushion", "Curtain", "Shelf"],
    "Sports": ["Dumbbell", "Yoga Mat", "Running Shoes", "Water Bottle", "Backpack", "Tennis Racket", "Football", "Helmet", "Gloves", "Bicycle"],
    "Toys": ["Building Blocks", "Action Figure", "Board Game", "Doll", "Puzzle", "Toy Car", "Stuffed Animal", "LEGO Set", "Train Set", "Play-Doh"]
}

# --- Customers ---
customers = [
    [f"C{i:05d}", fake.email(), fake.date_between(start_date="-3y", end_date="today").isoformat(), fake.city(), fake.country()]
    for i in range(1, n_customers+1)
]
pd.DataFrame(customers, columns=["customer_id","email","signup_date","city","country"]).to_csv(f"{output_dir}/customers.csv", index=False)

# --- Products ---
products = []
for i in range(1, n_products+1):
    cat, _ = random.choice(categories)
    name = random.choice(product_names[cat])
    brand = random.choice(brands)
    price = round(random.uniform(5, 500), 2)
    products.append([f"P{i:05d}", name, cat, brand, price])
pd.DataFrame(products, columns=["product_id","name","category","brand","price"]).to_csv(f"{output_dir}/products.csv", index=False)

# --- Helper: Sample order datetime with seasonality ---
def sample_order_datetime():
    months = list(range(1,13))
    weights = [1]*12
    weights[10] = 4  # Nov
    weights[11] = 5  # Dec
    m = random.choices(months, weights=weights, k=1)[0]
    year = random.choice([2023, 2024, 2025])
    day = random.randint(1,28)
    hour = random.randint(8,22)
    return datetime(year, m, day, hour, random.randint(0,59), random.randint(0,59))

# --- Orders ---
payment_choices = ["Credit Card","PayPal","COD","Bank Transfer"]
payment_weights = [0.45, 0.25, 0.2, 0.1]
statuses = ["Completed", "Pending", "Cancelled", "Returned"]

orders = []
for i in range(1, n_orders+1):
    cust_id = f"C{random.randint(1, n_customers):05d}"
    dt = sample_order_datetime()
    total_amount = round(random.uniform(20, 2000), 2)
    status = random.choices(statuses, weights=[0.85, 0.05, 0.05, 0.05], k=1)[0]
    pm = random.choices(payment_choices, payment_weights, k=1)[0]
    promo = random.choice([None, "PROMO10", "SALE20", "", "No Promo"])
    orders.append([f"O{i:06d}", cust_id, dt.isoformat(sep=' '), status, total_amount, pm, promo])
pd.DataFrame(orders, columns=["order_id","customer_id","order_date","status","total_amount","payment_method","promo_code"]).to_csv(f"{output_dir}/orders.csv", index=False)

# --- Order Items ---
products_df = pd.read_csv(f"{output_dir}/products.csv")
order_items = []
for i in range(1, n_order_items+1):
    order_id = f"O{random.randint(1, n_orders):06d}"
    pid = products_df.sample(1).iloc[0]
    qty = random.randint(1,4)
    price = pid.price
    order_items.append([f"OI{i:07d}", order_id, pid.product_id, qty, price])
pd.DataFrame(order_items, columns=["order_item_id","order_id","product_id","qty","unit_price"]).to_csv(f"{output_dir}/order_items.csv", index=False)

print("Generated realistic CSVs in", output_dir)
