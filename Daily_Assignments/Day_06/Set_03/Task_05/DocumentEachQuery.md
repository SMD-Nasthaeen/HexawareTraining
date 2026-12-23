Objective
To document the purpose and expected results of all eight SQL queries created for the Telecom Usage and Billing system.
Expected Result Summary
Query	Report	Expected Rows
1	Total call minutes per plan	3
2	Subscribers exceeding data limit	3
3	Month-wise revenue	2
4	Invoices overdue by more than 15 days	2
5	Subscribers with no usage	1
6	ARPU by circle	2
7	Plan popularity	3
8	Top 10 data consumers	6
Detailed Query Purpose
Query	Purpose	Main SQL Functions
1	Calculates total call minutes for each plan.	SUM(), JOIN, GROUP BY
2	Identifies subscribers who exceed their data limit.	SUM(), HAVING
3	Calculates monthly invoice revenue.	SUM(), DATE_FORMAT()
4	Identifies unpaid invoices overdue by more than 15 days.	DATEDIFF(), CURDATE()
5	Finds subscribers who have no usage records.	LEFT JOIN, IS NULL
6	Calculates average revenue per subscriber in each circle.	SUM(), COUNT(), ROUND()
7	Finds the number of subscribers using each plan.	COUNT(), GROUP BY
8	Displays the top data-consuming subscribers.	SUM(), COALESCE(), LIMIT
Final Verification



Expected Output:
Total Revenue
2394.00