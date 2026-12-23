Task 2 – Using String and Date Functions

Objective
To use SQL string and date functions to format invoice numbers and calculate invoice due-date status.



Explanation
Function	Purpose
CONCAT()	Combines multiple strings.
LPAD()	Adds zeros to the invoice number.
DATE_FORMAT()	Displays dates in DD-MMM-YYYY format.
DATEDIFF()	Calculates the remaining days until the due date.
CASE	Identifies whether an invoice is paid, overdue or not due.
CURDATE()	Returns the current date.
Expected Output
Assuming the current date is 23-Dec-2026.
Invoice ID	Formatted Invoice	Due Date	Amount	Payment Status	Days Remaining	Due Status
7001	INV-007001	20-Nov-2026	199	PAID	-33	Paid
7002	INV-007002	25-Nov-2026	399	PAID	-28	Paid
7003	INV-007003	30-Nov-2026	399	UNPAID	-23	Overdue
7004	INV-007004	25-Dec-2026	599	UNPAID	2	Not Due
7005	INV-007005	05-Dec-2026	199	UNPAID	-18	Overdue
7006	INV-007006	05-Dec-2026	599	PAID	-18	Paid
Conclusion
In this task, SQL string and date functions were used to format invoice numbers and calculate due-date status. CONCAT() and LPAD() were used to generate formatted invoice numbers. DATE_FORMAT() was used to display dates clearly. DATEDIFF() calculated the remaining days, while CASE identified paid, overdue and unpaid invoices.