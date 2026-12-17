# SQL Projects Using Python

A portfolio project demonstrating relational database fundamentals and practical SQL analysis with Python, SQLite, Pandas, and Jupyter Notebook.

![QuickCart analysis preview](screenshots/quickcart-analysis-preview.svg)

## Project highlights

### QuickCart — E-commerce SQL Analysis
- Customers, orders, and products CSV source files
- SQLite database loading and analysis notebooks
- SQL joins, aggregations, filtering, grouping, and business questions
- Reproducible database build script and reusable SQL query examples
- Portfolio preview generated from the sample dataset

**Sample snapshot:** 160 orders, 40 customers, and 24 products. Estimated sales are calculated as quantity × product price, less the order discount. This is illustrative sample-data analysis, not audited business revenue.

### SQL Basics with Python
A Jupyter notebook demonstrating SQLite connectivity and common SQL operations.

## Repository structure

```text
quickcart/
  backup_csv_sources/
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

## Tech stack
Python · SQLite · SQL · Pandas · Jupyter Notebook

## Getting started

```bash
git clone https://github.com/borseharshal685-eng/SQL-Projects-Using-Python.git
cd SQL-Projects-Using-Python
python -m venv .venv
```

Windows PowerShell activation:
```powershell
.venv\Scripts\Activate.ps1
```

Install and launch:
```bash
python -m pip install -r requirements.txt
jupyter notebook
```

To rebuild the QuickCart database:
```bash
cd quickcart
python build_database.py
```

## Data privacy
Customer display names have been pseudonymized in the public-ready sample. Do not add personal, confidential, or restricted information.

## Author
**Borse Harshal** · [GitHub profile](https://github.com/borseharshal685-eng)
