# Day 1 – Set 1 – Task 2: Order Amount Sorting

## Java Code

```java
import java.util.Arrays;

public class OrderSorting {

   
    public static void bubbleSort(int[] arr) {

        int n = arr.length;

        for (int i = 0; i < n - 1; i++) {
            for (int j = 0; j < n - 1 - i; j++) {

                if (arr[j] < arr[j + 1]) {

                    int temp = arr[j];
                    arr[j] = arr[j + 1];
                    arr[j + 1] = temp;
                }
            }
        }
    }


    public static void mergeSort(int[] arr, int low, int high) {

        if (low < high) {

            int mid = (low + high) / 2;

            mergeSort(arr, low, mid);
            mergeSort(arr, mid + 1, high);

            merge(arr, low, mid, high);
        }
    }

    public static void merge(int[] arr, int low, int mid, int high) {

        int[] temp = new int[high - low + 1];

        int i = low;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= high) {

            if (arr[i] >= arr[j]) {
                temp[k] = arr[i];
                i++;
            } else {
                temp[k] = arr[j];
                j++;
            }

            k++;
        }

        while (i <= mid) {
            temp[k] = arr[i];
            i++;
            k++;
        }

        while (j <= high) {
            temp[k] = arr[j];
            j++;
            k++;
        }

        for (int x = 0; x < temp.length; x++) {
            arr[low + x] = temp[x];
        }
    }

   
    public static void builtInSort(int[] arr) {

        Arrays.sort(arr);

        int low = 0;
        int high = arr.length - 1;

        while (low < high) {

            int temp = arr[low];
            arr[low] = arr[high];
            arr[high] = temp;

            low++;
            high--;
        }
    }

   
    public static void display(int[] arr) {

        for (int i = 0; i < 10; i++) {
            System.out.print(arr[i] + " ");
        }

        System.out.println();
    }

    public static void main(String[] args) {

        int[] orders = new int[100];

        int[] bubbleArray = new int[100];
        int[] mergeArray = new int[100];
        int[] builtInArray = new int[100];

        for (int i = 0; i < 100; i++) {

            orders[i] = (i + 1) * 10;

            bubbleArray[i] = orders[i];
            mergeArray[i] = orders[i];
            builtInArray[i] = orders[i];
        }

        bubbleSort(bubbleArray);
        mergeSort(mergeArray, 0, 99);
        builtInSort(builtInArray);

        System.out.println("Total Orders: " + orders.length);

        System.out.println("\nBubble Sort:");
        display(bubbleArray);

        System.out.println("\nMerge Sort:");
        display(mergeArray);

        System.out.println("\nBuilt-in Sort:");
        display(builtInArray);
    }
}
```

## Sample Output

```text
Total Orders: 100

Bubble Sort:
1000 990 980 970 960 950 940 930 920 910

Merge Sort:
1000 990 980 970 960 950 940 930 920 910

Built-in Sort:
1000 990 980 970 960 950 940 930 920 910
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

