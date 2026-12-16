# Day 1 – Set 3 – Task 2: Hospital Appointment Sorting

## Java Code

```java
import java.util.Random;
import java.util.Arrays;

public class PatientSort {

    static class Patient {
        int id;
        int urgency;
        int arrival;

        Patient(int id, int urgency, int arrival) {
            this.id = id;
            this.urgency = urgency;
            this.arrival = arrival;
        }
    }

    static long selectionSwaps = 0;
    static long quickSwaps = 0;

    public static int compare(Patient a, Patient b) {

        if (a.urgency != b.urgency) {
            return Integer.compare(a.urgency, b.urgency);
        }

        return Integer.compare(a.arrival, b.arrival);
    }

    public static boolean isSorted(Patient arr[]) {

        for (int i = 1; i < arr.length; i++) {
            if (compare(arr[i - 1], arr[i]) > 0) {
                return false;
            }
        }

        return true;
    }

    public static void selectionSort(Patient arr[]) {

        for (int i = 0; i < arr.length - 1; i++) {

            int min = i;

            for (int j = i + 1; j < arr.length; j++) {

                if (compare(arr[j], arr[min]) < 0) {
                    min = j;
                }
            }

            if (min != i) {
                Patient temp = arr[i];
                arr[i] = arr[min];
                arr[min] = temp;

                selectionSwaps++;
            }
        }
    }

    public static void quickSort(Patient arr[], int low, int high) {

        if (low >= high) {
            return;
        }

        Patient pivot = arr[low + (high - low) / 2];

        int left = low;
        int i = low;
        int right = high;

        while (i <= right) {

            int result = compare(arr[i], pivot);

            if (result < 0) {
                swap(arr, left, i);
                left++;
                i++;
            }
            else if (result > 0) {
                swap(arr, i, right);
                right--;
            }
            else {
                i++;
            }
        }

        quickSort(arr, low, left - 1);
        quickSort(arr, right + 1, high);
    }

    public static void swap(Patient arr[], int i, int j) {

        if (i != j) {
            Patient temp = arr[i];
            arr[i] = arr[j];
            arr[j] = temp;

            quickSwaps++;
        }
    }

    public static void display(Patient arr[], int count) {

        System.out.println("Patient ID\tUrgency\tArrival Time");

        for (int i = 0; i < count && i < arr.length; i++) {

            int hours = arr[i].arrival / 60;
            int minutes = arr[i].arrival % 60;

            System.out.printf("%d\t\t%d\t%02d:%02d%n",
                    arr[i].id, arr[i].urgency, hours, minutes);
        }
    }

    public static void main(String[] args) {

        int n = 20000;

        Patient patients[] = new Patient[n];

        Random random = new Random();

        for (int i = 0; i < n; i++) {

            int id = 1001 + i;
            int urgency = random.nextInt(5) + 1;
            int arrival = random.nextInt(1440);

            patients[i] = new Patient(id, urgency, arrival);
        }

        Patient selectionData[] = Arrays.copyOf(patients, n);
        Patient quickData[] = Arrays.copyOf(patients, n);

        long start1 = System.nanoTime();
        selectionSort(selectionData);
        long end1 = System.nanoTime();

        long start2 = System.nanoTime();
        quickSort(quickData, 0, n - 1);
        long end2 = System.nanoTime();

        long selectionTime = end1 - start1;
        long quickTime = end2 - start2;

        System.out.println("HOSPITAL APPOINTMENT SORTING");
        System.out.println("Total Patient Records: " + n);

        System.out.println("\nSELECTION SORT");
        System.out.println("Number of Swaps: " + selectionSwaps);
        System.out.println("Execution Time: " + selectionTime + " ns");
        System.out.println("Execution Time: " + selectionTime / 1000000.0 + " ms");

        System.out.println("\nQUICK SORT");
        System.out.println("Number of Swaps: " + quickSwaps);
        System.out.println("Execution Time: " + quickTime + " ns");
        System.out.println("Execution Time: " + quickTime / 1000000.0 + " ms");

        System.out.println("\nTIME COMPLEXITY");
        System.out.println("Selection Sort: O(n^2)");
        System.out.println("Quick Sort: O(n log n) average");

        System.out.println("\nFIRST 10 SORTED APPOINTMENTS");
        display(selectionData, 10);

        System.out.println("\nSORTING VALIDATION");
        System.out.println("Selection Sort Correct: " + isSorted(selectionData));
        System.out.println("Quick Sort Correct: " + isSorted(quickData));
    }
}
```

## Sample Output

*Execution time, swap counts and patient records vary because the program uses random data.*

```text
HOSPITAL APPOINTMENT SORTING
Total Patient Records: 20000

SELECTION SORT
Number of Swaps: Varies
Execution Time: Varies

QUICK SORT
Number of Swaps: Varies
Execution Time: Varies

TIME COMPLEXITY
Selection Sort: O(n^2)
Quick Sort: O(n log n) average

FIRST 10 SORTED APPOINTMENTS
Patient ID    Urgency    Arrival Time
...

SORTING VALIDATION
Selection Sort Correct: true
Quick Sort Correct: true
```

## Explanation

1. Creates 20,000 patient records with random urgency and arrival times.
2. Sorts patients first by urgency and then by arrival time.
3. Selection Sort repeatedly selects the smallest patient record.
4. Quick Sort divides the records using a pivot and sorts them.
5. Measures execution time, counts swaps and validates both sorted arrays.

