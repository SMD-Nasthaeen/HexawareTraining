# Day 1 – Set 1 – Task 5: Greedy Algorithm for Refund Calculation

## Objective

Implement a Greedy Algorithm to calculate a refund using the available coin denominations. Understand why a greedy approach does not always produce the minimum number of coins.

## Java Code

```java
public class GreedyRefund {

    public static void greedy(int[] coins, int amount) {

        int count = 0;

        System.out.println("Refund Amount: " + amount);
        System.out.print("Coins Used: ");

        for (int i = 0; i < coins.length; i++) {

            while (amount >= coins[i]) {

                amount = amount - coins[i];
                count++;

                System.out.print(coins[i] + " ");
            }
        }

        System.out.println("\nTotal Coins: " + count);
    }

    public static void main(String[] args) {

        // Successful case
        int[] coins1 = {10, 5, 2, 1};

        System.out.println("Successful Case:");
        greedy(coins1, 18);

        // Failure case
        int[] coins2 = {4, 3, 1};

        System.out.println("\nFailure Case:");
        greedy(coins2, 6);
    }
}
```

## Expected Output

```text
Successful Case:
Refund Amount: 18
Coins Used: 10 5 2 1
Total Coins: 4

Failure Case:
Refund Amount: 6
Coins Used: 4 1 1
Total Coins: 3
```

## Explanation

The Greedy Algorithm selects the largest possible coin denomination at each step until the refund amount becomes zero.

### Successful Case

- Refund amount = 18
- Available coins = 10, 5, 2, 1
- Selected coins = 10 + 5 + 2 + 1
- Total coins = 4

For this example, the greedy approach gives the minimum number of coins.

### Failure Case

- Refund amount = 6
- Available coins = 4, 3, 1
- Greedy selection = 4 + 1 + 1
- Total coins = 3

However, selecting 3 + 3 requires only 2 coins.

Therefore, Greedy does not always produce the optimal solution.

## Complexity Analysis

Let:
- n = Number of coin denominations
- k = Number of coins selected

| Complexity | Value | Explanation |
|---|---|---|
| Time | O(n + k) | Checks denominations and selects coins |
| Space | O(1) | Uses only a fixed number of variables |

.