# Day 7 – Set 3: Retail Returns and Refunds
## Task 3 – ANY and ALL Operators

### 1. ANY Operator

- ANY compares a value with one or more values returned by a subquery.
- It returns TRUE if the condition is satisfied by at least one value.
- Here, it finds stores whose refund value is greater than at least one other store in the same region.

### 2. ALL Operator

- ALL compares a value with every value returned by a subquery.
- It returns TRUE only if the condition is satisfied by all values.
- Here, it finds stores whose refund value is greater than every other store in the same region.

### Difference

| ANY | ALL |
|---|---|
| Greater than at least one store. | Greater than every other store. |
| Finds stores with a higher refund than some stores. | Finds the highest-refund store in each region, provided another store exists. |

### Conclusion

ANY and ALL operators help compare refund values between stores
belonging to the same region.