Task 1 – Eight SQL Reporting Queries

Objective
To write eight SQL queries for an insurance company's policy-administration team using MySQL. These queries generate reports about expiring policies, product premiums, customers, claims, age groups, monthly policies and agent performance.

Database Structure
Table	Purpose
customers	Stores customer details and date of birth.
products	Stores insurance product details.
agents	Stores insurance agent information.
policies	Stores policy details, premiums and expiry dates.
claims	Stores customer claim details and claim amounts.

Explanation:
- CURDATE() returns the current date.
- DATE_ADD() calculates the date after 30 days.
- BETWEEN selects policies expiring within the next 30 days.
- The status condition selects only active policies.
Expected Result (assuming current date is 23-Dec-2026):
Policy ID	Customer ID	Expiry Date	Premium
1005	3	2026-12-28	16000.00
1003	2	2027-01-02	15000.00
1001	1	2027-01-05	12000.00

Explanation:
- JOIN combines product and policy information.
- SUM() calculates the total premium collected for each product.
- GROUP BY groups policies based on the product.
- ORDER BY displays products from highest to lowest premium.
Expected Result:
Product	Total Premium
Life Insurance	55000.00
Motor Insurance	51000.00
Health Insurance

Explanation:
- WHERE selects only active policies.
- COUNT() counts the policies belonging to each customer.
- GROUP BY groups records by customer.
- HAVING displays customers with more than one active policy.
Expected Result:
Customer ID	Customer Name	Total Policies
1	Arun Kumar	2
2	Bala Raj	2
3	Charan Das	2


Explanation:
- JOIN connects products with policies.
- LEFT JOIN includes policies even when no claim exists.
- SUM() calculates total premiums and claims.
- COALESCE() replaces NULL claim amounts with zero.
- Claim ratio is calculated as total claims divided by total premiums multiplied by 100.
Expected Result:
Product	Total Premium	Total Claims	Claim Ratio
Motor Insurance	51000.00	11000.00	21.57%
Health Insurance	34000.00	8000.00	23.53%
Life Insurance	55000.00	5000.00	9.09%

Explanation:
- JOIN retrieves customer and product details.
- LEFT JOIN displays all policies, including policies without claims.
- IS NULL identifies policies that do not have any matching claim records.
Expected Result:
Policy ID	Customer Name	Product	Premium
1002	Arun Kumar	Health Insurance	18000.00
1004	Bala Raj	Life Insurance	25000.00
1006	Divya Sri	Motor Insurance	10000.00