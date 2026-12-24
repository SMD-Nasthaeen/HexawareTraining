# Day 7 – Set 3: Retail Returns and Refunds
## Task 5 – Query Performance When Data Volume Grows 100 Times

If the database grows 100 times, the queries may take more time
and consume more memory.

The following improvements can be used to maintain performance.

### 1. Product Return Rate
- Create indexes on `product_id` and `sale_id`.
- Avoid unnecessary columns in SELECT.
- Use efficient GROUP BY operations.

### 2. Customers with Returns but No Refund
- Create indexes on `customer_id`, `sale_id` and `return_id`.
- Use NOT EXISTS instead of unnecessary large joins when suitable.
- Filter records early.

### 3. Stores with Highest Refund Value
- Create indexes on `store_id` and `return_id`.
- Optimize SUM and GROUP BY operations.
- Consider storing frequently calculated refund summaries.

### 4. Employees and Their Managers
- Create an index on `manager_id`.
- Use the employee primary key for the self join.
- Retrieve only required employee details.

### 5. Return Details with Product and Customer Names
- Create indexes on `sale_id`, `product_id` and `customer_id`.
- Join only the required tables.
- Avoid selecting unnecessary columns.

### 6. Products with Total Returns
- Create indexes on `product_id` and `sale_id`.
- Use efficient aggregation.
- Consider maintaining a separate return summary table.

### 7. Customers with Total Refund Amount
- Create indexes on `customer_id`, `return_id` and `sale_id`.
- Optimize SUM operations.
- Use summary tables for frequently requested reports.

### 8. Stores with No Returns
- Create indexes on `store_id` and `sale_id`.
- Use NOT EXISTS or LEFT JOIN with IS NULL.
- Avoid scanning unnecessary records.

### 9. Returns with Refund Details
- Create an index on `return_id`.
- Use INNER JOIN with indexed columns.
- Retrieve only required refund details.

### 10. Sales with Return and Refund Details
- Create indexes on `sale_id`, `return_id` and `refund_id`.
- Use LEFT JOIN to include sales without returns or refunds.
- Apply filters before joining whenever possible.

### General Performance Improvements

1. Create indexes on frequently joined columns.
2. Avoid SELECT * and retrieve only required columns.
3. Use EXPLAIN ANALYZE to check query performance.
4. Optimize JOIN and GROUP BY operations.
5. Use pagination for large result sets.
6. Use summary tables for frequently calculated reports.
7. Regularly maintain database statistics.
8. Avoid unnecessary duplicate records.

### Conclusion

When data volume increases 100 times, query optimization becomes
important. Indexing, efficient joins, filtering and summary tables
help improve database performance and reduce execution time.