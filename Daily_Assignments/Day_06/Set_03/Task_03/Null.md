Objective
To understand how aggregate functions such as SUM() and AVG() behave when NULL values are present and how to handle them using IFNULL() and COALESCE().



Explanation
- LEFT JOIN displays all subscribers, including those without usage records.
- SUM() calculates the total data usage.
- AVG() calculates the average data usage.
- IFNULL() replaces NULL values with zero.
- COALESCE() also replaces NULL values with zero.
- GROUP BY groups usage records by subscriber.
Expected Result
Subscriber	SUM Raw	AVG Raw	SUM Fixed	AVG Fixed
Arun Kumar	2.30	1.15	2.30	1.15
Bala Raj	5.50	2.75	5.50	2.75
Charan Das	2.20	1.10	2.20	1.10
Divya Sri	11.00	5.50	11.00	5.50
Ezhil Maran	NULL	NULL	0.00	0.00
Farah Begum	1.20	0.60	1.20	0.60
Explanation of NULL Behaviour
For Ezhil Maran, no usage records are available.
- SUM() returns NULL because there are no usage values.
- AVG() returns NULL because there are no usage values.
- IFNULL() changes the NULL total into zero.
- COALESCE() changes the NULL average into zero.
Difference Between IFNULL() and COALESCE()
IFNULL()	COALESCE()
Accepts two arguments.	Accepts multiple arguments.
Returns the second value if the first is NULL.	Returns the first non-NULL value.
Used for simple NULL replacement.	Used for multiple possible NULL values.