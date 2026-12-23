Task 2 – Using Date, Conditional and String Functions
Objective
To use SQL date, conditional and string functions to calculate customer age groups and display masked insurance policy numbers.

The following MySQL functions are used:
- DATE_ADD() – Adds a specific time interval to a date.
- DATEDIFF() – Calculates the difference between two dates.
- CASE – Creates conditions and assigns values.
- CONCAT() – Combines multiple strings.
- SUBSTRING() – Extracts a part of a string.
SQL Query
SELECT
    pl.policy_id,

    CONCAT('POL-****',
    SUBSTRING(CAST(pl.policy_id AS CHAR), -2))
    AS masked_policy_number,

    c.customer_name,

    FLOOR(DATEDIFF(CURDATE(), c.dob) / 365.25)
    AS customer_age,

    CASE
        WHEN FLOOR(DATEDIFF(CURDATE(), c.dob) / 365.25)
             BETWEEN 18 AND 30 THEN '18-30'
        WHEN FLOOR(DATEDIFF(CURDATE(), c.dob) / 365.25)
             BETWEEN 31 AND 45 THEN '31-45'
        WHEN FLOOR(DATEDIFF(CURDATE(), c.dob) / 365.25)
             BETWEEN 46 AND 60 THEN '46-60'
        ELSE 'Above 60'
    END AS age_band,

    pl.expiry_date,

    DATE_ADD(CURDATE(), INTERVAL 30 DAY)
    AS next_30_days,

    DATEDIFF(pl.expiry_date, CURDATE())
    AS remaining_days

FROM customers c
JOIN policies pl
ON c.customer_id = pl.customer_id;


Explanation
Function	Purpose
DATE_ADD()	Calculates the date after 30 days.
DATEDIFF()	Calculates customer age and remaining policy days.
CASE	Divides customers into different age groups.
CONCAT()	Combines text to create a masked policy number.
SUBSTRING()	Extracts the last two digits of the policy number.
FLOOR()	Converts the calculated age into a whole number.
Expected Output
Assuming the current date is 23-Dec-2026.
Policy ID	Masked Policy Number	Customer	Age	Age Band	Remaining Days
1001	POL-****01	Arun Kumar	36	31-45	13
1002	POL-****02	Arun Kumar	36	31-45	77
1003	POL-****03	Bala Raj	41	31-45	10
1004	POL-****04	Bala Raj	41	31-45	342
1005	POL-****05	Charan Das	26	18-30	5
1006	POL-****06	Divya Sri	56	46-60	351
1007	POL-****07	Ezhil Maran	31	31-45	251
1008	POL-****08	Charan Das	26	18-30	361