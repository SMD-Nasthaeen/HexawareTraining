# Day 7 – Set 3: Retail Returns and Refunds
## Task 2 – NULL Pitfall: NOT IN and NOT EXISTS

### 1. NOT IN

- NOT IN checks whether a value is absent from a list of values.
- If the subquery returns NULL, the comparison may become UNKNOWN.
- Therefore, the query may return no rows unexpectedly.

### 2. NOT EXISTS

- NOT EXISTS checks whether a matching record is absent.
- It handles NULL values in the subquery safely.
- It is a better choice for this type of query.

### Conclusion

NOT IN can cause problems when the subquery contains NULL values.
NOT EXISTS avoids this NULL-related problem and gives the correct result.