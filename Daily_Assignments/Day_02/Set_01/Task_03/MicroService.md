# Day 02 - Set 01 - Task 03

## Microservice Deployment Dependencies

### Program

```java
package com.hexaware;

import java.util.*;

public class ServiceDeploymentPlanner {

    static Map<String, List<String>> dependencies = new LinkedHashMap<>();

    static Set<String> completed = new HashSet<>();
    static Set<String> currentPath = new HashSet<>();

    static List<String> deploymentSequence = new ArrayList<>();

    public static boolean explore(String module) {

        if (currentPath.contains(module)) {
            return false;
        }

        if (completed.contains(module)) {
            return true;
        }

        currentPath.add(module);

        for (String requiredModule : dependencies.get(module)) {

            if (!explore(requiredModule)) {
                return false;
            }
        }

        currentPath.remove(module);
        completed.add(module);

        deploymentSequence.add(module);

        return true;
    }

    public static void generateDeploymentPlan() {

        completed.clear();
        currentPath.clear();
        deploymentSequence.clear();

        for (String module : dependencies.keySet()) {

            if (!explore(module)) {
                System.out.println("Circular dependency found!");
                return;
            }
        }

        System.out.println("Deployment Sequence: " + deploymentSequence);
    }

    public static void main(String[] args) {

        dependencies.put("Frontend", Arrays.asList("Authentication"));
        dependencies.put("Authentication", Arrays.asList("Database"));
        dependencies.put("Database", new ArrayList<>());
        dependencies.put("Notification", Arrays.asList("Database"));
        dependencies.put("Dashboard", Arrays.asList("Frontend", "Notification"));

        System.out.println("Valid Deployment Plan:");
        generateDeploymentPlan();

        dependencies.get("Database").add("Frontend");

        System.out.println("\nDeployment Plan with Circular Dependency:");
        generateDeploymentPlan();
    }
}
```

### Expected Output

```text
Valid Deployment Plan:
Deployment Sequence: [Database, Authentication, Frontend, Notification, Dashboard]

Deployment Plan with Circular Dependency:
Circular dependency found!
```

### Explanation

A Directed Graph is used to represent dependencies between microservices.

Depth First Search (DFS) is used to find a valid deployment sequence.

- `dependencies`: Stores each service and its required services.
- `completed`: Stores services that have been fully processed.
- `currentPath`: Tracks services in the current DFS recursion path.
- `deploymentSequence`: Stores the final deployment order.

**Working:**

1. Start DFS from each unprocessed service.
2. Visit all its dependencies first.
3. If a service is already in `currentPath`, a circular dependency exists.
4. If all dependencies are processed, mark the service as completed.
5. Add the service to the deployment sequence.
6. If a cycle is found, stop and report the circular dependency.

### Complexity Analysis

Let V represent the number of services and E represent the number of dependencies.

| Operation | Best Case | Average Case | Worst Case | Auxiliary Space |
|---|---|---|---|---|
| DFS Topological Sort | O(V + E) | O(V + E) | O(V + E) | O(V) |
| Cycle Detection | O(1) | O(V + E) | O(V + E) | O(V) |

Graph storage requires O(V + E) space.

### Decision Table

| Problem | Data Structure / Algorithm | Reason |
|---|---|---|
| Store service dependencies | Directed Graph | Represents dependency relationships |
| Visit dependent services | DFS | Processes dependencies first |
| Detect circular dependencies | HashSet | Tracks the current recursion path |
| Generate deployment sequence | Topological Sorting | Ensures dependencies are deployed first |