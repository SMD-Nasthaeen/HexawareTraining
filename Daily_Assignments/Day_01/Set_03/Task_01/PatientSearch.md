# Day 1 – Set 3 – Task 1: Hospital Patient Record Search

## Objective

Implement Linear Search and Binary Search to find patient records using patient IDs. Compare their performance when searching through 20,000 sorted patient records with 1,000 search requests.

## Java Code

```java
import java.util.Random;

public class PatientSearch {

    static int linearSearch(int[] patientIds, int target) {

        int comparisons = 0;

        for (int i = 0; i < patientIds.length; i++) {

            comparisons++;

            if (patientIds[i] == target) {
                return comparisons;
            }
        }

        return comparisons;
    }

    static int binarySearch(int[] patientIds, int target) {

        int low = 0;
        int high = patientIds.length - 1;
        int comparisons = 0;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            comparisons++;

            if (patientIds[mid] == target) {
                return comparisons;
            }

            else if (patientIds[mid] < target) {
                low = mid + 1;
            }

            else {
                high = mid - 1;
            }
        }

        return comparisons;
    }

    public static void main(String[] args) {

        int totalPatients = 20000;
        int totalSearches = 1000;

        int[] patientIds = new int[totalPatients];

        for (int i = 0; i < totalPatients; i++) {
            patientIds[i] = 1001 + i;
        }

        Random random = new Random();

        int[] searchIds = new int[totalSearches];

        for (int i = 0; i < totalSearches; i++) {

            int index = random.nextInt(totalPatients);
            searchIds[i] = patientIds[index];
        }

        long linearComparisons = 0;
        long binaryComparisons = 0;

        long startLinear = System.nanoTime();

        for (int i = 0; i < totalSearches; i++) {
            linearComparisons += linearSearch(patientIds, searchIds[i]);
        }

        long endLinear = System.nanoTime();

        long startBinary = System.nanoTime();

        for (int i = 0; i < totalSearches; i++) {
            binaryComparisons += binarySearch(patientIds, searchIds[i]);
        }

        long endBinary = System.nanoTime();

        long linearTime = endLinear - startLinear;
        long binaryTime = endBinary - startBinary;

        System.out.println("===== HOSPITAL PATIENT SEARCH =====");

        System.out.println("Total Patient Records: " + totalPatients);
        System.out.println("Total Lookups: " + totalSearches);

        System.out.println("\n===== PERFORMANCE RESULTS =====");

        System.out.println("Linear Search Time: " + linearTime + " ns");
        System.out.println("Binary Search Time: " + binaryTime + " ns");

        System.out.println("\n===== TIME IN MILLISECONDS =====");

        System.out.println("Linear Search: " + linearTime / 1000000.0 + " ms");
        System.out.println("Binary Search: " + binaryTime / 1000000.0 + " ms");

        System.out.println("\n===== COMPARISON COUNT =====");

        System.out.println("Linear Search Comparisons: " + linearComparisons);
        System.out.println("Binary Search Comparisons: " + binaryComparisons);

        System.out.println("\n===== TIME COMPLEXITY =====");

        System.out.println("Linear Search: O(n)");
        System.out.println("Binary Search: O(log n)");
    }
}
```

## Sample Output

*Execution time and comparison counts may vary because the search IDs are generated randomly.*

```text
===== HOSPITAL PATIENT SEARCH =====
Total Patient Records: 20000
Total Lookups: 1000

===== PERFORMANCE RESULTS =====
Linear Search Time: Varies
Binary Search Time: Varies

===== TIME IN MILLISECONDS =====
Linear Search: Varies
Binary Search: Varies

===== COMPARISON COUNT =====
Linear Search Comparisons: Varies
Binary Search Comparisons: Varies

===== TIME COMPLEXITY =====
Linear Search: O(n)
Binary Search: O(log n)
```

## Explanation

Creates 20,000 sorted patient IDs and generates 1,000 random search requests.
Linear Search: Checks patient IDs one by one until the target is found.
Binary Search: Checks the middle element and repeatedly divides the search range into half.
Uses System.nanoTime() to measure execution time.
Counts the number of comparisons to compare both searching methods.

## Complexity Analysis

| Algorithm | Best Case | Average Case | Worst Case | Space |
|---|---|---|---|---|
| Linear Search | O(1) | O(n) | O(n) | O(1) |
| Binary Search | O(1) | O(log n) | O(log n) | O(1) |
