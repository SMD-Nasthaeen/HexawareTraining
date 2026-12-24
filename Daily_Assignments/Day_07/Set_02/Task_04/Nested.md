
# Day 7 – Set 2 – Task 4
## Nested Subquery – Branch Maximum Loan

### Objective
To find branches whose highest loan amount is greater than the average of all branch maximum loan amounts.

### Working

1. The inner subquery finds the highest loan amount in each branch using MAX().
2. The next subquery calculates the average of all branch maximum loan amounts using AVG().
3. The outer query finds the highest loan amount for each branch.
4. HAVING compares each branch maximum with the overall average.
5. Only branches satisfying the condition are displayed.

### SQL Functions Used

- MAX() – Finds the highest loan amount.
- AVG() – Calculates the average value.
- GROUP BY – Groups loans branch-wise.
- HAVING – Filters grouped results.
- Nested Subquery – Executes a query inside another query.

### Conclusion

Nested subqueries help compare the maximum loan amount of each branch with the average of all branch maximums. This helps banks identify branches providing higher-value loans.
