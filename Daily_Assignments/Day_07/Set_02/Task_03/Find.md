
# Day 7 – Set 2 – Task 3
## EXISTS and NOT EXISTS

### Objective
To find customers who have loans but have not made any repayment in the last 60 days.

### 1. EXISTS

- Checks whether a customer has at least one loan.
- Returns TRUE if a matching loan record exists.
- Used to identify customers having loans.

### 2. NOT EXISTS

- Checks whether a customer has no matching repayment.
- Finds customers without repayments in the last 60 days.
- Used along with EXISTS.

### SQL Functions Used

- EXISTS – Checks whether records exist.
- NOT EXISTS – Checks whether matching records do not exist.
- DATE_SUB() – Subtracts a time interval from a date.
- CURDATE() – Returns the current date.

### Working

1. First, EXISTS checks whether the customer has a loan.
2. Next, NOT EXISTS checks whether the customer has made a repayment during the last 60 days.
3. Customers satisfying both conditions are displayed.

### Conclusion

EXISTS and NOT EXISTS help identify customers with loans who have not made recent repayments. This is useful for bank repayment monitoring.
