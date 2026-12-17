# Day 02 - Set 01 - Task 01

## Product Category BST

### Program

```java
package com.hexaware;

public class ProductCategoryTree {

    static class CategoryNode {
        String name;
        CategoryNode leftChild;
        CategoryNode rightChild;

        CategoryNode(String name) {
            this.name = name;
            leftChild = null;
            rightChild = null;
        }
    }

    public static CategoryNode addCategory(CategoryNode root, String name) {

        if (root == null) {
            return new CategoryNode(name);
        }

        int comparison = name.compareTo(root.name);

        if (comparison < 0) {
            root.leftChild = addCategory(root.leftChild, name);
        } 
        else if (comparison > 0) {
            root.rightChild = addCategory(root.rightChild, name);
        }

        return root;
    }

    public static boolean findCategory(CategoryNode root, String target) {

        if (root == null) {
            return false;
        }

        int comparison = target.compareTo(root.name);

        if (comparison == 0) {
            return true;
        }

        if (comparison < 0) {
            return findCategory(root.leftChild, target);
        }

        return findCategory(root.rightChild, target);
    }

    public static void displaySorted(CategoryNode root) {
        if (root != null) {
            displaySorted(root.leftChild);
            System.out.print(root.name + " ");
            displaySorted(root.rightChild);
        }
    }

    public static void displayRootFirst(CategoryNode root) {
        if (root != null) {
            System.out.print(root.name + " ");
            displayRootFirst(root.leftChild);
            displayRootFirst(root.rightChild);
        }
    }

    public static void displayRootLast(CategoryNode root) {
        if (root != null) {
            displayRootLast(root.leftChild);
            displayRootLast(root.rightChild);
            System.out.print(root.name + " ");
        }
    }

    public static void main(String[] args) {

        CategoryNode categoryRoot = null;

        String[] productGroups = {
            "Garden", "Books", "Tablets", "Appliances",
            "Music", "Decor", "Pet Supplies", "Cameras",
            "Outdoor", "Jewelry", "Luggage", "Headphones"
        };

        for (String group : productGroups) {
            categoryRoot = addCategory(categoryRoot, group);
        }

        System.out.println("Categories in Alphabetical Order:");
        displaySorted(categoryRoot);

        System.out.println("\n\nRoot First Traversal:");
        displayRootFirst(categoryRoot);

        System.out.println("\n\nRoot Last Traversal:");
        displayRootLast(categoryRoot);

        System.out.println("\n\nCategory Search:");

        System.out.println("Tablets: "
                + findCategory(categoryRoot, "Tablets"));

        System.out.println("Groceries: "
                + findCategory(categoryRoot, "Groceries"));
    }
}
```

### Expected Output

```text
Categories in Alphabetical Order:
Appliances Books Cameras Decor Garden Headphones Jewelry Luggage Music Outdoor Pet Supplies Tablets

Root First Traversal:
Garden Books Appliances Decor Cameras Tablets Music Jewelry Headphones Luggage Pet Supplies Outdoor

Root Last Traversal:
Appliances Cameras Decor Books Headphones Luggage Jewelry Outdoor Pet Supplies Music Tablets Garden

Category Search:
Tablets: true
Groceries: false
```

### Explanation

A Binary Search Tree (BST) is used to store product categories alphabetically.

- If a category is alphabetically smaller than the current node, it is inserted into the left subtree.
- If it is alphabetically greater, it is inserted into the right subtree.
- If the category already exists, it is not inserted again.
- Searching compares category names and moves left or right depending on the comparison.

**Tree Traversals:**

1. Inorder: Left → Root → Right. Displays categories alphabetically.
2. Preorder: Root → Left → Right.
3. Postorder: Left → Right → Root.

### Complexity Analysis

| Operation | Best Case | Average Case | Worst Case |
|---|---|---|---|
| Insertion | O(1) | O(log n) | O(n) |
| Search | O(1) | O(log n) | O(n) |
| Traversal | O(n) | O(n) | O(n) |

Space Complexity: O(n) for storing the BST. Recursive operations also use O(h) stack space, where h is the tree height.

### Decision Table

| Problem | Data Structure | Reason |
|---|---|---|
| Category organization | BST | Maintains alphabetical ordering |
| Category lookup | BST | Searches by comparing values |
| Alphabetical display | Inorder Traversal | Visits nodes in sorted order |