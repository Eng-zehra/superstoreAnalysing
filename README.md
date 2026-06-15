#  Superstore Sales Analysis

An end-to-end data analyst project using the Superstore dataset across SQL, Python, and Power BI.

---

## Project Structure

```
superstore-analysis/
├── data/
│   └── Superstore.xlsx
├── sql/
│   └── superstore_queries.sql
├── python/
│   └── analysis.py
├── docs/
│   ├── Superstore_PostgreSQL_Documentation.docx
│   ├── Superstore_SQL_Queries.docx
│   ├── Superstore_Python_Analysis.docx
│   └── Superstore_PowerBI_Dashboard.docx
└── README.md
```

---

## Tools Used

| Tool | Purpose |
|---|---|
| PostgreSQL + pgAdmin | Database storage and SQL analysis |
| Python (pandas, matplotlib, SQLAlchemy) | Data analysis and visualization |
| Power BI Desktop | Interactive dashboard |

---

## Phase 1 — SQL Analysis (PostgreSQL)

Loaded 9,994 rows from Excel into PostgreSQL using Python + SQLAlchemy.

**Queries written:**
- Sales & Profit by Category
- Top 10 Products by Sales
- Monthly Sales Trend
- Top 10 Customers by Spend

```sql
-- Example: Sales by Category
SELECT category,
       SUM(sales)  AS total_sales,
       SUM(profit) AS total_profit,
       COUNT(*)    AS total_orders
FROM orders
GROUP BY category
ORDER BY total_sales DESC;
```

---

## Phase 2 — Python Analysis

Connected Python to PostgreSQL and built 4 charts using matplotlib and seaborn.

```python
from sqlalchemy import create_engine
import pandas as pd

engine = create_engine('postgresql://postgres:password@localhost:5432/superstore')
df = pd.read_sql('SELECT * FROM orders', engine)
```

**Charts built:**
- Total Sales by Category
- Monthly Sales Trend
- Profit by Category
- Sales by Region

---

##  Phase 3 — Power BI Dashboard

Connected Power BI directly to PostgreSQL and built 5 interactive visuals:

- Bar Chart — Sales by Category
- Bar Chart — Profit by Category
- Line Chart — Monthly Sales Trend
- Pie Chart — Sales by Region
- Table — Top 10 Customers

---

## Key Insights

- **Technology** leads with $836K in sales and 17.4% profit margin
- **Furniture** has only 2.5% profit margin despite $742K in sales
- **Sales peak** every September, November, and December
- **California** accounts for nearly 20% of total revenue
- **Central region** has the weakest profit margin at 7.9%
- **Sean Miller** is the top spender but generates negative profit (-$1,981)
- **Overall profit margin** is 12.5%

---

## How to Run

1. Clone this repo
2. Install dependencies:
   ```bash
   pip install sqlalchemy psycopg2-binary pandas matplotlib seaborn openpyxl
   ```
3. Create a PostgreSQL database called `superstore`
4. Run the Python script to load data:
   ```bash
   python python/analysis.py
   ```
5. Open pgAdmin and run queries from `sql/superstore_queries.sql`
6. Open Power BI and connect to `localhost/superstore`