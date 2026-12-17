# Task 2 – Parcel Tracking Using HashMap

## Java Code

```java
package com.hexaware;

import java.util.HashMap;
import java.util.ArrayList;

public class ShipmentTracker {

    public static void main(String[] args) {

        HashMap<String, ArrayList<String>> shipmentRecords = new HashMap<>();

        String[] parcelIds = {
            "P201", "P202", "P203", "P201", "P201", "P202"
        };

        String[] locationNames = {
            "Chennai", "Coimbatore", "Bangalore",
            "Chennai", "Hyderabad", "Coimbatore"
        };

        System.out.println("===== SHIPMENT TRACKER =====");

        for (int index = 0; index < parcelIds.length; index++) {

            String parcelId = parcelIds[index];
            String location = locationNames[index];

            if (shipmentRecords.containsKey(parcelId)) {

                ArrayList<String> visitedLocations = shipmentRecords.get(parcelId);

                if (visitedLocations.contains(location)) {

                    System.out.println("Repeated Scan: "
                            + parcelId + " at " + location);
                } else {

                    visitedLocations.add(location);

                    System.out.println("Location Updated: "
                            + parcelId + " at " + location);
                }

            } else {

                ArrayList<String> visitedLocations = new ArrayList<>();

                visitedLocations.add(location);
                shipmentRecords.put(parcelId, visitedLocations);

                System.out.println("New Shipment: "
                        + parcelId + " at " + location);
            }
        }

        System.out.println("\n===== SHIPMENT RECORDS =====");

        for (String parcelId : shipmentRecords.keySet()) {
            System.out.println(parcelId + " : " + shipmentRecords.get(parcelId));
        }
    }
}
```

## Sample Output

```text
===== SHIPMENT TRACKER =====
New Shipment: P201 at Chennai
New Shipment: P202 at Coimbatore
New Shipment: P203 at Bangalore
Repeated Scan: P201 at Chennai
Location Updated: P201 at Hyderabad
Repeated Scan: P202 at Coimbatore

===== SHIPMENT RECORDS =====
P201 : [Chennai, Hyderabad]
P202 : [Coimbatore]
P203 : [Bangalore]
```

*Note: The order of parcel records in the final section may vary because HashMap does not guarantee iteration order.*

## Explanation

A HashMap stores data in key-value pairs. Here, the parcel tracking number is used as the key, and the list of scanned hub locations is stored as the value.

### 1. HashMap Creation

The `shipmentRecords` HashMap stores each parcel ID and its associated hub locations.

### 2. Checking Tracking Numbers

The `containsKey()` method checks whether a parcel ID already exists in the HashMap.

- If the parcel ID is new, a new list is created.
- If it already exists, its existing location list is retrieved using `get()`.

### 3. Detecting Duplicate Scans

The `contains()` method checks whether the current hub is already present in the parcel's location list.

- If the hub already exists, a repeated scan is reported.
- If the hub is different, it is added to the list.

### 4. Displaying Parcel Records

The final loop displays every parcel ID and its associated hub locations.

## Time and Space Complexity

Let:
- n = Total number of scan records.
- k = Number of unique hubs associated with a parcel.
- u = Total number of unique parcel-hub combinations.

| Operation | Time Complexity |
|---|---|
| HashMap Lookup | O(1) average |
| HashMap Insertion | O(1) average |
| Hub List Search | O(k) |
| Adding a New Hub | O(1) amortized |

**Overall Time Complexity:** O(n × k) in the worst case for this implementation, because each scan may search a parcel's hub list.

**Space Complexity:** O(n + u) is an upper bound for the stored records and lists. More precisely, O(p + u), where p is the number of unique parcel IDs.