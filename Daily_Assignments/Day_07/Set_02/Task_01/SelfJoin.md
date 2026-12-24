
# Day 7 – Set 2 – Task 1
## Bank Loan Portfolio

### Objective
To solve ten business questions using SQL JOINs for analysing loans, customers, branches, repayments and guarantors.

### Questions and Concepts

1. **Loan Details**
   - Display loans with customer and branch names.
   - Used INNER JOIN.

2. **Overdue Loans**
   - Find loans overdue by more than three instalments.
   - Used INNER JOIN, GROUP BY and HAVING.

3. **Customers with Multiple Branches**
   - Find customers having loans in more than one branch.
   - Used INNER JOIN and COUNT(DISTINCT).

4. **Guarantors Who Are Also Borrowers**
   - Find customers who act as guarantors and also have loans.
   - Used INNER JOIN.

5. **Branches Without Loans**
   - Find branches that do not have any loans.
   - Used LEFT JOIN and IS NULL.

6. **Customers and Their Loans**
   - Display all customers, including customers without loans.
   - Used LEFT JOIN.

7. **Loans and Repayments**
   - Display loans with their repayment details.
   - Used LEFT JOIN.

8. **Customers with Multiple Loans**
   - Find customers who have more than one loan.
   - Used INNER JOIN, GROUP BY and HAVING.

9. **Guarantor Details**
   - Display guarantors with their loan details.
   - Used INNER JOIN.

10. **Branch Loan Amount**
    - Display all branches with their total loan amount.
    - Used LEFT JOIN and SUM().

### Join Types Explanation

| Join Type | Purpose |
|---|---|
| INNER JOIN | Returns matching records from both tables. |
| LEFT JOIN | Returns all records from the left table and matching records from the right table. |
| SELF JOIN | Joins a table with itself. |

### Conclusion

In this task, I used SQL JOINs to analyse bank loans, customers, branches, repayments and guarantors. These queries help the bank understand its loan portfolio and repayment information.
