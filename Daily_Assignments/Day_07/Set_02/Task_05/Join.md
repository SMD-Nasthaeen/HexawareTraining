
# Day 7 – Set 2 – Task 5
## Join and Subquery Justification

### Objective
To document the reasons for selecting different JOIN types and subqueries in the bank loan portfolio analysis.

### JOIN Choice Table

| No. | Business Question | Join Type | Reason |
|---|---|---|---|
| 1 | Display loan details with customer and branch names. | INNER JOIN | Retrieves matching loan, customer and branch records. |
| 2 | Find loans overdue by more than three instalments. | INNER JOIN | Combines loans, customers and repayment details. |
| 3 | Find customers having loans in multiple branches. | INNER JOIN | Combines customer and loan information. |
| 4 | Find guarantors who are also borrowers. | INNER JOIN | Matches guarantors with customers who have loans. |
| 5 | Find branches without loans. | LEFT JOIN | Includes all branches and identifies branches without loans. |
| 6 | Display all customers with their loans. | LEFT JOIN | Includes customers even if they do not have loans. |
| 7 | Display loans with repayment details. | LEFT JOIN | Includes loans even if repayment records are unavailable. |
| 8 | Find customers with multiple loans. | INNER JOIN | Combines customers and loans to count loan records. |
| 9 | Display guarantors with loan details. | INNER JOIN | Combines guarantor, loan and customer information. |
| 10 | Display total loan amount for each branch. | LEFT JOIN | Includes branches even if they have no loans. |

### Subquery Choice Table

| No. | Subquery Type | Reason |
|---|---|---|
| 1 | Correlated Subquery | Compares customer loan exposure with the average of the same branch. |
| 2 | Uncorrelated Subquery | Calculates branch average loan exposure independently. |
| 3 | EXISTS | Checks whether a customer has a loan. |
| 4 | NOT EXISTS | Finds customers without recent repayments. |
| 5 | Nested Subquery | Finds branches whose maximum loan is greater than the average of all branch maximums. |

### Explanation of JOIN Types

**1. INNER JOIN**
- Returns matching records from both tables.
- Used when related information is required.

**2. LEFT JOIN**
- Returns all records from the left table.
- Includes matching records from the right table.
- Useful for finding missing loan records.

### Explanation of Subqueries

**1. Correlated Subquery**
- Depends on the outer query.
- Uses values from the outer query.

**2. Uncorrelated Subquery**
- Executes independently of the outer query.
- Calculates values for comparison.

**3. EXISTS**
- Checks whether matching records exist.

**4. NOT EXISTS**
- Checks whether matching records do not exist.

**5. Nested Subquery**
- Executes a query inside another query.
- Useful for complex comparisons.

### Conclusion

In this assignment, I used different JOIN types and subqueries to analyse bank loan information. These SQL concepts help identify overdue loans, customer exposure, guarantors and branch performance.
