
# Day 7 – Set 1 – Task 4
## Nested Subquery – Second-Highest Shipping Cost Per Hub

### Objective
To find the second-highest shipping cost for every hub using nested subqueries.

### Working

1. The inner subquery finds the highest shipping cost for each hub.
2. The outer subquery finds the maximum shipping cost below the highest cost.
3. The final query displays the hub name and its second-highest shipping cost.

### SQL Functions Used

- MAX() – Finds the highest value.
- Nested Subquery – Executes a query inside another query.
- WHERE – Filters the shipping cost.
- SELECT – Displays the final result.

### Expected Output

| hub_id | hub_name | second_highest_shipping_cost |
|---|---|---|
| 1 | Chennai Hub | 800 |
| 2 | Madurai Hub | 650 |
| 3 | Coimbatore Hub | 500 |

*Note: These are sample values for illustration. Actual results depend on the database records.*

If a hub has fewer than two distinct shipping costs, the result will be NULL.

### Conclusion
Nested subqueries help find the second-highest shipping cost separately for each hub. This is useful for analysing shipping costs in logistics management.
