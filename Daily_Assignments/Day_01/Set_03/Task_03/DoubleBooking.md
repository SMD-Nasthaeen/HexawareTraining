# Task 3 – Hospital Double Booking Detection

## 1. Objective

To detect duplicate hospital appointments using a HashSet. A double booking occurs when the same patient is assigned to the same time slot more than once.

## 2. Java Code

```java
package day01_set3;

import java.util.HashSet;
import java.util.Random;

public class DoubleBooking {

    public static void main(String[] args) {

        int totalAppointments = 20000;
        int totalPatients = 20000;

        String slots[] = {
            "09:00 AM", "10:00 AM", "11:00 AM", "12:00 PM",
            "01:00 PM", "02:00 PM", "03:00 PM", "04:00 PM"
        };

        Random random = new Random();
        HashSet<String> bookedSlots = new HashSet<>();

        int duplicateCount = 0;

        System.out.println(" HOSPITAL DOUBLE BOOKING DETECTION ");

        for (int i = 0; i < totalAppointments; i++) {

            int patientID = 1001 + random.nextInt(totalPatients);
            String slot = slots[random.nextInt(slots.length)];

            String key = patientID + "-" + slot;

            if (bookedSlots.contains(key)) {

                duplicateCount++;

                if (duplicateCount <= 10) {
                    System.out.println("Double Booking Found: "
                            + "Patient ID: " + patientID
                            + ", Slot: " + slot);
                }

            } else {
                bookedSlots.add(key);
            }
        }

        System.out.println("\n  FINAL RESULTS ");
        System.out.println("Total Appointments: " + totalAppointments);
        System.out.println("Unique Bookings: " + bookedSlots.size());
        System.out.println("Total Double Bookings: " + duplicateCount);

        System.out.println("\n   TIME COMPLEXITY ");
        System.out.println("HashSet Search: O(1) Average");
        System.out.println("Overall Time Complexity: O(n) Average");
    }
}
```

## 3. Sample Output

*The output below is from one execution. Since appointments are randomly generated, the results may vary.*

```text
HOSPITAL DOUBLE BOOKING DETECTION

Double Booking Found: Patient ID: 11280, Slot: 02:00 PM
Double Booking Found: Patient ID: 1603, Slot: 11:00 AM
Double Booking Found: Patient ID: 8285, Slot: 04:00 PM
Double Booking Found: Patient ID: 18089, Slot: 11:00 AM
Double Booking Found: Patient ID: 19849, Slot: 01:00 PM
Double Booking Found: Patient ID: 4514, Slot: 03:00 PM
Double Booking Found: Patient ID: 7551, Slot: 01:00 PM
Double Booking Found: Patient ID: 15973, Slot: 11:00 AM
Double Booking Found: Patient ID: 3139, Slot: 02:00 PM
Double Booking Found: Patient ID: 15572, Slot: 03:00 PM

FINAL RESULTS
Total Appointments: 20000
Unique Bookings: 18816
Total Double Bookings: 1184

TIME COMPLEXITY
HashSet Search: O(1) Average
Overall Time Complexity: O(n) Average
```

## 4. Short Explanation

1. Generates 20,000 random appointments for 20,000 patients.
2. Randomly assigns one of the available time slots to each patient.
3. Creates a unique key using the patient ID and time slot.
4. Uses `HashSet.contains()` to check whether the same patient already has that slot.
5. If the key exists, it counts a double booking; otherwise, it adds the key to the HashSet.
6. Displays the first 10 duplicate bookings and the final results.

## 5. Complexity Analysis

| Operation | Time Complexity |
|---|---|
| HashSet Search | O(1) Average |
| HashSet Insert | O(1) Average |
| Processing All Appointments | O(n) Average |

- **Best Case:** O(n)
- **Average Case:** O(n)
- **Worst Case:** O(n²) in the theoretical worst case of severe hash collisions.
- **Space Complexity:** O(n), where n is the number of unique bookings.

