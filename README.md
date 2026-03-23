# 📊 Sales Data Analysis using SQL

## 📌 Project Overview
This project analyzes an Indian e-commerce sales dataset using SQL to extract meaningful business insights. It covers everything from basic SELECT queries to intermediate-level analysis using aggregations, GROUP BY, HAVING, and subqueries.

---

## 🛠 Tools Used
- MySQL / PostgreSQL (or any SQL-compatible database)
- SQL

---

## 📂 Dataset
**File:** `dataset.csv`

A simulated Indian e-commerce sales dataset with **40 orders** across **Jan–Apr 2024**.

| Column | Description |
|---|---|
| order_id | Unique order ID |
| customer_id | Customer identifier |
| customer_name | Customer's full name |
| product_id | Product identifier |
| product_name | Name of the product |
| category | Product category |
| quantity | Units ordered |
| unit_price | Price per unit (₹) |
| sales | Total sale value (₹) |
| order_date | Date of order |
| city | Customer's city |
| region | Geographic region |

---

## 🔍 Key Analysis Performed

### 🔰 Basic Queries
- View all orders and filter by city, category, or sales value
- Filter orders within a date range (January 2024)

### 📊 Aggregations
- Total revenue, average order value, total items sold
- Highest and lowest single-order values

### 🔥 Group By Analysis
- Revenue breakdown by **category**, **region**, and **city**
- Top 5 customers by spending
- Monthly revenue trend (Jan–Apr 2024)
- Best-selling products by revenue and units sold

### 💡 Intermediate SQL
- `HAVING` clause to filter grouped results
- Subquery to find orders above average value
- Revenue contribution **% by category**

### 📈 Business Insights
- Which region generates the most revenue?
- Top 5 cities by sales
- Most frequently ordered product
- High-value orders above ₹5,000
- Electronics vs Non-Electronics revenue split

---

## 📈 Key Insights from the Data

- 🏆 **Ergonomic Chair** is the highest revenue product due to its high unit price (₹8,999)
- 📍 **South region** leads in number of orders
- 👤 **Rahul Sharma** and **Priya Mehta** are repeat high-value customers
- 💻 **Electronics** is the top-performing category by total revenue
- 📅 Revenue shows an **upward trend** from January to April 2024

---

## 📁 Project Structure

```
sql-sales-analysis/
│
├── dataset.csv       ← Raw sales data (40 orders)
├── schema.sql        ← Database + table creation, CSV import, normalised tables
├── queries.sql       ← All SQL queries (6 sections)
└── README.md         ← Project documentation
```

---

## 🚀 How to Use

1. Run `schema.sql` first — creates the database, table, and imports data
2. Open `queries.sql` in your SQL editor
3. Run queries section by section to explore the data

**Quick import example (MySQL):**
```sql
CREATE TABLE sales (
    order_id INT,
    customer_id VARCHAR(10),
    customer_name VARCHAR(50),
    product_id VARCHAR(10),
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    unit_price DECIMAL(10,2),
    sales DECIMAL(10,2),
    order_date DATE,
    city VARCHAR(30),
    region VARCHAR(20)
);
-- Then use: LOAD DATA INFILE or your SQL client's import feature
```

---

## 🎯 Learning Outcomes
- ✅ Practiced core SQL: `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`
- ✅ Used aggregate functions: `SUM`, `AVG`, `COUNT`, `MAX`, `MIN`
- ✅ Applied `HAVING` and subqueries for intermediate-level analysis
- ✅ Translated raw data into real business insights
- ✅ Structured a professional, portfolio-ready SQL project

---

## 👤 Author
**[Your Name]**  
Aspiring Data Analyst | SQL • Excel • Power BI  
[LinkedIn](#) | [GitHub](#)
