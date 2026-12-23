Task 2 – String, Date and Mathematical Functions

Objective
To use SQL string, date and mathematical functions to retrieve and display customer information in a readable format.

The following MySQL functions are used:
- UPPER() – Converts text into uppercase.
- CONCAT() – Combines two or more strings.
- DATEDIFF() – Calculates the difference between two dates.
- DATE_FORMAT() – Displays dates in a specified format.
- ROUND() – Rounds a numeric value to the required decimal places.
SQL Query
SELECT
    customer_id,
    UPPER(CONCAT(first_name, ' ', last_name)) AS customer_name,
    city,
    DATE_FORMAT(registration_date, '%d-%b-%Y') AS registered_on,
    DATEDIFF(CURDATE(), registration_date) AS registration_days,
    ROUND(1000.456, 2) AS rounded_value
FROM customers;


Explanation
Function	Purpose
UPPER()	Converts customer names into uppercase letters.
CONCAT()	Combines the first name and last name.
DATEDIFF()	Calculates the number of days between the current date and registration date.
DATE_FORMAT()	Displays the registration date in DD-MMM-YYYY format.
ROUND()	Rounds a decimal value to two decimal places.
Expected Output
The query displays one row for each customer.
Customer ID	Customer Name	City	Registered On	Registration Days	Rounded Value
1	ARUN KUMAR	Chennai	10-Jan-2025	Depends on current date	1000.46
2	BALA RAJ	Coimbatore	15-Feb-2025	Depends on current date	1000.46
3	CHARAN DAS	Chennai	20-Mar-2025	Depends on current date	1000.46
4	DIVYA SRI	Bangalore	05-Apr-2025	Depends on current date	1000.46
5	EZHIL MARAN	Coimbatore	12-May-2025	Depends on current date	1000.46
6	FARAH BEGUM	Madurai	18-Jun-2025	Depends on current date	1000.46