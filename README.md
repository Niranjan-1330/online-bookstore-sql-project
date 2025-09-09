# online-bookstore-sql-project
SQL project on Online Book Store database with queries for customer orders, book sales analysis, and database management.
# 📚 Online Book Store SQL Project

This project is based on an **Online Book Store Database**, where SQL queries are used for data storage, retrieval, and analysis.  
The aim of the project is to understand how databases work in real-world applications like book management systems.

---

## 🔹 Features of the Project
- Created database and tables for:
  - Customers
  - Books
  - Orders
  - Authors
  - Payments
- Performed **Data Insertion** (Sample Data for testing).
- Wrote **SQL Queries** for:
  - Fetching customer and order details.
  - Finding most purchased books.
  - Checking frequently ordered authors.
  - Revenue analysis by book/category.
  - Customers who ordered more than once.
- Implemented **JOIN, GROUP BY, HAVING, Subqueries, and Window Functions**.

---

## 🔹 Technologies Used
- **SQL** (Structured Query Language)
- ** PostgreSQL
- **GitHub** for version control and project showcase

---

## 🔹 Example Queries
```sql
-- 1. Find customers who placed more than 2 orders
SELECT o.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(o.order_id) > 2;

-- 2. Find the most frequently ordered book
SELECT b.title, COUNT(o.order_id) AS total_orders
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.title
ORDER BY total_orders DESC
LIMIT 1;
