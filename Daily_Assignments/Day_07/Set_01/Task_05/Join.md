
# Day 7 – Set 1 – Task 5
## Join Choice Explanation

### Objective
To explain why different JOIN types were selected for the ten business questions.

### Join Choice Table

| No. | Business Question | Join Type | Reason |
|---|---|---|---|
| 1 | Display shipment details with customer, carrier and hub names. | INNER JOIN | Retrieves matching records from all tables. |
| 2 | Find shipments delayed by more than two days with carrier names. | INNER JOIN | Retrieves shipments with their matching carrier details. |
| 3 | Find hubs without outbound shipments. | LEFT JOIN | Displays all hubs and identifies those without shipments. |
| 4 | Display employees and their supervisors. | SELF JOIN | Connects employees and supervisors from the same table. |
| 5 | Display shipments with delivery events, including shipments without events. | LEFT JOIN | Keeps all shipments even when delivery events are missing. |
| 6 | Display all carriers, including carriers without shipments. | LEFT JOIN | Keeps all carrier records. |
| 7 | Display all hubs with inbound shipments. | RIGHT JOIN | Keeps all hubs, including those without inbound shipments. |
| 8 | Find customers who shipped to multiple destination hubs. | INNER JOIN | Combines customers with their shipment records. |
| 9 | Display shipments with their latest delivery events. | INNER JOIN | Retrieves shipments having matching delivery events. |
| 10 | Display origin and destination hub names. | INNER JOIN | Joins the hubs table twice to get both hub names. |

### Explanation of JOIN Types

**1. INNER JOIN**
- Returns only matching records from both tables.
- Used when related records are required.

**2. LEFT JOIN**
- Returns all records from the left table.
- Returns matching records from the right table.
- Useful for finding missing records.

**3. RIGHT JOIN**
- Returns all records from the right table.
- Returns matching records from the left table.
- Useful for keeping all hub records.

**4. SELF JOIN**
- Joins a table with itself.
- Used to display employees and their supervisors.

### Conclusion

Different JOIN types are useful for analysing logistics data. INNER JOIN retrieves matching records, LEFT JOIN and RIGHT JOIN preserve records from one table, and SELF JOIN connects related records within the same table.
