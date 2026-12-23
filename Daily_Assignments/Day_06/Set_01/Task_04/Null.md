Objective

To understand the difference between WHERE and HAVING clauses and learn how they are used to filter records in SQL.
1. WHERE Clause
The WHERE clause is used to filter individual records before grouping.
SQL Query
SELECT customer_id, order_date
FROM orders
WHERE order_date >= '2026-02-01';


Explanation
- WHERE filters individual rows from the table.
- It is applied before the GROUP BY operation.
- This query displays orders placed on or after 1 February 2026.
Expected Result
Customer ID	Order Date
3	2026-02-05
4	2026-02-10
2	2026-02-15
1	2026-03-05
3	2026-03-10
5	2026-03-15
1	2026-03-20
2	2026-03-25
2. HAVING Clause
The HAVING clause is used to filter grouped records after applying GROUP BY.
SQL Query
SELECT customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 3;


Explanation
- HAVING filters groups after grouping the records.
- It is commonly used with aggregate functions.
- This query displays customers who have placed more than three orders.
Expected Result
Customer ID	Total Orders
1	4
3. Difference Between WHERE and HAVING
Basis	WHERE	HAVING
Purpose	Filters individual records.	Filters grouped records.
Execution	Applied before grouping.	Applied after grouping.
Aggregate Functions	Normally not used to filter aggregate results.	Commonly used with aggregate functions.
Usage	Used with SELECT, UPDATE and DELETE.	Mainly used with SELECT and GROUP BY.
Example	WHERE city = 'Chennai'	HAVING COUNT(*) > 3