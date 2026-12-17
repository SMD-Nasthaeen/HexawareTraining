# Day 02 - Set 01 - Task 04

## Traffic Analysis using Sliding Window

### Program

```java
package com.hexaware;

public class WebTrafficMonitor {

    public static void main(String[] args) {

        int[] minuteTraffic = new int[1440];

       
        for (int minute = 0; minute < minuteTraffic.length; minute++) {
            minuteTraffic[minute] = 40;
        }

        
        for (int minute = 840; minute < 1020; minute++) {
            minuteTraffic[minute] = 180;
        }

        int duration = 180;
        int currentTraffic = 0;

        
        for (int i = 0; i < duration; i++) {
            currentTraffic += minuteTraffic[i];
        }

        int highestTraffic = currentTraffic;
        int busiestStart = 0;

        
        for (int i = duration; i < minuteTraffic.length; i++) {

            currentTraffic += minuteTraffic[i];
            currentTraffic -= minuteTraffic[i - duration];

            if (currentTraffic > highestTraffic) {
                highestTraffic = currentTraffic;
                busiestStart = i - duration + 1;
            }
        }

        int busiestEnd = busiestStart + duration;

        System.out.printf("Busiest Period Starts: %02d:%02d%n",
                busiestStart / 60, busiestStart % 60);

        System.out.printf("Busiest Period Ends: %02d:%02d%n",
                busiestEnd / 60, busiestEnd % 60);

        System.out.println("Maximum Traffic Requests: " + highestTraffic);
    }
}
```

### Expected Output

```text
Busiest Period Starts: 14:00
Busiest Period Ends: 17:00
Maximum Traffic Requests: 32400
```

### Explanation

The Sliding Window technique is used to identify the continuous 180-minute period with the highest traffic.

1. Create an array containing 1,440 elements to represent every minute of a day.
2. Initialize normal traffic as 40 requests per minute.
3. Set traffic to 180 requests per minute between 2 PM and 5 PM.
4. Calculate the total traffic for the first 180-minute window.
5. Move the window one minute at a time.
6. Add the incoming minute's traffic and subtract the outgoing minute's traffic.
7. If the current total exceeds the previous maximum, update the maximum traffic and starting position.
8. Calculate and display the busiest period.

### Complexity Analysis

- **Time Complexity:** O(n) – Each minute is processed a constant number of times.
- **Auxiliary Space Complexity:** O(1) – Only a fixed number of variables are used by the sliding window.
- **Input Array Space:** O(n) – The traffic array stores 1,440 minute-wise values.

Here, n represents the number of minutes in the day.

### Sliding Window Working

For a 180-minute window:

- Incoming element: The next minute's traffic.
- Outgoing element: The first minute of the previous window.
- Current window total: Updated by adding the incoming value and subtracting the outgoing value.

This avoids recalculating the complete sum for every window.