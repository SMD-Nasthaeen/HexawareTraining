
# Day 7 – Set 1 – Task 2
## Subqueries – IN, EXISTS, ANY and ALL

### Objective
To use different SQL subqueries to analyse customers, shipments, carriers and delivery delays.

### Questions and Concepts

1. **Customers Who Shipped to Every Hub**
   - Find customers who have shipped to all available hubs.
   - Used nested NOT EXISTS.

2. **Customers Who Shipped to At Least One Hub**
   - Find customers who have at least one shipment.
   - Used IN operator.

3. **Customers Having Shipments**
   - Find customers with at least one shipment record.
   - Used EXISTS operator.

4. **Carriers with Above-Average Delay**
   - Find carriers whose average delivery delay is greater than the overall average delay.
   - Used aggregate functions and a subquery.

5. **ANY Operator**
   - Find carriers whose average delay is greater than at least one hub's average delay.
   - Used ANY operator.

6. **ALL Operator**
   - Find carriers whose average delay is greater than every hub's average delay.
   - Used ALL operator.

### Subquery Operators Explanation

| Operator | Explanation |
|---|---|
| IN | Checks whether a value matches any value in a subquery. |
| EXISTS | Checks whether a subquery returns at least one row. |
| NOT EXISTS | Checks whether a subquery returns no matching rows. |
| ANY | Returns TRUE if the comparison matches at least one value. |
| ALL | Returns TRUE if the comparison matches every value. |

### Important SQL Functions

- AVG() – Calculates the average value.
- DATEDIFF() – Finds the difference between two dates.
- GROUP BY – Groups records based on a column.
- HAVING – Filters grouped records.
- IS NOT NULL – Excludes NULL values.

### Conclusion

In this task, I practised IN, EXISTS, NOT EXISTS, ANY and ALL operators. These subqueries help retrieve specific customer and carrier information and compare delivery delays.
