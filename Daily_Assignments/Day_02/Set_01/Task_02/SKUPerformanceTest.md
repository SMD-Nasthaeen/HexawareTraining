# Day 02 - Set 01 - Task 02

## SKU Lookup using Hash Table and HashMap

### Program

```java
package com.hexaware;

import java.util.HashMap;

class ProductItem {
    int skuCode;
    String productName;
    ProductItem nextItem;

    ProductItem(int skuCode, String productName) {
        this.skuCode = skuCode;
        this.productName = productName;
        this.nextItem = null;
    }
}

class ProductHashTable {

    ProductItem[] buckets;

    ProductHashTable(int capacity) {
        buckets = new ProductItem[capacity];
    }

    public int getBucketIndex(int skuCode) {
        return Math.floorMod(skuCode, buckets.length);
    }

    public void addProduct(int skuCode, String productName) {

        int position = getBucketIndex(skuCode);
        ProductItem current = buckets[position];

        while (current != null) {

            if (current.skuCode == skuCode) {
                current.productName = productName;
                return;
            }

            current = current.nextItem;
        }

        ProductItem newItem = new ProductItem(skuCode, productName);
        newItem.nextItem = buckets[position];
        buckets[position] = newItem;
    }

    public String findProduct(int skuCode) {

        int position = getBucketIndex(skuCode);
        ProductItem current = buckets[position];

        while (current != null) {

            if (current.skuCode == skuCode) {
                return current.productName;
            }

            current = current.nextItem;
        }

        return null;
    }
}

public class SKUPerformanceTest {

    public static void main(String[] args) {

        ProductHashTable demoTable = new ProductHashTable(12);

        demoTable.addProduct(205, "Monitor");
        demoTable.addProduct(217, "Keyboard");

        System.out.println("Hash Collision Test:");

        System.out.println("Bucket of 205: "
                + demoTable.getBucketIndex(205));

        System.out.println("Bucket of 217: "
                + demoTable.getBucketIndex(217));

        System.out.println("Product 205: "
                + demoTable.findProduct(205));

        System.out.println("Product 217: "
                + demoTable.findProduct(217));

        int totalProducts = 100000;
        int firstSKU = 50001;

        ProductHashTable manualTable = new ProductHashTable(12000);
        HashMap<Integer, String> javaMap = new HashMap<>();

        for (int i = 0; i < totalProducts; i++) {

            int sku = firstSKU + i;
            String name = "Item" + sku;

            manualTable.addProduct(sku, name);
            javaMap.put(sku, name);
        }

        int manualCount = 0;
        int builtInCount = 0;

        long startTime = System.nanoTime();

        for (int i = 0; i < totalProducts; i++) {

            int sku = firstSKU + i;

            if (manualTable.findProduct(sku) != null) {
                manualCount++;
            }
        }

        long manualDuration = System.nanoTime() - startTime;

        startTime = System.nanoTime();

        for (int i = 0; i < totalProducts; i++) {

            int sku = firstSKU + i;

            if (javaMap.get(sku) != null) {
                builtInCount++;
            }
        }

        long builtInDuration = System.nanoTime() - startTime;

        System.out.println("\nLookup Performance:");

        System.out.println("Custom Hash Table:");
        System.out.println("Products found: " + manualCount);
        System.out.println("Execution time: " + manualDuration + " ns");

        System.out.println("\nJava HashMap:");
        System.out.println("Products found: " + builtInCount);
        System.out.println("Execution time: " + builtInDuration + " ns");
    }
}
```

### Expected Output

```text
Hash Collision Test:
Bucket of 205: 1
Bucket of 217: 1
Product 205: Monitor
Product 217: Keyboard

Lookup Performance:
Custom Hash Table:
Products found: 100000
Execution time: [varies]

Java HashMap:
Products found: 100000
Execution time: [varies]
```

Execution times depend on the system and JVM, so they may differ between runs.

### Collision Demonstration

Hash Function:

`SKU % Table Size`

For the demonstration:

- 205 % 12 = 1
- 217 % 12 = 1

Both SKU values are assigned to bucket index 1.

**Bucket representation:**

```text
Index 1 -> 217 (Keyboard) -> 205 (Monitor) -> null
```

This technique is called **Separate Chaining**. Multiple entries are stored in the same bucket using a linked list.

### Explanation

1. Create a custom hash table using an array of linked-list nodes.
2. Calculate the bucket index using the SKU and table capacity.
3. Insert products into the calculated bucket.
4. If multiple SKUs produce the same index, store them using linked-list chaining.
5. During searching, calculate the bucket index and traverse the linked list to find the required SKU.
6. Create a Java `HashMap` to perform the same SKU storage and lookup operations.
7. Use `System.nanoTime()` to measure the lookup duration of both implementations.

### Complexity Analysis

Let `n` represent the number of products and `m` represent the number of buckets.

| Algorithm | Best Case | Average Case | Worst Case | Space |
|---|---|---|---|---|
| Custom Hash Table | O(1) | O(1 + n/m) | O(n) | O(n + m) |
| Java HashMap | O(1) | O(1) | O(n) | O(n) |

Note: Java HashMap can use balanced trees for heavily collided buckets. For comparable keys such as Integer, tree-based lookup can take O(log n) time in those buckets.

### Decision Table

| Problem | Data Structure / Method | Reason |
|---|---|---|
| SKU lookup | Custom Hash Table | Fast key-based searching |
| Collision handling | Linked List | Stores multiple entries in one bucket |
| Large-scale lookup | HashMap | Provides automatic resizing and collision management |
| Performance comparison | System.nanoTime() | Measures execution duration |