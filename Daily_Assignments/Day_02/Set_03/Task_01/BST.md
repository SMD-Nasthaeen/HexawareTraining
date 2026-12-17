# Task 1 – Logistics Hub Management Using BST

## Java Code

```java
package com.hexaware;

public class LogisticsTree {

    static class Hub {
        int id;
        Hub left;
        Hub right;

        Hub(int id) {
            this.id = id;
            left = null;
            right = null;
        }
    }

    static Hub mainRoot = null;

    public static Hub addHub(Hub current, int id) {

        if (current == null) {
            return new Hub(id);
        }

        if (id < current.id) {
            current.left = addHub(current.left, id);
        } else if (id > current.id) {
            current.right = addHub(current.right, id);
        }

        return current;
    }

    public static boolean findHub(Hub current, int value) {

        if (current == null) {
            return false;
        }

        if (current.id == value) {
            return true;
        }

        if (value < current.id) {
            return findHub(current.left, value);
        }

        return findHub(current.right, value);
    }

    public static int getHeight(Hub current) {

        if (current == null) {
            return -1;
        }

        int left = getHeight(current.left);
        int right = getHeight(current.right);

        return Math.max(left, right) + 1;
    }

    public static void main(String[] args) {

        int[] locations = {50, 30, 70, 20, 40, 60, 80};

        for (int value : locations) {
            mainRoot = addHub(mainRoot, value);
        }

        int findId = 60;

        System.out.println("===== HUB MANAGEMENT SYSTEM =====");
        System.out.println("Number of Hubs: " + locations.length);

        System.out.println("\nHub IDs Added:");

        for (int value : locations) {
            System.out.print(value + " ");
        }

        System.out.println("\n\nLooking for Hub: " + findId);

        if (findHub(mainRoot, findId)) {
            System.out.println("Hub Exists");
        } else {
            System.out.println("Hub Does Not Exist");
        }

        int originalHeight = getHeight(mainRoot);

        System.out.println("\nTree Height: " + originalHeight);
        System.out.println("Number of Levels: " + (originalHeight + 1));

        Hub linearRoot = null;
        int[] orderedIds = {10, 20, 30, 40, 50};

        for (int value : orderedIds) {
            linearRoot = addHub(linearRoot, value);
        }

        System.out.println("\n===== TESTING ORDERED INPUT =====");

        for (int value : orderedIds) {
            System.out.print(value + " ");
        }

        int orderedHeight = getHeight(linearRoot);

        System.out.println("\nHeight of Ordered Tree: " + orderedHeight);
        System.out.println("Number of Levels: " + (orderedHeight + 1));
    }
}
```

## Sample Output

```text
===== HUB MANAGEMENT SYSTEM =====
Number of Hubs: 7

Hub IDs Added:
50 30 70 20 40 60 80

Looking for Hub: 60
Hub Exists

Tree Height: 2
Number of Levels: 3

===== TESTING ORDERED INPUT =====
10 20 30 40 50
Height of Ordered Tree: 4
Number of Levels: 5
```

## Explanation

A Binary Search Tree (BST) is a data structure where values are arranged based on the following rules:

- Smaller values are stored in the left subtree.
- Greater values are stored in the right subtree.

### 1. Insertion

The `addHub()` method inserts a new hub ID into its correct position.

It compares the new ID with the current node:
- If smaller, it moves to the left.
- If greater, it moves to the right.
- If the position is empty, a new node is created.

Duplicate IDs are ignored.

### 2. Searching

The `findHub()` method checks whether a particular hub ID exists.

It compares the target value with the current node and moves left or right depending on the comparison.

If the value is found, it returns `true`. Otherwise, it returns `false`.

### 3. Height Calculation

The `getHeight()` method calculates the longest path from the root node to a leaf node.

It recursively calculates the height of the left and right subtrees and returns the greater height plus one.

The height of an empty tree is considered -1.

### 4. Effect of Sorted Input

When sorted values are inserted into a BST, each new value is added to the right side of the previous node.

For example, inserting `10, 20, 30, 40, 50` creates a right-skewed tree.

This tree behaves similarly to a linked list, increasing its height and reducing searching efficiency.

## Time and Space Complexity

| Operation | Average Case | Worst Case |
|---|---|---|
| Insertion | O(log n) | O(n) |
| Searching | O(log n) | O(n) |
| Height Calculation | O(n) | O(n) |

**Space Complexity:** O(h) for recursive operations, where h represents the height of the tree. In the worst case, it becomes O(n).