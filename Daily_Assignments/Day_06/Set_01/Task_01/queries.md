Task 1 – Eight SQL Reporting Queries
Objective
To write eight SQL queries for a retail sales team using MySQL. The queries generate reports about product revenue, monthly sales, customer orders, basket value, unpaid orders, customers without orders, category revenue share and daily sales.
Database Structure
The solution uses the following five tables:
Table	Purpose
`customers`	Stores customer names, cities, email addresses and registration dates.
`products`	Stores product names, categories and prices.
`orders`	Stores customer orders and order dates.
`order_items`	Stores products, quantities and unit prices for each order.
`payments`	Stores payment information for orders.
> **Note:** The assignment question does not provide table structures or sample data. The following schema and records are created for this solution. If a separate schema is provided by your trainer, adjust the table and column names accordingly.
Database and Table Creation
```sql
CREATE DATABASE IF NOT EXISTS RetailDB;
USE RetailDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100),
    registration_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT UNIQUE,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
```
Sample Data
```sql
INSERT INTO customers VALUES
(1, 'Arun', 'Kumar', 'Chennai', 'arun@gmail.com', '2025-01-10'),
(2, 'Bala', 'Raj', 'Coimbatore', 'bala@gmail.com', '2025-02-15'),
(3, 'Charan', 'Das', 'Chennai', 'charan@gmail.com', '2025-03-20'),
(4, 'Divya', 'Sri', 'Bangalore', 'divya@gmail.com', '2025-04-05'),
(5, 'Ezhil', 'Maran', 'Coimbatore', 'ezhil@gmail.com', '2025-05-12'),
(6, 'Farah', 'Begum', 'Madurai', 'farah@gmail.com', '2025-06-18');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Keyboard', 'Accessories', 1500),
(104, 'Mouse', 'Accessories', 800),
(105, 'Chair', 'Furniture', 5000),
(106, 'Table', 'Furniture', 8000);

INSERT INTO orders VALUES
(1001, 1, '2026-01-05'),
(1002, 2, '2026-01-10'),
(1003, 1, '2026-01-15'),
(1004, 3, '2026-02-05'),
(1005, 4, '2026-02-10'),
(1006, 2, '2026-02-15'),
(1007, 1, '2026-03-05'),
(1008, 3, '2026-03-10'),
(1009, 5, '2026-03-15'),
(1010, 1, '2026-03-20'),
(1011, 2, '2026-03-25');

INSERT INTO order_items VALUES
(1, 1001, 101, 1, 50000),
(2, 1001, 103, 2, 1500),
(3, 1002, 102, 1, 20000),
(4, 1003, 101, 1, 50000),
(5, 1003, 104, 2, 800),
(6, 1004, 105, 2, 5000),
(7, 1005, 106, 1, 8000),
(8, 1006, 102, 2, 20000),
(9, 1007, 101, 1, 50000),
(10, 1008, 103, 3, 1500),
(11, 1009, 104, 5, 800),
(12, 1010, 106, 2, 8000),
(13, 1011, 105, 1, 5000);

-- Orders 1003, 1006, 1009 and 1011 intentionally have no payment row.
INSERT INTO payments VALUES
(1, 1001, '2026-01-05', 53000, 'PAID'),
(2, 1002, '2026-01-10', 20000, 'PAID'),
(3, 1004, '2026-02-05', 10000, 'PAID'),
(4, 1005, '2026-02-10', 8000, 'PAID'),
(5, 1007, '2026-03-05', 50000, 'PAID'),
(6, 1008, '2026-03-10', 4500, 'PAID'),
(7, 1010, '2026-03-20', 16000, 'PAID');
```
Revenue calculation: `quantity * unit_price`
---
1. Top 5 Products by Revenue
```sql
SELECT p.product_id, p.product_name,
       SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;
```
Explanation: This query joins the products table with the order_items table. It calculates the total revenue for each product and displays the five products with the highest revenue.
Expected Result:
Product	Revenue
Laptop	150000.00
Mobile	60000.00
Table	24000.00
Chair	15000.00
Keyboard	7500.00
2. Month-wise Sales
```sql
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;
```
Explanation: The `DATE_FORMAT()` function groups orders by month. The `SUM()` function calculates the total sales for each month.
Expected Result:
Month	Sales
2026-01	124600.00
2026-02	58000.00
2026-03	79500.00
3. Customers with More Than Three Orders
```sql
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 3;
```
Explanation: This query groups orders by customer and counts the orders placed by each customer. The `HAVING` clause displays only customers who have placed more than three orders.
Expected Result:
Customer ID	Customer Name	Total Orders
1	Arun Kumar	4
4. Average Basket Value per City
```sql
SELECT c.city,
       ROUND(AVG(ot.order_value), 2) AS average_basket_value
FROM customers c
LEFT JOIN (
    SELECT o.order_id, o.customer_id,
           SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
) ot ON c.customer_id = ot.customer_id
GROUP BY c.city
ORDER BY c.city;
```
Explanation: The subquery calculates the total value of each order. The outer query calculates the average order value for each city. `LEFT JOIN` also keeps customers who have not placed any orders. `AVG()` ignores NULL values.
Expected Result:
City	Average Basket Value
Bangalore	8000.00
Chennai	30850.00
Coimbatore	17250.00
Madurai	NULL
5. Orders Without Payment
```sql
SELECT o.order_id, o.order_date,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL
ORDER BY o.order_id;
```
Explanation: The `LEFT JOIN` displays all orders, including orders without matching payment records. The `IS NULL` condition identifies orders for which payment information is missing.
Expected Result:
Order ID	Order Date	Customer
1003	2026-01-15	Arun Kumar
1006	2026-02-15	Bala Raj
1009	2026-03-15	Ezhil Maran
1011	2026-03-25	Bala Raj
6. Customers with No Orders
```sql
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```
Explanation: This query uses `LEFT JOIN` to display all customers. The `IS NULL` condition identifies customers who do not have any matching order.
Expected Result:
Customer ID	Customer Name	City
6	Farah Begum	Madurai
7. Product-category Revenue Share
```sql
SELECT p.category,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue,
       ROUND(
           SUM(oi.quantity * oi.unit_price) * 100.0 /
           (SELECT SUM(quantity * unit_price) FROM order_items),
           2
       ) AS revenue_share_percentage
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;
```
Explanation: This query calculates the total revenue for each product category. It also calculates the percentage contribution of each category to the total sales revenue.
Expected Result:
Category	Revenue	Revenue Share
Electronics	210000.00	80.12%
Furniture	39000.00	14.88%
Accessories	13100.00	5.00%
8. Day with the Highest Sales
```sql
SELECT o.order_date,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS daily_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY daily_sales DESC
LIMIT 1;
```
Explanation: This query groups sales by order date and calculates the total sales for each day. It sorts the results in descending order and displays the day with the highest sales.
Expected Result:
Order Date	Daily Sales
2026-01-05	53000.00
---
Expected Result Summary
Query	Report	Expected Rows
1	Top 5 products by revenue	5
2	Month-wise sales	3
3	Customers with more than 3 orders	1
4	Average basket value per city	4
5	Orders without payment	4
6	Customers with no orders	1
7	Product-category revenue share	3
8	Day with the highest sales	1
Final Verification
```sql
SELECT SUM(quantity * unit_price) AS total_revenue
FROM order_items;
```
Expected Total Revenue: `262100.00`
Conclusion
In this task, eight SQL queries were written to generate useful retail sales reports. Aggregate functions such as `SUM()`, `COUNT()` and `AVG()` were used to calculate sales and order information. `GROUP BY` and `HAVING` were used to group and filter records. `INNER JOIN` and `LEFT JOIN` were used to retrieve related information from multiple tables. These queries help a retail sales team understand product performance, monthly revenue, customer orders, unpaid orders and daily sales.