# Day 1 – Set 1 – Task 3: Duplicate Order Detection

## Objective
Identify duplicate orders using customer ID, order amount, and transaction time.

## Java Code

```java

import java.util.HashSet;

public class OrderDuplicateChecker {

    public static void main(String[] args) {

        int[] transactionNumbers = {201, 202, 203, 204, 205, 206};
        int[] clientCodes = {701, 702, 701, 703, 701, 701};
        int[] paymentAmounts = {650, 900, 650, 400, 650, 650};

        String[] timestamps = {
            "11:45:10", "11:45:20",
            "11:45:55", "11:46:05",
            "11:47:12", "11:47:50"
        };

        HashSet<String> recordedOrders = new HashSet<>();

        for (int i = 0; i < transactionNumbers.length; i++) {

            String timeSlot = timestamps[i].substring(0, 5);

            String orderKey = clientCodes[i] + "-"
                    + paymentAmounts[i] + "-"
                    + timeSlot;

            if (recordedOrders.contains(orderKey)) {
                System.out.println("Duplicate Transaction: "
                        + transactionNumbers[i]);
            } else {
                recordedOrders.add(orderKey);
            }
        }
    }
}

```

## Sample Output

```text
Duplicate Transaction: 203
Duplicate Transaction: 206
```

## Explanation

1. A `HashSet` is used to store unique combinations of customer ID, amount, and minute.
2. For every order, a key is created using these three values.
3. The `contains()` method checks whether the key already exists.
4. If the key exists, the order is identified as a duplicate.
5. Otherwise, the key is added to the HashSet.

In this example, Order 103 has the same customer ID, amount, and minute as Order 101. Therefore, it is identified as a duplicate.

## Complexity Analysis

| Operation | Complexity |
|---|---|
| Time Complexity (Average) | O(n) |
| Time Complexity (Worst) | O(n²) |
| Space Complexity | O(n) |

