import sqlite3
import pandas as pd

# Create in-memory sales database
conn = sqlite3.connect(":memory:")
cursor = conn.cursor()

# Create sales table
cursor.execute("""
CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount DECIMAL(10,2),
    sale_date DATE,
    quantity INTEGER,
    discount DECIMAL(4,2)
)
""")

# Insert sample sales records
cursor.executemany(
    "INSERT INTO sales VALUES (?, ?, ?, ?, ?, ?, ?)",
    [
        (1, "Laptop", "North", 85000, "2026-01-15", 2, 0.05),
        (2, "Phone", "South", 45000, "2026-02-20", 5, 0.10),
        (3, "Tablet", "East", 32000, "2026-01-28", 3, 0.00),
        (4, "Laptop", "West", 85000, "2026-03-10", 1, 0.15),
        (5, "Phone", "North", 45000, "2026-02-05", 4, 0.05),
        (6, "Headphones", "South", 8000, "2026-03-15", 10, 0.00),
        (7, "Tablet", "North", 32000, "2026-04-01", 2, 0.08),
        (8, "Laptop", "East", 85000, "2026-01-20", 3, 0.10),
        (9, "Phone", "West", 45000, "2026-04-18", 6, 0.00),
        (10, "Headphones", "East", 8000, "2026-02-28", 8, 0.05),
        (11, "Tablet", "South", 32000, "2026-03-22", 1, 0.12),
        (12, "Laptop", "South", 85000, "2026-05-10", 2, None),
    ],
)

conn.commit()

# Write your 10 SELECT queries below
queries = {
    "Query 1": "SELECT * FROM sales",
    "Query 2": "SELECT * FROM sales WHERE region = 'North'",
    "Query 3": "SELECT * FROM sales WHERE amount > 30000",
    "Query 4": "SELECT * FROM sales WHERE region = 'North' AND amount > 30000",
    "Query 5": "SELECT * FROM sales WHERE region = 'East' OR region = 'West'",
    "Query 6": "SELECT * FROM sales WHERE NOT region = 'South'",
    "Query 7": "SELECT * FROM sales WHERE product LIKE 'Lap%'",
    "Query 8": "SELECT * FROM sales WHERE product IN ('Laptop', 'Phone')",
    "Query 9": "SELECT * FROM sales WHERE amount BETWEEN 30000 AND 85000",
    "Query 10": "SELECT * FROM sales WHERE discount IS NULL",
}

# Execute and display all queries
for title, query in queries.items():
    result = pd.read_sql(query, conn)
    print("\n", title)
    print(result)

# Export North region sales to CSV
north_sales = pd.read_sql("SELECT * FROM sales WHERE region = 'North'", conn)

north_sales.to_csv("north_sales.csv", index=False)

print("\nExported to north_sales.csv")

conn.close()
