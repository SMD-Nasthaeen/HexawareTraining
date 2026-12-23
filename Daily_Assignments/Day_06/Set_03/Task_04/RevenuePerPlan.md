Task 4 – Revenue per Plan and Circle Using JOIN and GROUP BY
Objective
To use SQL JOIN operations, GROUP BY and aggregate functions to calculate total revenue for each telecom plan and circle.



Explanation
- INNER JOIN connects circles with subscribers and plans.
- LEFT JOIN includes subscribers even if they do not have invoices.
- COUNT(DISTINCT) counts unique subscribers.
- SUM() calculates the total invoice revenue.
- GROUP BY groups records by plan and circle.
- ORDER BY sorts the results by circle and revenue.
Expected Result
Circle	Plan Name	Subscribers	Total Revenue
Chennai	Smart Plan	1	399.00
Chennai	Basic Plan	2	398.00
Coimbatore	Unlimited Plan	2	1198.00
Coimbatore	Smart Plan	1	399.00