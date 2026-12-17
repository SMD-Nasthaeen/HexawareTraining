# Day 1 – Set 1 – Task 2: Order Amount Sorting

## Java Code

```java
package com.hexaware;

import java.util.Arrays;

public class OrderSorter {

    public static void bubbleDescending(int[] data) {

        int size = data.length;

        for (int i = 0; i < size - 1; i++) {

            for (int j = 0; j < size - 1 - i; j++) {

                if (data[j] < data[j + 1]) {

                    int temp = data[j];
                    data[j] = data[j + 1];
                    data[j + 1] = temp;
                }
            }
        }
    }

    public static void divideSort(int[] data, int left, int right) {

        if (left < right) {

            int middle = left + (right - left) / 2;

            divideSort(data, left, middle);
            divideSort(data, middle + 1, right);

            combine(data, left, middle, right);
        }
    }

    public static void combine(int[] data, int left, int middle, int right) {

        int[] result = new int[right - left + 1];

        int first = left;
        int second = middle + 1;
        int index = 0;

        while (first <= middle && second <= right) {

            if (data[first] >= data[second]) {
                result[index++] = data[first++];
            } else {
                result[index++] = data[second++];
            }
        }

        while (first <= middle) {
            result[index++] = data[first++];
        }

        while (second <= right) {
            result[index++] = data[second++];
        }

        for (int i = 0; i < result.length; i++) {
            data[left + i] = result[i];
        }
    }

    public static void libraryDescending(int[] data) {

        Arrays.sort(data);

        int start = 0;
        int end = data.length - 1;

        while (start < end) {

            int temp = data[start];
            data[start] = data[end];
            data[end] = temp;

            start++;
            end--;
        }
    }

    public static void printOrders(int[] data) {

        System.out.println(Arrays.toString(data));
    }

    public static void main(String[] args) {

        int[] orderIds = {
            460, 125, 890, 340, 710,
            205, 980, 550, 675, 430,
            815, 290, 760, 105, 620
        };

        int[] bubbleData = Arrays.copyOf(orderIds, orderIds.length);
        int[] mergeData = Arrays.copyOf(orderIds, orderIds.length);
        int[] libraryData = Arrays.copyOf(orderIds, orderIds.length);

        bubbleDescending(bubbleData);

        divideSort(mergeData, 0, mergeData.length - 1);

        libraryDescending(libraryData);

        System.out.println("===== ORDER SORTING SYSTEM =====");

        System.out.println("Total Orders: " + orderIds.length);

        System.out.println("\nOriginal Order IDs:");
        printOrders(orderIds);

        System.out.println("\nBubble Sort (Descending):");
        printOrders(bubbleData);

        System.out.println("\nMerge Sort (Descending):");
        printOrders(mergeData);

        System.out.println("\nBuilt-in Sort (Descending):");
        printOrders(libraryData);
    }
}
```

## Sample Output

===== ORDER SORTING SYSTEM =====
Total Orders: 15

Original Order IDs:
[460, 125, 890, 340, 710, 205, 980, 550, 675, 430, 815, 290, 760, 105, 620]

Bubble Sort (Descending):
[980, 890, 815, 760, 710, 675, 620, 550, 460, 430, 340, 290, 205, 125, 105]

Merge Sort (Descending):
[980, 890, 815, 760, 710, 675, 620, 550, 460, 430, 340, 290, 205, 125, 105]

Built-in Sort (Descending):
[980, 890, 815, 760, 710, 675, 620, 550, 460, 430, 340, 290, 205, 125, 105]
```

## Explanation

### 1. Bubble Sort

- Compares adjacent elements.
- Swaps them when the left element is smaller than the right element.
- Repeats until the array is sorted in descending order.

### 2. Merge Sort

- Divides the array into smaller parts.
- Sorts each part recursively.
- Merges the sorted parts into one descending order array.

### 3. Built-in Sort

- Uses Java's `Arrays.sort()` to sort the array in ascending order.
- Reverses the array to obtain descending order.

## Complexity Analysis

| Algorithm | Best Case | Average Case | Worst Case | Space |
|---|---|---|---|---|
| Bubble Sort (without optimization) | O(n²) | O(n²) | O(n²) | O(1) |
| Merge Sort | O(n log n) | O(n log n) | O(n log n) | O(n) |
| Arrays.sort() for int arrays | O(n log n) | O(n log n) | O(n log n) | Implementation-dependent |

