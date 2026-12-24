
# Day 7 – Set 2 – Task 2
## Correlated and Uncorrelated Subqueries

### Objective
To find customers whose total loan exposure is greater than the average loan exposure of their branch using correlated and uncorrelated subqueries.

### 1. Correlated Subquery

- A correlated subquery depends on the outer query.
- It executes using values from the outer query.
- In this query, customer loan exposure is compared with the average exposure of the same branch.
- The branch_id connects the inner and outer queries.

### 2. Uncorrelated Subquery

- An uncorrelated subquery works independently of the outer query.
- It calculates the average loan exposure for each branch.
- The outer query compares customer exposure with the calculated branch average.
- It uses a derived table.

### Comparison

| Factor | Correlated Subquery | Uncorrelated Subquery |
|---|---|---|
| Dependency | Depends on outer query | Independent of outer query |
| Execution | Evaluated using outer query values | Can be evaluated independently |
| Complexity | More dependent on outer query | Easier to separate |
| Usage | Row-related comparisons | Independent calculations |

### SQL Functions Used

- SUM() – Calculates total loan exposure.
- AVG() – Calculates average loan exposure.
- GROUP BY – Groups loans by customer and branch.
- WITH – Creates a Common Table Expression (CTE).
- WHERE – Filters customers based on loan exposure.

### Conclusion

In this task, I used correlated and uncorrelated subqueries to compare customer loan exposure with the average exposure of their branches. This helps banks identify customers with higher loan exposure.
