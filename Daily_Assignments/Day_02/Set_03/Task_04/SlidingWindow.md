# Task 4 – Finding the Highest Average Parcel Count Using Sliding Window

## Java Code

```java
package com.hexaware;

public class ParcelAverage {

    public static void main(String[] args) {

        int[] hourlyCounts = {10, 20, 30, 40, 50, 60, 70};

        int hours = 4;

        int currentTotal = 0;

        for (int i = 0; i < hours; i++) {
            currentTotal += hourlyCounts[i];
        }

        int highestTotal = currentTotal;
        int bestStart = 0;

        for (int i = hours; i < hourlyCounts.length; i++) {

            currentTotal = currentTotal - hourlyCounts[i - hours]
                    + hourlyCounts[i];

            if (currentTotal > highestTotal) {
                highestTotal = currentTotal;
                bestStart = i - hours + 1;
            }
        }

        double highestAverage = (double) highestTotal / hours;

        System.out.println("===== PARCEL COUNT REPORT =====");

        System.out.println("\nHourly Counts:");

        for (int count : hourlyCounts) {
            System.out.print(count + " ");
        }

        System.out.println("\n\nTime Period: " + hours + " Hours");

        System.out.println("\nBest Consecutive Window:");

        for (int i = bestStart; i < bestStart + hours; i++) {
            System.out.print(hourlyCounts[i] + " ");
        }

        System.out.println("\nStarting Hour: " + (bestStart + 1));
        System.out.println("Ending Hour: " + (bestStart + hours));
        System.out.println("Total Parcels: " + highestTotal);
        System.out.println("Maximum Average: " + highestAverage);
    }
}
```

## Sample Output

```text
===== PARCEL COUNT REPORT =====

Hourly Counts:
10 20 30 40 50 60 70

Time Period: 4 Hours

Best Consecutive Window:
40 50 60 70
Starting Hour: 4
Ending Hour: 7
Total Parcels: 220
Maximum Average: 55.0
```

## Explanation

Sliding Window is an algorithm used to process consecutive elements in an array efficiently.

In this problem, we need to find the four-hour period with the highest average parcel count.

### 1. Calculate Initial Window

First, calculate the sum of the first four hours.

For the given input:

10 + 20 + 30 + 40 = 100

### 2. Move the Window

The window moves one position at a time.

For every movement:
- Subtract the element leaving the window.
- Add the new element entering the window.
- Compare the updated sum with the highest sum.

### 3. Update Maximum Sum

If the current window sum is greater than the previous maximum, update the maximum sum and starting index.

### 4. Calculate Average

Finally, divide the maximum sum by the window size.

For this example:

220 / 4 = 55.0

Therefore, the highest average parcel count is 55.0 during hours 4 to 7.

## Time and Space Complexity

| Operation | Complexity |
|---|---|
| Initial Window Calculation | O(k) |
| Sliding Window Processing | O(n-k) |
| Overall Time Complexity | O(n) |
| Space Complexity | O(1) |

Here:
- n = Total number of hourly records.
- k = Window size (4 hours).

Only a fixed number of variables are used, so no additional array is required.