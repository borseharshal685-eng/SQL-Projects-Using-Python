# SQL Projects Using Python

A hands-on portfolio project demonstrating **SQL and Python** for relational database management, data preparation, querying, and business analysis.

## Languages and technologies

- **SQL** — SQLite queries, joins, filtering, grouping, aggregations, INSERT, UPDATE, DELETE
- **Python** — data loading, database connection, automation, and analysis
- **Libraries/tools** — Pandas, SQLite, Jupyter Notebook

**SQL is a core part of this project**, not just a supporting tool: the notebooks execute SQL statements through SQLite and the repository includes standalone SQL scripts.

### SQL usage snapshot
- **2 standalone SQL files**: `quickcart/queries.sql` and `sql-basics/quickcart_sql_analysis.sql`
- **48 SELECT statements** across these scripts, covering exploration, data-quality checks, filtering, sorting, aggregation, GROUP BY / HAVING, INNER JOIN / LEFT JOIN, and sales analysis
- Additional SQL examples include `CREATE TABLE`, `INSERT`, and `UPDATE`; a sample `DELETE` is included as a commented example.

## Project screenshots

### QuickCart analysis dashboard
![QuickCart analysis preview](screenshots/quickcart-analysis-preview.svg)

### SQL query output
![SQL query output](screenshots/sql-output.svg)

### Python and Pandas output
![Python output](screenshots/python-output.svg)

## Project highlights

### QuickCart — E-commerce SQL Analysis
- Customer, order, and product CSV datasets (customer display names pseudonymized)
- SQLite database and Jupyter notebooks
- SQL joins, filtering, grouping, aggregate functions, and business questions
- Python and Pandas for loading, cleaning, joining, and summarizing data
- Reusable SQL examples and a database rebuild script

**SQL scripts:**
- [QuickCart SQL queries](quickcart/queries.sql)
- [SQL practice and analysis script](sql-basics/quickcart_sql_analysis.sql)

**Dataset snapshot:** 160 orders, 40 customers, and 24 products. Sales metrics are calculated from quantity × product price with the discount applied; they are sample-data estimates, not audited revenue.

### SQL Basics with Python
A separate notebook demonstrating SQLite connectivity, table creation, INSERT, SELECT, UPDATE, DELETE, and Pandas integration.

## Repository structure

```text
quickcart/
  backup_csv_sources/
    customers.csv
    orders.csv
    products.csv
  insert.ipynb
  quickcart_analysis.ipynb
  build_database.py
  queries.sql
sql-basics/
  sql.ipynb
  quickcart_sql_analysis.sql
screenshots/
  quickcart-analysis-preview.svg
  sql-output.svg
  python-output.svg
requirements.txt
.gitignore
```

## Getting started

```bash
git clone https://github.com/borseharshal685-eng/SQL-Projects-Using-Python.git
cd SQL-Projects-Using-Python
python -m venv .venv
```

Windows PowerShell:
```powershell
.venv\\Scripts\\Activate.ps1
```

Install dependencies and launch Jupyter:
```bash
python -m pip install -r requirements.txt
jupyter notebook
```

Rebuild the QuickCart database from CSV files:
```bash
cd quickcart
python build_database.py
```

## Data privacy
Customer display names in the public sample are pseudonymized. The database can be rebuilt from the CSV sources and script. The original assignment PDF is excluded because redistribution permission has not been confirmed.

## Author
**Borse Harshal** · [GitHub profile](https://github.com/borseharshal685-eng)
