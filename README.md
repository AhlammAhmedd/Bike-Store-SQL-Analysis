# Bike Store Sales Analysis — SQL Business Questions

A collection of SQL Server queries answering real-world business questions on the **BikeStore** sample database (sales, customers, orders, products, stocks). The project demonstrates practical SQL skills: joins, aggregations, subqueries, window-style ranking with `TOP`, `UNION`, `LIKE` pattern matching, and conditional logic for business reporting.

## 📊 Database Schema (BikeStore)
- `sales.customers` — customer details
- `sales.orders` — order headers (date, store, staff, customer)
- `sales.order_items` — order line items (product, quantity, price, discount)
- `sales.staffs` — employee/staff details
- `sales.stores` — store locations
- `production.products` — product catalog
- `production.brands` — brand details
- `production.stocks` — stock/inventory per store

## ❓ Business Questions Answered
This project answers 27 business questions, including:
- Sales orders filtered by staff, customer location, and store
- Customer and staff lookups based on discount thresholds
- Total customers, total orders, and store performance (highest sales, best month)
- Top 10 customers by order count and top 3 best-selling products
- First/last order dates for the most active customer
- Cheapest vs. most expensive product purchased per customer
- Products ordered more than 100 times
- Pattern-based filtering (`LIKE`) on product names and customer names/zip codes
- Net order value calculations (`quantity * list_price * (1 - discount)`)
- Average product price by brand for a given model year
- Orders with total net value above a threshold
- Products that have never been sold or are out of stock

## 🛠️ Tools & Skills Used
- **SQL Server (T-SQL)**
- Joins (`INNER`, `LEFT OUTER`, `CROSS`)
- Aggregate functions (`SUM`, `COUNT`, `AVG`, `MIN`, `MAX`)
- Subqueries & correlated subqueries
- `GROUP BY` / `HAVING`
- `TOP`, `DISTINCT`, `UNION`
- String functions & `LIKE` pattern matching

## 📁 Files
- `bike_store_business_questions.sql` — all 27 queries with question comments
- `bike_store_sales_analysis.pdf` — original write-up of the queries (reference)

## 🚀 How to Use
1. Set up the BikeStore sample database in SQL Server (or any SQL Server-compatible engine).
2. Open `bike_store_business_questions.sql` in SQL Server Management Studio (SSMS) or Azure Data Studio.
3. Run each query individually — each is preceded by a comment describing the business question it answers.

## 👩‍💻 Author
**Ahlam Ahmed**
Data Analyst | Transitioning into Data Engineering
🔗 [LinkedIn](https://www.linkedin.com/in/ahlam-ahmed-)

---
*Part of my data analytics portfolio, focused on translating business questions into SQL logic.*
