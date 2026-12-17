# Day 2 – Set 2 – Task 1: Binary Search Tree for Insurance Claims

## Java Code

```java
class Node {
    int claimId;
    Node left, right;

    Node(int claimId) {
        this.claimId = claimId;
        left = right = null;
    }
}

public class ClaimBST {

    Node root;

    Node insert(Node root, int claimId) {

        if (root == null) {
            return new Node(claimId);
        }

        if (claimId < root.claimId) {
            root.left = insert(root.left, claimId);
        } else if (claimId > root.claimId) {
            root.right = insert(root.right, claimId);
        }

        return root;
    }

    boolean search(Node root, int claimId) {

        if (root == null) {
            return false;
        }

        if (root.claimId == claimId) {
            return true;
        }

        if (claimId < root.claimId) {
            return search(root.left, claimId);
        }

        return search(root.right, claimId);
    }

    void inorder(Node root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.claimId + " ");
            inorder(root.right);
        }
    }

    void preorder(Node root) {
        if (root != null) {
            System.out.print(root.claimId + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    void postorder(Node root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.claimId + " ");
        }
    }

    public static void main(String[] args) {

        ClaimBST tree = new ClaimBST();

        int[] claimIds = {50, 30, 70, 20, 40, 60, 80};

        for (int id : claimIds) {
            tree.root = tree.insert(tree.root, id);
        }

        System.out.print("Inorder Traversal: ");
        tree.inorder(tree.root);

        System.out.print("\nPreorder Traversal: ");
        tree.preorder(tree.root);

        System.out.print("\nPostorder Traversal: ");
        tree.postorder(tree.root);

        int searchId = 60;

        System.out.println("\n\nSearching Claim ID: " + searchId);

        if (tree.search(tree.root, searchId)) {
            System.out.println("Claim ID Found");
        } else {
            System.out.println("Claim ID Not Found");
        }
    }
}
```

## Sample Output

```text
Inorder Traversal: 20 30 40 50 60 70 80
Preorder Traversal: 50 30 20 40 70 60 80
Postorder Traversal: 20 40 30 60 80 70 50

Searching Claim ID: 60
Claim ID Found
```

## Explanation

**1. Insertion**

- If the current node is null, create a new node.
- If the claim ID is smaller, insert it into the left subtree.
- If the claim ID is greater, insert it into the right subtree.
- Duplicate claim IDs are ignored.

**2. Searching**

- Compare the search ID with the current node.
- If both are equal, the claim is found.
- If the search ID is smaller, search the left subtree.
- Otherwise, search the right subtree.

**3. Tree Traversals**

| Traversal | Visiting Order |
|---|---|
| Inorder | Left → Root → Right |
| Preorder | Root → Left → Right |
| Postorder | Left → Right → Root |

Inorder traversal gives claim IDs in sorted ascending order because of the Binary Search Tree property.

## Complexity Analysis

Let `n` be the number of claim IDs and `h` be the height of the tree.

| Operation | Average Case | Worst Case |
|---|---|---|
| Insertion | O(log n) | O(n) |
| Searching | O(log n) | O(n) |
| Inorder Traversal | O(n) | O(n) |
| Preorder Traversal | O(n) | O(n) |
| Postorder Traversal | O(n) | O(n) |

**Space Complexity:** O(h) for recursive operations. In the worst case, O(n).