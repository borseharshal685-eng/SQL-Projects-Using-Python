import sqlite3
from pathlib import Path
import pandas as pd

BASE = Path(__file__).resolve().parent
DATA = BASE / "backup_csv_sources"
DB = BASE / "quickcart.db"

def main():
    conn = sqlite3.connect(DB)
    try:
        for table in ("customers", "orders", "products"):
            df = pd.read_csv(DATA / f"{table}.csv")
            df.to_sql(table, conn, if_exists="replace", index=False)
        print(f"Database created: {DB}")
    finally:
        conn.close()

if __name__ == "__main__":
    main()
