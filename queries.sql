-- ============================================================
-- 📊 Sales Data Analysis using SQL
-- Dataset: Indian E-Commerce Sales (Jan–Apr 2024)
-- Author: [Your Name]
-- ============================================================


-- ============================================================
-- 🔰 SECTION 1: BASIC QUERIES (SELECT, WHERE)
-- ============================================================

-- 1.1 View all orders
SELECT * FROM sales;

-- 1.2 View specific columns only
SELECT order_id, customer_name, product_name, sales, order_date
FROM sales;

-- 1.3 Filter orders above ₹2000
SELECT order_id, customer_name, product_name, sales
FROM sales
WHERE sales > 2000;

-- 1.4 Filter orders from a specific city
SELECT order_id, customer_name, city, sales
FROM sales
WHERE city = 'Delhi';

-- 1.5 Filter Electronics orders only
SELECT order_id, customer_name, product_name, sales
FROM sales
WHERE category = 'Electronics';

-- 1.6 Orders placed in January 2024
SELECT order_id, customer_name, order_date, sales
FROM sales
WHERE order_date BETWEEN '2024-01-01' AND '2024-01-31';


-- ============================================================
-- 📊 SECTION 2: AGGREGATE FUNCTIONS (SUM, AVG, COUNT, MIN, MAX)
-- ============================================================

-- 2.1 Total revenue from all orders
SELECT SUM(sales) AS total_revenue
FROM sales;

-- 2.2 Average order value
SELECT ROUND(AVG(sales), 2) AS avg_order_value
FROM sales;

-- 2.3 Total number of orders
SELECT COUNT(order_id) AS total_orders
FROM sales;

-- 2.4 Highest and lowest sales in a single order
SELECT MAX(sales) AS highest_order, MIN(sales) AS lowest_order
FROM sales;

-- 2.5 Total quantity of items sold
SELECT SUM(quantity) AS total_items_sold
FROM sales;


-- ============================================================
-- 🔥 SECTION 3: GROUP BY + ORDER BY
-- ============================================================

-- 3.1 Total revenue by category
SELECT category, SUM(sales) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 3.2 Top 5 customers by total spending
SELECT customer_name, SUM(sales) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 3.3 Total revenue by region
SELECT region, SUM(sales) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC;

-- 3.4 Best-selling products by revenue
SELECT product_name, SUM(sales) AS total_sales, SUM(quantity) AS units_sold
FROM sales
GROUP BY product_name
ORDER BY total_sales DESC;

-- 3.5 Number of orders per city
SELECT city, COUNT(order_id) AS order_count
FROM sales
GROUP BY city
ORDER BY order_count DESC;

-- 3.6 Monthly revenue trend
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(sales) AS monthly_revenue,
    COUNT(order_id) AS orders_placed
FROM sales
GROUP BY month
ORDER BY month;


-- ============================================================
-- 🔗 SECTION 4: JOINS (Using split tables for practice)
-- ============================================================
-- Note: If you split your CSV into separate tables (orders + customers),
-- use these JOIN queries. Otherwise, the queries above already work on the single table.

-- 4.1 INNER JOIN — Match orders with customer details
-- SELECT o.order_id, c.customer_name, c.city, o.product_name, o.sales
-- FROM orders o
-- INNER JOIN customers c ON o.customer_id = c.customer_id;

-- 4.2 LEFT JOIN — All orders, even if customer info is missing
-- SELECT o.order_id, c.customer_name, o.sales
-- FROM orders o
-- LEFT JOIN customers c ON o.customer_id = c.customer_id;


-- ============================================================
-- 💡 SECTION 5: INTERMEDIATE — HAVING, SUBQUERY
-- ============================================================

-- 5.1 Categories with total revenue above ₹10,000
SELECT category, SUM(sales) AS total_revenue
FROM sales
GROUP BY category
HAVING total_revenue > 10000;

-- 5.2 Customers who have placed more than 1 order
SELECT customer_name, COUNT(order_id) AS order_count
FROM sales
GROUP BY customer_name
HAVING order_count > 1
ORDER BY order_count DESC;

-- 5.3 Subquery — Orders above the average order value
SELECT order_id, customer_name, product_name, sales
FROM sales
WHERE sales > (SELECT AVG(sales) FROM sales)
ORDER BY sales DESC;

-- 5.4 Revenue contribution % by category
SELECT 
    category,
    SUM(sales) AS category_revenue,
    ROUND(SUM(sales) * 100.0 / (SELECT SUM(sales) FROM sales), 2) AS revenue_pct
FROM sales
GROUP BY category
ORDER BY revenue_pct DESC;


-- ============================================================
-- 📈 SECTION 6: BUSINESS INSIGHTS QUERIES
-- ============================================================

-- 6.1 Which region generates the most revenue?
SELECT region, SUM(sales) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC
LIMIT 1;

-- 6.2 Top performing city overall
SELECT city, SUM(sales) AS total_revenue, COUNT(order_id) AS total_orders
FROM sales
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 5;

-- 6.3 Most frequently ordered product
SELECT product_name, COUNT(order_id) AS times_ordered
FROM sales
GROUP BY product_name
ORDER BY times_ordered DESC
LIMIT 1;

-- 6.4 High-value orders (above ₹5000)
SELECT order_id, customer_name, product_name, sales, order_date
FROM sales
WHERE sales > 5000
ORDER BY sales DESC;

-- 6.5 Revenue split: Electronics vs Non-Electronics
SELECT 
    CASE WHEN category = 'Electronics' THEN 'Electronics' ELSE 'Non-Electronics' END AS segment,
    SUM(sales) AS total_revenue
FROM sales
GROUP BY segment;
