
# Day 7 – Set 1 – Task 1
## Logistics Shipment Analysis

### Objective
To solve ten business questions using INNER JOIN, LEFT JOIN, RIGHT JOIN and SELF JOIN.

### Questions and Concepts

1. **Shipment Details**
   - Display shipments with customer, carrier and hub details.
   - Used INNER JOIN.

2. **Delayed Shipments**
   - Find shipments delayed by more than two days.
   - Display carrier names.
   - Used INNER JOIN and DATEDIFF().

3. **Hubs Without Outbound Shipments**
   - Find hubs that have no outgoing shipments.
   - Used LEFT JOIN and IS NULL.

4. **Employees and Supervisors**
   - Display employees with their supervisors.
   - Used SELF JOIN.

5. **Shipments and Delivery Events**
   - Display all shipments, including those without delivery events.
   - Used LEFT JOIN.

6. **Carriers and Shipments**
   - Display all carriers, including carriers without shipments.
   - Used LEFT JOIN.

7. **Inbound Shipments**
   - Display all hubs, including hubs without inbound shipments.
   - Used RIGHT JOIN.

8. **Customers with Multiple Destinations**
   - Find customers who shipped to more than one destination hub.
   - Used INNER JOIN, GROUP BY and HAVING.

9. **Latest Delivery Events**
   - Display the latest delivery event for each shipment.
   - Used INNER JOIN and a subquery.

10. **Origin and Destination Hubs**
    - Display the origin and destination hub names for each shipment.
    - Used INNER JOIN twice.

### Join Types Explanation

| Join Type | Purpose |
|---|---|
| INNER JOIN | Returns matching records from both tables. |
| LEFT JOIN | Returns all records from the left table and matching records from the right table. |
| RIGHT JOIN | Returns all records from the right table and matching records from the left table. |
| SELF JOIN | Joins a table with itself. |

### Conclusion

In this task, I practised different SQL joins to retrieve logistics information. I used INNER JOIN, LEFT JOIN, RIGHT JOIN and SELF JOIN to analyse shipments, customers, carriers, hubs and employees.
