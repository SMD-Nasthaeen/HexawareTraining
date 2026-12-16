# Day 1 – Set 1 – Task 3: Duplicate Order Detection

## Objective
Identify duplicate orders using customer ID, order amount, and transaction time.

## Java Code

```java
import java.util.HashSet;

public class DuplicateOrders {

    public static void main(String[] args) {

        int[] orderId = {101, 102, 103, 104};
        int[] customerId = {501, 502, 501, 501};
        int[] amount = {500, 800, 500, 500};

        String[] time = {
            "10:30:15", "10:30:20",
            "10:30:45", "10:31:10"
        };

        HashSet<String> orders = new HashSet<>();

        for (int i = 0; i < orderId.length; i++) {

            String minute = time[i].substring(0, 5);

            String key = customerId[i] + "-" + amount[i] + "-" + minute;

            if (orders.contains(key)) {
                System.out.println("Duplicate Order: " + orderId[i]);
            } else {
                orders.add(key);
            }
        }
    }
}
```

## Sample Output

```text
Duplicate Order: 103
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

