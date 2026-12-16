# Day 1 - Set 1 - Task 1
## Order Searching Using Linear Search and Binary Search

### Java Code

```java
package com.hexaware;

public class OrderSearch {

    public static int linearSearch(int[] orders, int target) {

        int count = 0;

        for (int i = 0; i < orders.length; i++) {
            count++;

            if (orders[i] == target) {
                System.out.println("Linear Comparisons: " + count);
                return i;
            }
        }

        System.out.println("Linear Comparisons: " + count);
        return -1;
    }

    public static int binarySearch(int[] orders, int target) {

        int low = 0;
        int high = orders.length - 1;
        int count = 0;

        while (low <= high) {

            int mid = low + (high - low) / 2;
            count++;

            if (orders[mid] == target) {
                System.out.println("Binary Comparisons: " + count);
                return mid;
            }

            else if (orders[mid] < target) {
                low = mid + 1;
            }

            else {
                high = mid - 1;
            }
        }

        System.out.println("Binary Comparisons: " + count);
        return -1;
    }

    public static void main(String[] args) {

        int[] orders = new int[50000];

        for (int i = 0; i < orders.length; i++) {
            orders[i] = i + 1;
        }

        int target = 45000;

        int linearResult = linearSearch(orders, target);
        int binaryResult = binarySearch(orders, target);

        System.out.println("\nTotal Orders: " + orders.length);
        System.out.println("Searching Order ID: " + target);

        System.out.println("\nLinear Search");
        System.out.println("Found at index: " + linearResult);

        System.out.println("\nBinary Search");
        System.out.println("Found at index: " + binaryResult);
    }
}
```

### Sample Output

```text
Linear Comparisons: 45000
Binary Comparisons: 15

Total Orders: 50000
Searching Order ID: 45000

Linear Search
Found at index: 44999

Binary Search
Found at index: 44999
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

