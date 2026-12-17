# Task 5 – Delivery Route Palindrome Using Two Pointers

## Java Code

```java
package com.hexaware;

import java.util.Scanner;

public class RouteChecker {

    public static boolean checkRoute(String input) {

        String[] stops = input.trim().split("[\\s,;|\\-]+");

        int start = 0;
        int end = stops.length - 1;

        while (start < end) {

            if (!stops[start].equalsIgnoreCase(stops[end])) {
                return false;
            }

            start++;
            end--;
        }

        return true;
    }

    public static void main(String[] args) {

        Scanner inputScanner = new Scanner(System.in);

        System.out.println("===== ROUTE VALIDATION SYSTEM =====");
        System.out.println("Enter the route details:");

        String routeInput = inputScanner.nextLine();

        boolean result = checkRoute(routeInput);

        System.out.println("\nEntered Route: " + routeInput);

        if (result) {
            System.out.println("Status: Palindrome Route");
            System.out.println("The route is identical in forward and reverse order.");
        } else {
            System.out.println("Status: Not a Palindrome Route");
            System.out.println("The route differs when reversed.");
        }

        inputScanner.close();
    }
}
```

## Sample Input and Output

### Test Case 1 – Palindrome Route

**Input:**
```text
Chennai - MUMBAI - chennai
```

**Output:**
```text
===== ROUTE VALIDATION SYSTEM =====
Enter the route details:

Entered Route: Chennai - MUMBAI - chennai
Status: Palindrome Route
The route is identical in forward and reverse order.
```

### Test Case 2 – Non-Palindrome Route

**Input:**
```text
Chennai-Bangalore-Mumbai
```

**Output:**
```text
===== ROUTE VALIDATION SYSTEM =====
Enter the route details:

Entered Route: Chennai-Bangalore-Mumbai
Status: Not a Palindrome Route
The route differs when reversed.
```

## Explanation

A palindrome is a sequence that reads the same forward and backward.

In this program, the Two Pointers technique is used to check whether a delivery route is a palindrome.

### 1. Separating Hub Names

The `split()` method separates the route into individual hub names using spaces, commas, semicolons, vertical bars, and hyphens.

### 2. Initializing Two Pointers

- The `start` pointer begins at the first hub.
- The `end` pointer begins at the last hub.

### 3. Comparing Hub Names

Both hub names are compared using `equalsIgnoreCase()`.

This ignores uppercase and lowercase differences.

- If both names match, move the start pointer forward and the end pointer backward.
- If they do not match, return `false`.

### 4. Checking the Result

If all corresponding hub names match, the method returns `true`, meaning the route is a palindrome.

## Time and Space Complexity

| Operation | Complexity |
|---|---|
| Splitting Route | O(n) |
| Comparing Hub Names | O(n) |
| Overall Time Complexity | O(n) |
| Space Complexity | O(n) |

Here, n represents the length of the route input.

The additional space is required to store the separated hub names in an array.