
# Day 7 – Set 1 – Task 3
## Rewrite Subqueries as JOINs

### Objective
To rewrite two SQL subqueries using JOINs and compare their readability and performance.

### Example 1: Customers Who Have Shipments

**Using Subquery:**
- Uses IN operator.
- Finds customers whose IDs are present in the shipments table.

**Using JOIN:**
- Uses INNER JOIN.
- Combines customers and shipments using customer_id.
- DISTINCT avoids duplicate customers.

### Example 2: Hubs Without Outbound Shipments

**Using Subquery:**
- Uses NOT EXISTS.
- Finds hubs that do not have matching outbound shipments.

**Using JOIN:**
- Uses LEFT JOIN.
- IS NULL identifies hubs without outbound shipments.

### Comparison

| Factor | Subquery | JOIN |
|---|---|---|
| Readability | Easy for existence checks | Easy for combining tables |
| Performance | Depends on query and indexes | Depends on query and indexes |
| Usage | Filtering records | Combining tables |
| Duplicate records | Usually avoids duplicates in IN/EXISTS | May produce duplicates |

### Which Is More Readable?
- EXISTS and NOT EXISTS are easy to understand for checking record existence.
- JOIN is easy to understand when combining data from multiple tables.

### Which Is Faster?
- There is no fixed answer.
- MySQL optimizer may generate similar execution plans.
- Performance depends on indexes, table size and query structure.
- EXPLAIN ANALYZE can be used to compare execution time.

### Conclusion
Both subqueries and JOINs can solve the same business problems. JOINs are useful for combining tables, while subqueries are useful for checking conditions.
