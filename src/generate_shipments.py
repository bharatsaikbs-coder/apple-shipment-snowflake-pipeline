import pandas as pd
import numpy as np
import random
from datetime import datetime, timedelta
import os

np.random.seed(42)
random.seed(42)

os.makedirs("data", exist_ok=True)

records = 100000

product_categories = ["iPhone", "MacBook", "iPad", "Apple Watch", "AirPods", "Accessories"]
warehouses = ["Austin TX DC", "Reno NV DC", "Atlanta GA DC", "Chicago IL DC", "Ontario CA DC", "Newark NJ DC"]
regions = ["West", "Southwest", "Midwest", "Southeast", "Northeast", "Pacific Northwest"]
carriers = ["FedEx", "UPS", "DHL", "USPS", "OnTrac", "Amazon Logistics"]
priorities = ["Standard", "Express", "Same Day", "Priority"]
statuses = ["Delivered", "Delayed", "Returned", "Lost", "Damaged"]

status_probs = [0.78, 0.14, 0.04, 0.015, 0.025]
start_date = datetime(2025, 1, 1)

data = []

for i in range(1, records + 1):
    shipment_id = f"SHP{i:08d}"
    order_id = f"ORD{np.random.randint(10000000, 99999999)}"

    product = np.random.choice(product_categories, p=[0.34, 0.14, 0.18, 0.12, 0.16, 0.06])
    warehouse = np.random.choice(warehouses)
    region = np.random.choice(regions)
    carrier = np.random.choice(carriers)
    priority = np.random.choice(priorities, p=[0.55, 0.25, 0.08, 0.12])

    shipment_date = start_date + timedelta(days=int(np.random.randint(0, 540)))

    if priority == "Same Day":
        estimated_days = np.random.choice([0, 1], p=[0.7, 0.3])
    elif priority == "Express":
        estimated_days = np.random.choice([1, 2, 3], p=[0.45, 0.4, 0.15])
    elif priority == "Priority":
        estimated_days = np.random.choice([2, 3, 4], p=[0.35, 0.45, 0.2])
    else:
        estimated_days = np.random.choice([3, 4, 5, 6, 7])

    estimated_delivery_date = shipment_date + timedelta(days=int(estimated_days))
    status = np.random.choice(statuses, p=status_probs)

    if status in ["Delivered", "Delayed", "Returned"]:
        if status == "Delivered":
            delay_days = np.random.choice([0, 0, 0, 1, 2, 3])
        elif status == "Delayed":
            delay_days = np.random.choice([1, 2, 3, 4, 5, 7, 10])
        else:
            delay_days = np.random.choice([2, 3, 4, 5, 7])

        actual_delivery_date = estimated_delivery_date + timedelta(days=int(delay_days))
    else:
        actual_delivery_date = None

    weight_ranges = {
        "iPhone": (0.5, 1.2),
        "MacBook": (3.0, 6.0),
        "iPad": (1.0, 2.2),
        "Apple Watch": (0.3, 0.8),
        "AirPods": (0.2, 0.5),
        "Accessories": (0.1, 2.0)
    }

    weight = round(np.random.uniform(*weight_ranges[product]), 2)

    shipping_cost = 6 + weight * 2.5

    if priority == "Same Day":
        shipping_cost *= 3.5
    elif priority == "Express":
        shipping_cost *= 2.1
    elif priority == "Priority":
        shipping_cost *= 1.5

    shipping_cost = round(shipping_cost + np.random.normal(0, 2), 2)
    shipping_cost = max(shipping_cost, 4.99)

    data.append([
        shipment_id,
        order_id,
        product,
        warehouse,
        region,
        carrier,
        shipment_date.strftime("%Y-%m-%d"),
        estimated_delivery_date.strftime("%Y-%m-%d"),
        actual_delivery_date.strftime("%Y-%m-%d") if actual_delivery_date else "",
        status,
        shipping_cost,
        weight,
        priority
    ])

columns = [
    "shipment_id",
    "order_id",
    "product_category",
    "warehouse_location",
    "destination_region",
    "carrier_name",
    "shipment_date",
    "estimated_delivery_date",
    "actual_delivery_date",
    "shipment_status",
    "shipping_cost",
    "package_weight",
    "customer_priority"
]

df = pd.DataFrame(data, columns=columns)

# Add dirty data for real cleaning practice
dirty_rows = np.random.choice(df.index, size=1500, replace=False)

df.loc[dirty_rows[:500], "carrier_name"] = df.loc[dirty_rows[:500], "carrier_name"].str.lower()
df.loc[dirty_rows[500:900], "destination_region"] = ""
df.loc[dirty_rows[900:1200], "shipping_cost"] = np.nan
df.loc[dirty_rows[1200:], "package_weight"] = np.nan

df.to_csv("data/raw_shipments_100k.csv", index=False)

print("File created successfully.")
print("Rows:", len(df))
print("Saved to: data/raw_shipments_100k.csv")
print(df.head())