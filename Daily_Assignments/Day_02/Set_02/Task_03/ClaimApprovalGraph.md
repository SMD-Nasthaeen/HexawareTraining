# Day 2 – Set 2 – Task 3: Claim Approval Using Graphs

## Java Code

```java
import java.util.*;

public class ClaimApprovalGraph {

    HashMap<String, ArrayList<String>> graph = new HashMap<>();

    void addStage(String stage) {
        graph.putIfAbsent(stage, new ArrayList<>());
    }

    void addEdge(String from, String to) {
        addStage(from);
        addStage(to);
        graph.get(from).add(to);
    }

    ArrayList<String> bfs(String start, String end) {

        ArrayList<String> path = new ArrayList<>();

        if (!graph.containsKey(start) || !graph.containsKey(end)) {
            return path;
        }

        Queue<String> queue = new LinkedList<>();
        HashMap<String, String> parent = new HashMap<>();
        HashSet<String> visited = new HashSet<>();

        queue.add(start);
        visited.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(end)) {
                String node = end;

                while (node != null) {
                    path.add(0, node);
                    node = parent.get(node);
                }

                return path;
            }

            for (String next : graph.get(current)) {

                if (!visited.contains(next)) {
                    visited.add(next);
                    parent.put(next, current);
                    queue.add(next);
                }
            }
        }

        return path;
    }

    boolean hasCycle() {

        HashSet<String> visited = new HashSet<>();
        HashSet<String> recursionStack = new HashSet<>();

        for (String stage : graph.keySet()) {

            if (detectCycle(stage, visited, recursionStack)) {
                return true;
            }
        }

        return false;
    }

    boolean detectCycle(String stage, HashSet<String> visited,
                        HashSet<String> recursionStack) {

        if (recursionStack.contains(stage)) {
            return true;
        }

        if (visited.contains(stage)) {
            return false;
        }

        visited.add(stage);
        recursionStack.add(stage);

        for (String next : graph.get(stage)) {

            if (detectCycle(next, visited, recursionStack)) {
                return true;
            }
        }

        recursionStack.remove(stage);

        return false;
    }

    public static void main(String[] args) {

        ClaimApprovalGraph claims = new ClaimApprovalGraph();

        claims.addEdge("Registration", "Assessment");
        claims.addEdge("Assessment", "Surveyor");
        claims.addEdge("Assessment", "Settlement");
        claims.addEdge("Surveyor", "Settlement");

        System.out.println("Shortest Approval Path:");

        ArrayList<String> path = claims.bfs("Registration", "Settlement");

        if (path.isEmpty()) {
            System.out.println("No path found");
        } else {
            System.out.println(String.join(" -> ", path));
        }

        System.out.println("\nCycle Detection:");

        if (claims.hasCycle()) {
            System.out.println("Cycle Detected");
        } else {
            System.out.println("No Cycle Detected");
        }

        ClaimApprovalGraph cyclicGraph = new ClaimApprovalGraph();

        cyclicGraph.addEdge("Registration", "Assessment");
        cyclicGraph.addEdge("Assessment", "Surveyor");
        cyclicGraph.addEdge("Surveyor", "Registration");

        System.out.println("\nTesting Cyclic Graph:");

        if (cyclicGraph.hasCycle()) {
            System.out.println("Cycle Detected");
        } else {
            System.out.println("No Cycle Detected");
        }
    }
}
```

## Graph Representation

The claim approval process is represented as a directed graph.

```text
Registration
      |
      v
 Assessment
    /   \
   v     v
Surveyor Settlement
   |
   v
Settlement
```

Each arrow represents the direction in which a claim moves between approval stages.

## Sample Output

```text
Shortest Approval Path:
Registration -> Assessment -> Settlement

Cycle Detection:
No Cycle Detected

Testing Cyclic Graph:
Cycle Detected
```

## Explanation

**1. Graph Representation**

- A HashMap stores each approval stage and its connected stages.
- Each stage is represented as a vertex.
- Each directed connection is represented as an edge.

**2. BFS – Breadth First Search**

- BFS uses a Queue.
- It visits nodes level by level.
- A visited set prevents visiting the same stage repeatedly.
- A parent map stores the previous stage.
- The shortest path is reconstructed using the parent map.

In this example, BFS finds the shortest path:

Registration → Assessment → Settlement.

**3. DFS – Depth First Search**

- DFS explores one path deeply before moving to another.
- A visited set tracks visited stages.
- A recursion stack tracks stages currently being explored.
- If a stage is encountered again in the recursion stack, a cycle exists.

The second graph demonstrates a cycle:

Registration → Assessment → Surveyor → Registration.

## Complexity Analysis

Let V represent the number of vertices (stages) and E represent the number of edges (connections).

| Operation | Time Complexity |
|---|---|
| Add stage | O(1) average |
| Add directed edge | O(1) average |
| BFS shortest path | O(V + E) |
| DFS cycle detection | O(V + E) |

**Space Complexity:** O(V + E) for graph storage and O(V) auxiliary space for BFS and DFS.