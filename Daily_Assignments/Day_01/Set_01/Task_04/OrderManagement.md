# Day 1 – Set 1 – Task 4: Order Management Using Stack and Queue

## Objective

Implement Stack and Queue data structures to manage order adjustments and order dispatching. Compare custom implementations with Java's built-in collections.

## Java Code

```java
import java.util.Stack;
import java.util.Queue;
import java.util.LinkedList;


class CustomStack {

    int[] stack = new int[10];
    int top = -1;

    void push(int amount) {

        if (top == stack.length - 1) {
            System.out.println("Stack is full");
            return;
        }

        top++;
        stack[top] = amount;
    }

    int pop() {

        if (top == -1) {
            return -1;
        }

        int amount = stack[top];
        top--;

        return amount;
    }
}


class CustomQueue {

    int[] queue = new int[10];
    int count = 0;

    void enqueue(int orderId) {

        if (count == queue.length) {
            System.out.println("Queue is full");
            return;
        }

        queue[count] = orderId;
        count++;
    }

    int dequeue() {

        if (count == 0) {
            return -1;
        }

        int orderId = queue[0];

        for (int i = 0; i < count - 1; i++) {
            queue[i] = queue[i + 1];
        }

        count--;

        return orderId;
    }
}

public class OrderManagement {

    public static void main(String[] args) {

       
        CustomStack cs = new CustomStack();

        int amount = 500;

        System.out.println("Custom Stack");
        System.out.println("Original Amount: " + amount);

        cs.push(amount);
        amount = 800;

        cs.push(amount);
        amount = 1000;

        System.out.println("Current Amount: " + amount);

        amount = cs.pop();
        System.out.println("After First Undo: " + amount);

        amount = cs.pop();
        System.out.println("After Second Undo: " + amount);

       
        Stack<Integer> stack = new Stack<>();

        amount = 500;

        System.out.println("\nBuilt-in Stack");
        System.out.println("Original Amount: " + amount);

        stack.push(amount);
        amount = 800;

        stack.push(amount);
        amount = 1000;

        System.out.println("Current Amount: " + amount);

        amount = stack.pop();
        System.out.println("After First Undo: " + amount);

        amount = stack.pop();
        System.out.println("After Second Undo: " + amount);

        
        CustomQueue cq = new CustomQueue();

        cq.enqueue(101);
        cq.enqueue(102);
        cq.enqueue(103);

        System.out.println("\nCustom Queue");
        System.out.println("Dispatched Order: " + cq.dequeue());
        System.out.println("Dispatched Order: " + cq.dequeue());

        
        Queue<Integer> queue = new LinkedList<>();

        queue.add(101);
        queue.add(102);
        queue.add(103);

        System.out.println("\nBuilt-in Queue");
        System.out.println("Dispatched Order: " + queue.poll());
        System.out.println("Dispatched Order: " + queue.poll());
    }
}
```

## Sample Output

```text
Custom Stack
Original Amount: 500
Current Amount: 1000
After First Undo: 800
After Second Undo: 500

Built-in Stack
Original Amount: 500
Current Amount: 1000
After First Undo: 800
After Second Undo: 500

Custom Queue
Dispatched Order: 101
Dispatched Order: 102

Built-in Queue
Dispatched Order: 101
Dispatched Order: 102
```

## Explanation



###  Custom vs Built-in Collections

| Operation | Custom Implementation | Built-in Collection |
|---|---|---|
| Stack Push | O(1) | O(1) amortized |
| Stack Pop | O(1) | O(1) |
| Queue Enqueue | O(1) | O(1) |
| Queue Dequeue | O(n) | O(1) |

## Complexity Analysis

| Data Structure | Best Case | Average Case | Worst Case | Space |
|---|---|---|---|---|
| Custom Stack Push | O(1) | O(1) | O(1) | O(n) |
| Custom Stack Pop | O(1) | O(1) | O(1) | O(n) |
| Custom Queue Enqueue | O(1) | O(1) | O(1) | O(n) |
| Custom Queue Dequeue | O(n) | O(n) | O(n) | O(n) |
| Built-in Stack Push/Pop | O(1) | O(1) | O(1) amortized for push | O(n) |
| Built-in Queue Add/Poll | O(1) | O(1) | O(1) | O(n) |

