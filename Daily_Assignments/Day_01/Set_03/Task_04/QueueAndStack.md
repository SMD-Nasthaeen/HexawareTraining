# Task 4 – Hospital Queue and Patient History Stack



##  Java Code

### A. Queue Implementation – HospitalQueue.java

```java
package day01_set3;

public class HospitalQueue {

    int queue[] = new int[100];
    int front = 0;
    int rear = -1;

    public void enqueue(int patientID) {

        if (rear == queue.length - 1) {
            System.out.println("Queue is full");
        } else {
            rear++;
            queue[rear] = patientID;
            System.out.println("Patient " + patientID + " added to waiting line");
        }
    }

    public void dequeue() {

        if (front > rear) {
            System.out.println("No patients waiting");
        } else {
            System.out.println("Patient " + queue[front] + " is being served");
            front++;
        }
    }

    public void display() {

        if (front > rear) {
            System.out.println("Waiting line is empty");
        } else {
            System.out.println("Patients in waiting line:");

            for (int i = front; i <= rear; i++) {
                System.out.println(queue[i]);
            }
        }
    }

    public static void main(String[] args) {

        HospitalQueue q = new HospitalQueue();

        q.enqueue(101);
        q.enqueue(102);
        q.enqueue(103);

        q.display();
        q.dequeue();
        q.display();
    }
}
```

###  Stack Implementation – PatientHistory.java

```java
package day01_set3;

public class PatientHistory {

    int stack[] = new int[100];
    int top = -1;

    public void push(int patientID) {

        if (top == stack.length - 1) {
            System.out.println("History is full");
        } else {
            top++;
            stack[top] = patientID;
            System.out.println("Patient " + patientID + " viewed");
        }
    }

    public void pop() {

        if (top == -1) {
            System.out.println("History is empty");
        } else {
            System.out.println("Removed patient: " + stack[top]);
            top--;
        }
    }

    public void peek() {

        if (top == -1) {
            System.out.println("No patient history available");
        } else {
            System.out.println("Recently viewed patient: " + stack[top]);
        }
    }

    public void display() {

        if (top == -1) {
            System.out.println("History is empty");
        } else {
            System.out.println("Recently viewed patients:");

            for (int i = top; i >= 0; i--) {
                System.out.println(stack[i]);
            }
        }
    }

    public static void main(String[] args) {

        PatientHistory history = new PatientHistory();

        history.push(101);
        history.push(102);
        history.push(103);

        history.peek();
        history.display();
        history.pop();
        history.display();
    }
}
```

##  Sample Output

### Queue Output

```text
Patient 101 added to waiting line
Patient 102 added to waiting line
Patient 103 added to waiting line
Patients in waiting line:
101
102
103
Patient 101 is being served
Patients in waiting line:
102
103
```

### Stack Output

```text
Patient 101 viewed
Patient 102 viewed
Patient 103 viewed
Recently viewed patient: 103
Recently viewed patients:
103
102
101
Removed patient: 103
Recently viewed patients:
102
101
```

##  Short Explanation

### Queue

1. Uses an integer array to store patient IDs.
2. `enqueue()` adds a patient at the rear.
3. `dequeue()` removes the patient at the front.
4. `display()` shows all waiting patients.
5. Follows FIFO (First In, First Out).

### Stack

1. Uses an integer array to store patient history.
2. `push()` adds a patient ID to the top.
3. `pop()` removes the most recently viewed patient.
4. `peek()` displays the latest patient without removing it.
5. `display()` shows history from newest to oldest.
6. Follows LIFO (Last In, First Out).

## Complexity Analysis

| Operation | Queue | Stack |
|---|---|---|
| Insert | O(1) | O(1) |
| Delete | O(1) | O(1) |
| Peek | Not implemented | O(1) |
| Display | O(n) | O(n) |
| Space | O(n) | O(n) |

