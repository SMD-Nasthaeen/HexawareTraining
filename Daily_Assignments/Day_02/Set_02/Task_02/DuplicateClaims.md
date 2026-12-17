# Day 2 – Set 2 – Task 2: Duplicate Claim Detection Using Hashing

## Java Code

```java
import java.util.HashSet;

public class DuplicateClaims {

    public static void checkDuplicates(String[] policyNumbers, String[] incidentDates) {

        HashSet<String> claims = new HashSet<>();

        for (int i = 0; i < policyNumbers.length; i++) {

            String policy = policyNumbers[i]
                    .replaceAll("\\s+", "")
                    .toUpperCase();

            String date = incidentDates[i]
                    .replaceAll("\\s+", "")
                    .toUpperCase();

            String key = policy + "-" + date;

            if (claims.contains(key)) {
                System.out.println("Duplicate Claim Found: " + policyNumbers[i]);
            } else {
                claims.add(key);
            }
        }
    }

    public static void main(String[] args) {

        String[] policyNumbers = {
            "POL-101",
            "POL-102",
            "pol-101",
            " POL-103 ",
            "POL-102"
        };

        String[] incidentDates = {
            "2026-12-10",
            "2026-12-11",
            "2026-12-10",
            "2026-12-12",
            "2026-12-11"
        };

        System.out.println("Checking Claims:");

        checkDuplicates(policyNumbers, incidentDates);

        System.out.println("\nChecking Empty Input:");

        checkDuplicates(new String[0], new String[0]);
    }
}
```

## Sample Output

```text
Checking Claims:
Duplicate Claim Found: pol-101
Duplicate Claim Found: POL-102

Checking Empty Input:
```

## Explanation

1. A `HashSet` is used to store unique claim combinations.
2. The policy number is converted to uppercase using `toUpperCase()`.
3. Spaces are removed using `replaceAll("\\s+", "")`.
4. The incident date is also normalized.
5. A key is created using the normalized policy number and incident date.
6. The `contains()` method checks whether the combination already exists.
7. If the key exists, the claim is identified as a duplicate. Otherwise, it is added to the HashSet.

**Example:**

| Original Policy Number | Incident Date | Normalized Key |
|---|---|---|
| POL-101 | 2026-12-10 | POL-101-2026-12-10 |
| pol-101 | 2026-12-10 | POL-101-2026-12-10 |
| POL-102 | 2026-12-11 | POL-102-2026-12-11 |

The first and second claims have the same normalized key, so the second claim is identified as a duplicate.

## How Hash Collisions Are Handled

A hash collision occurs when two different keys produce the same hash value.

Java's HashSet handles collisions internally:

- It uses `hashCode()` to identify the storage location.
- If multiple keys map to the same location, it uses `equals()` to distinguish them.
- If the keys are different, both can be stored.
- If the keys are equal, the duplicate is not stored.

Therefore, different claims are not incorrectly treated as duplicates just because their hash values collide.

## Complexity Analysis

Let `n` be the number of claims.

| Operation | Complexity |
|---|---|
| Normalization and key creation | O(k) per claim |
| HashSet insertion | O(1) average |
| HashSet lookup | O(1) average |
| Overall Time Complexity | O(n × k) average |
| Space Complexity | O(n × k) |

Here, `k` represents the average length of the policy number and date strings. If string lengths are treated as bounded, the average overall time complexity is O(n) and space complexity is O(n).