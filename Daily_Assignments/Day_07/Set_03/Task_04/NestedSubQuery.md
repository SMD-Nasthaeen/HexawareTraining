# Day 7 – Set 3: Retail Returns and Refunds
## Task 4 – Nested Subqueries

### Query 1
Find products whose return count is greater than the average
return count of all products.

### Query 2
Find customers whose total refund amount is greater than
the average refund amount per customer.

### Nested Subqueries Used

- The inner query calculates the return count or refund amount for each product or customer.
- The outer subquery calculates the average of those values.
- The main query displays records greater than the calculated average.

### Execution Results

The output depends on the records available in the database.

**Query 1 output columns:**
- product_id
- product_name
- total_returns

**Query 2 output columns:**
- customer_id
- customer_name
- total_refund

Run both queries in MySQL to obtain the actual execution results.

### Conclusion

Nested subqueries help compare product returns and customer refunds
with calculated average values.