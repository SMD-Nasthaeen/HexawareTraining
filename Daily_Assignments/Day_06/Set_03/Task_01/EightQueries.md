Task 1 – Eight SQL Reporting Queries


Objective
To write eight SQL queries for a telecom company using MySQL. These queries generate reports about call usage, data consumption, monthly revenue, overdue invoices, subscribers, ARPU and plan popularity.
Database Structure
The solution uses the following five tables:
Table	Purpose
circles	Stores telecom circle details.
plans	Stores plan names, data limits and prices.
subscribers	Stores subscriber information.
call_records	Stores call minutes and data usage.
invoices	Stores invoice amounts, dates and payment details.
Database and Table Creation
CREATE DATABASE IF NOT EXISTS TelecomDB;
USE TelecomDB;

CREATE TABLE circles (
    circle_id INT PRIMARY KEY,
    circle_name VARCHAR(50)
);

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(100),
    data_limit_gb DECIMAL(10,2),
    monthly_rent DECIMAL(10,2)
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100),
    circle_id INT,
    plan_id INT,
    FOREIGN KEY (circle_id) REFERENCES circles(circle_id),
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    call_id INT PRIMARY KEY,
    subscriber_id INT,
    call_minutes INT,
    data_used_gb DECIMAL(10,2),
    usage_date DATE,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);


Sample Data
INSERT INTO circles VALUES
(1, 'Chennai'),
(2, 'Coimbatore');

INSERT INTO plans VALUES
(101, 'Basic Plan', 2.00, 199),
(102, 'Smart Plan', 5.00, 399),
(103, 'Unlimited Plan', 10.00, 599);

INSERT INTO subscribers VALUES
(1, 'Arun Kumar', 1, 101),
(2, 'Bala Raj', 1, 102),
(3, 'Charan Das', 2, 102),
(4, 'Divya Sri', 2, 103),
(5, 'Ezhil Maran', 1, 101),
(6, 'Farah Begum', 2, 103);

INSERT INTO call_records VALUES
(1001, 1, 50, 1.50, '2026-12-01'),
(1002, 1, 30, 0.80, '2026-12-05'),
(1003, 2, 120, 3.00, '2026-12-02'),
(1004, 2, 60, 2.50, '2026-12-08'),
(1005, 3, 40, 1.20, '2026-12-03'),
(1006, 3, 50, 1.00, '2026-12-09'),
(1007, 4, 200, 6.00, '2026-12-04'),
(1008, 4, 150, 5.00, '2026-12-10'),
(1009, 6, 20, 0.50, '2026-12-06'),
(1010, 6, 30, 0.70, '2026-12-11');

INSERT INTO invoices VALUES
(7001, 1, '2026-11-05', '2026-11-20', 199, 'PAID'),
(7002, 2, '2026-11-10', '2026-11-25', 399, 'PAID'),
(7003, 3, '2026-11-25', '2026-11-30', 399, 'UNPAID'),
(7004, 4, '2026-12-10', '2026-12-25', 599, 'UNPAID'),
(7005, 1, '2026-12-01', '2026-12-05', 199, 'UNPAID'),
(7006, 6, '2026-11-20', '2026-12-05', 599, 'PAID');


1. Total Call Minutes per Plan
SELECT p.plan_name,
       SUM(cr.call_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s
ON p.plan_id = s.plan_id
JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_id, p.plan_name;


Explanation:
- JOIN connects plans, subscribers and call records.
- SUM() calculates the total call minutes.
- GROUP BY groups call records according to each plan.
Expected Result:
Plan Name	Total Call Minutes
Basic Plan	80
Smart Plan	270
Unlimited Plan	400
2. Subscribers Exceeding Their Data Limit
SELECT s.subscriber_id,
       s.subscriber_name,
       p.plan_name,
       p.data_limit_gb,
       SUM(cr.data_used_gb) AS total_data_used
FROM subscribers s
JOIN plans p
ON s.plan_id = p.plan_id
JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name,
         p.plan_name, p.data_limit_gb
HAVING SUM(cr.data_used_gb) > p.data_limit_gb;


Explanation:
- JOIN connects subscribers with their plans and usage records.
- SUM() calculates the total data consumed by each subscriber.
- GROUP BY groups the usage records by subscriber.
- HAVING displays subscribers whose data usage exceeds their plan limit.
Expected Result:
Subscriber	Plan Name	Data Limit	Data Used
Arun Kumar	Basic Plan	2 GB	2.30 GB
Bala Raj	Smart Plan	5 GB	5.50 GB
Divya Sri	Unlimited Plan	10 GB	11.00 GB
3. Month-wise Revenue
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS revenue_month,
       SUM(amount) AS total_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY revenue_month;


Explanation:
- DATE_FORMAT() extracts the year and month from the invoice date.
- SUM() calculates the total invoice amount.
- GROUP BY groups invoices month-wise.
- ORDER BY displays the results in chronological order.
Expected Result:
Month	Total Revenue
2026-11	1596.00
2026-12	798.00
4. Invoices Overdue by More Than 15 Days
SELECT invoice_id, subscriber_id,
       invoice_date, due_date, amount,
       DATEDIFF(CURDATE(), due_date) AS overdue_days
FROM invoices
WHERE payment_status = 'UNPAID'
AND DATEDIFF(CURDATE(), due_date) > 15;


Explanation:
- CURDATE() returns the current date.
- DATEDIFF() calculates the number of days between the current date and due date.
- WHERE selects only unpaid invoices.
- The condition > 15 displays invoices overdue by more than 15 days.
Expected Result (assuming current date is 23-Dec-2026):
Invoice ID	Subscriber ID	Due Date	Amount	Overdue Days
7003	3	2026-11-30	399.00	23
7005	1	2026-12-05	199.00	18
5. Subscribers with No Usage
SELECT s.subscriber_id,
       s.subscriber_name,
       p.plan_name
FROM subscribers s
JOIN plans p
ON s.plan_id = p.plan_id
LEFT JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
WHERE cr.call_id IS NULL;


Explanation:
- JOIN retrieves the subscriber's plan details.
- LEFT JOIN includes all subscribers, even without usage records.
- IS NULL identifies subscribers who have not used any services.
Expected Result:
Subscriber ID	Subscriber Name	Plan Name
5	Ezhil Maran	Basic Plan
6. Average Revenue Per User (ARPU) by Circle
SELECT c.circle_name,
       ROUND(SUM(i.amount) /
       COUNT(DISTINCT s.subscriber_id), 2) AS ARPU
FROM circles c
JOIN subscribers s
ON c.circle_id = s.circle_id
LEFT JOIN invoices i
ON s.subscriber_id = i.subscriber_id
GROUP BY c.circle_id, c.circle_name;


Explanation:
- JOIN connects circles with subscribers.
- LEFT JOIN includes subscribers even if they do not have invoices.
- SUM() calculates the total invoice revenue.
- COUNT(DISTINCT) counts unique subscribers.
- ROUND() calculates ARPU up to two decimal places.
ARPU Formula:
\[
ARPU = \frac{\text{Total Revenue}}{\text{Total Subscribers}}
\]

Expected Result:
Circle	Total Revenue	Subscribers	ARPU
Chennai	797.00	3	265.67
Coimbatore	1597.00	3	532.33
7. Plan Popularity
SELECT p.plan_name,
       COUNT(s.subscriber_id) AS total_subscribers
FROM plans p
LEFT JOIN subscribers s
ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_subscribers DESC;


Explanation:
- LEFT JOIN includes all plans, even if no subscriber has selected them.
- COUNT() calculates the number of subscribers for each plan.
- GROUP BY groups subscribers according to their plans.
- ORDER BY displays the most popular plans first.
Expected Result:
Plan Name	Total Subscribers
Basic Plan	2
Smart Plan	2
Unlimited Plan	2
8. Top 10 Data Consumers
SELECT s.subscriber_id,
       s.subscriber_name,
       COALESCE(SUM(cr.data_used_gb), 0) AS total_data_used
FROM subscribers s
LEFT JOIN call_records cr
ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used DESC
LIMIT 10;


Explanation:
- LEFT JOIN includes all subscribers.
- SUM() calculates the total data consumed.
- COALESCE() replaces NULL usage values with zero.
- ORDER BY sorts subscribers based on data consumption.
- LIMIT 10 displays the top ten data consumers.
Expected Result:
Subscriber	Total Data Used
Divya Sri	11.00 GB
Bala Raj	5.50 GB
Arun Kumar	2.30 GB
Charan Das	2.20 GB
Farah Begum	1.20 GB
Ezhil Maran	0.00 GB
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
Final Verification
The following SQL query calculates the total revenue generated from all invoices.
SELECT SUM(amount) AS total_revenue
FROM invoices;


Expected Output:
Total Revenue
2394.00