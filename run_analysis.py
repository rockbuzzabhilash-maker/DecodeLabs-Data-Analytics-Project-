"""Load the provided CSV into SQLite and export all SQL query results."""
from pathlib import Path
import sqlite3
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DB = ROOT / "data" / "orders.db"
CSV = ROOT / "data" / "cleaned_orders.csv"
SQL_DIR = ROOT / "sql"
OUT = ROOT / "outputs"
OUT.mkdir(exist_ok=True)

df = pd.read_csv(CSV)
with sqlite3.connect(DB) as conn:
    conn.execute("""
        CREATE TABLE IF NOT EXISTS orders (
            Order_ID TEXT PRIMARY KEY,
            Customer TEXT,
            City TEXT,
            Order_Date TEXT,
            Product TEXT,
            Quantity INTEGER,
            Unit_Price REAL,
            Status TEXT,
            Customer_Age INTEGER
        )
    """)
    conn.execute("DELETE FROM orders")
    df.to_sql("orders", conn, if_exists="append", index=False)

    for sql_file in sorted(SQL_DIR.glob("*.sql")):
        if sql_file.name == "schema.sql":
            continue
        query = sql_file.read_text(encoding="utf-8")
        result = pd.read_sql_query(query, conn)
        result.to_csv(OUT / f"{sql_file.stem}_result.csv", index=False)
        print(f"{sql_file.name}: {len(result)} result row(s)")

print(f"Loaded {len(df)} rows into {DB}")
print(f"Exported query results to {OUT}")
