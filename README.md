# SQL Projects Using Python

A portfolio project demonstrating relational database fundamentals and practical SQL analysis with Python, SQLite, Pandas, and Jupyter Notebook.


# SQL By Python Project

## Project Screenshots

### 1. SQL Queries Output
![SQL Output](Screenshots/sql-output.png)

### 2. Python Output
![Python Output](Screenshots/python-output.png)

### 3. Data Analysis
![Data Analysis](Screenshots/analysis.png)
<img src="Screenshots/sql-output.png" width="700">

## Project highlights

### QuickCart — E-commerce SQL Analysis
- Anonymized customer, orders, and products CSV source files
- Jupyter notebooks for loading data and SQL/Pandas analysis
- SQLite joins, aggregations, filtering, grouping, and business questions
- Reproducible database build script and reusable SQL query examples
- Visual preview generated from the sample dataset

**Sample snapshot:** 160 orders, 40 customers, and 24 products. Gross sales are calculated as quantity × product price; use the notebook's cleaning steps before interpreting final sales. This is illustrative sample-data analysis, not audited business revenue.

### SQL Basics with Python
A Jupyter notebook demonstrating SQLite connectivity, table creation, INSERT, SELECT, UPDATE, DELETE, and Pandas integration.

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
screenshots/
  quickcart-analysis-preview.svg
requirements.txt
.gitignore
```

## Getting started

```bash
git clone https://github.com/borseharshal685-eng/SQL-Projects-Using-Python.git
cd SQL-Projects-Using-Python
python -m venv .venv
```

Windows PowerShell activation:
```powershell
.venv\\Scripts\\Activate.ps1
```

Install and launch:
```bash
python -m pip install -r requirements.txt
jupyter notebook
```

To rebuild the QuickCart SQLite database from CSV files:
```bash
cd quickcart
python build_database.py
```

## Data privacy and reproducibility
Customer display names in the public sample are pseudonymized. The SQLite database is reproducible from the CSV source files and build script. The original assignment PDF is not included because redistribution permission has not been confirmed.

## Author
**Borse Harshal** · [GitHub profile](https://github.com/borseharshal685-eng)
