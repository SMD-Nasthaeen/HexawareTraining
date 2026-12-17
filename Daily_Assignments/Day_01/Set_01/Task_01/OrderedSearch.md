# Day 1 - Set 1 - Task 1
## Order Searching Using Linear Search and Binary Search

### Java Code

```java
package com.hexaware;

public class OrderFinder {

    public static int linearLookup(int[] orderList, int searchId) {

        int comparisons = 0;

        for (int index = 0; index < orderList.length; index++) {

            comparisons++;

            if (orderList[index] == searchId) {
                System.out.println("Linear Search Comparisons: " + comparisons);
                return index;
            }
        }

        System.out.println("Linear Search Comparisons: " + comparisons);
        return -1;
    }

    public static int binaryLookup(int[] orderList, int searchId) {

        int left = 0;
        int right = orderList.length - 1;
        int comparisons = 0;

        while (left <= right) {

            int middle = left + (right - left) / 2;
            comparisons++;

            if (orderList[middle] == searchId) {
                System.out.println("Binary Search Comparisons: " + comparisons);
                return middle;
            } else if (orderList[middle] < searchId) {
                left = middle + 1;
            } else {
                right = middle - 1;
            }
        }

        System.out.println("Binary Search Comparisons: " + comparisons);
        return -1;
    }

    public static void main(String[] args) {

        int[] orderIds = new int[10000];

        for (int i = 0; i < orderIds.length; i++) {
            orderIds[i] = i + 1;
        }

        int requiredOrder = 7350;

        int linearPosition = linearLookup(orderIds, requiredOrder);
        int binaryPosition = binaryLookup(orderIds, requiredOrder);

        System.out.println("\nTotal Order Records: " + orderIds.length);
        System.out.println("Target Order ID: " + requiredOrder);

        System.out.println("\nLinear Search Result");
        System.out.println("Found at Index: " + linearPosition);

        System.out.println("\nBinary Search Result");
        System.out.println("Found at Index: " + binaryPosition);
    }
}

### Sample Output

```text
Linear Search Comparisons: 7350
Binary Search Comparisons: 13

Total Order Records: 10000
Target Order ID: 7350

Linear Search Result
Found at Index: 7349

Binary Search Result
Found at Index: 7349
```

### Explanation

In this program, I used Linear Search and Binary Search to find an order ID from 50,000 sorted order IDs.

Linear Search checks each order one by one until the required ID is found.

Binary Search checks the middle element and reduces the search area by half in every step.

For order ID 45000, Linear Search takes 45,000 comparisons, whereas Binary Search takes only 15 comparisons. So, Binary Search is faster for searching large sorted datasets.

### Time and Space Complexity

| Algorithm | Best Case | Average Case | Worst Case | Space |
|---|---|---|---|---|
| Linear Search | O(1) | O(n) | O(n) | O(1) |
| Binary Search | O(1) | O(log n) | O(log n) | O(1) |

