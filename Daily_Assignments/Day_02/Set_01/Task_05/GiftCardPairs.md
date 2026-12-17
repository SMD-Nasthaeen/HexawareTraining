# Day 02 - Set 01 - Task 05

## Gift Card Pair Search using Two Pointers

### Program

```java
package com.hexaware;

public class GiftVoucherFinder {

    public static void main(String[] args) {

        int[] voucherValues = {120, 180, 240, 320, 380, 460, 520, 580};
        int requiredAmount = 700;

        int start = 0;
        int end = voucherValues.length - 1;

        boolean pairExists = false;

        while (start < end) {

            int currentSum = voucherValues[start] + voucherValues[end];

            if (currentSum == requiredAmount) {

                System.out.println(voucherValues[start] + " + "
                        + voucherValues[end] + " = " + requiredAmount);

                pairExists = true;
                start++;
                end--;
            }
            else if (currentSum < requiredAmount) {
                start++;
            }
            else {
                end--;
            }
        }

        if (!pairExists) {
            System.out.println("No matching voucher pairs found.");
        }
    }
}
```

### Expected Output

```text
120 + 580 = 700
180 + 520 = 700
240 + 460 = 700
320 + 380 = 700
```

### Explanation

The Two Pointers technique is used to find two gift-card values whose sum equals the required amount.

1. Start with two pointers: one at the beginning and another at the end of the sorted array.
2. Calculate the sum of the values at both pointers.
3. If the sum equals the target, print the pair and move both pointers inward.
4. If the sum is smaller than the target, move the left pointer forward.
5. If the sum is greater than the target, move the right pointer backward.
6. Continue until both pointers meet.
7. If no matching pair is found, display a message.

### Complexity Analysis

- **Time Complexity:** O(n) – Each pointer moves through the array at most once.
- **Auxiliary Space Complexity:** O(1) – Only a fixed number of variables are used.

### Decision Table

| Condition | Action |
|---|---|
| Current sum equals target | Print pair and move both pointers |
| Current sum is smaller | Move left pointer forward |
| Current sum is greater | Move right pointer backward |
| Left pointer meets right pointer | Stop searching |