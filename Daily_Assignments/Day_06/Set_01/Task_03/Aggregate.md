Objective
To understand how aggregate functions such as COUNT(*), COUNT(column), SUM() and AVG() behave when NULL values are present in a database.


Explanation
- COUNT(*) counts all rows, including rows containing NULL values.
- COUNT(column) counts only non-NULL values in the specified column.
- SUM(column) calculates the total of non-NULL values.
- AVG(column) calculates the average of non-NULL values.
- LEFT JOIN displays all customers, even if they do not have any orders.
- GROUP BY groups the records based on each customer.
Expected Result
Customer	COUNT(*)	COUNT(order_id)	SUM(order_id)	AVG(order_id)
Arun Kumar	4	4	4021	1005.25
Bala Raj	3	3	3019	1006.33
Charan Das	2	2	2012	1006.00
Divya Sri	1	1	1005	1005.00
Ezhil Maran	1	1	1009	1009.00
Farah Begum	1	0	NULL	NULL
Explanation of NULL Behaviour
For Farah Begum, no order is available.
- COUNT(*) returns 1 because the LEFT JOIN produces one customer row.
- COUNT(o.order_id) returns 0 because the order ID is NULL.
- SUM(o.order_id) returns NULL because there are no non-NULL values.
- AVG(o.order_id) returns NULL because there are no non-NULL values.
