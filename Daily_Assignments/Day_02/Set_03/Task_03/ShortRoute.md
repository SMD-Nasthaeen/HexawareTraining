# Task 3 – Logistics Network Using Graph

## Java Code

```java
package com.hexaware;

import java.util.ArrayList;
import java.util.LinkedList;
import java.util.Queue;

public class HubNetwork {

    static String[] locations = {
        "Coimbatore", "Chennai", "Bangalore",
        "Hyderabad", "Mumbai", "Kochi",
        "Pune", "Delhi", "Kolkata", "Mysore"
    };

    static ArrayList<Integer>[] connections = new ArrayList[10];

    public static void createNetwork() {

        for (int i = 0; i < connections.length; i++) {
            connections[i] = new ArrayList<>();
        }
    }

    public static void connectHubs(int from, int to) {

        connections[from].add(to);
        connections[to].add(from);
    }

    public static void findShortestRoute(int source, int destination) {

        boolean[] visited = new boolean[10];
        int[] previous = new int[10];

        for (int i = 0; i < previous.length; i++) {
            previous[i] = -1;
        }

        Queue<Integer> pending = new LinkedList<>();

        visited[source] = true;
        pending.add(source);

        while (!pending.isEmpty()) {

            int current = pending.poll();

            if (current == destination) {
                break;
            }

            for (int next : connections[current]) {

                if (!visited[next]) {
                    visited[next] = true;
                    previous[next] = current;
                    pending.add(next);
                }
            }
        }

        if (!visited[destination]) {
            System.out.println("No route found between the hubs.");
            return;
        }

        ArrayList<Integer> route = new ArrayList<>();

        int position = destination;

        while (position != -1) {
            route.add(0, position);
            position = previous[position];
        }

        System.out.println("Shortest Delivery Route:");

        for (int i = 0; i < route.size(); i++) {

            System.out.print(locations[route.get(i)]);

            if (i < route.size() - 1) {
                System.out.print(" -> ");
            }
        }

        System.out.println("\nNumber of Hops: " + (route.size() - 1));
    }

    public static void exploreNetwork(int current, boolean[] visited) {

        visited[current] = true;

        System.out.print(locations[current] + " ");

        for (int next : connections[current]) {

            if (!visited[next]) {
                exploreNetwork(next, visited);
            }
        }
    }

    public static void main(String[] args) {

        createNetwork();

        connectHubs(0, 1);
        connectHubs(0, 2);
        connectHubs(0, 5);
        connectHubs(1, 3);
        connectHubs(2, 3);
        connectHubs(2, 9);
        connectHubs(3, 4);
        connectHubs(4, 6);
        connectHubs(4, 7);
        connectHubs(6, 7);
        connectHubs(7, 8);

        System.out.println("===== DELIVERY HUB NETWORK =====");

        System.out.println("\nConnected Hubs:");

        for (int i = 0; i < connections.length; i++) {

            System.out.print(locations[i] + " : ");

            for (int next : connections[i]) {
                System.out.print(locations[next] + " ");
            }

            System.out.println();
        }

        System.out.println("\n===== BREADTH FIRST SEARCH =====");

        System.out.println("Starting Hub: Coimbatore");
        System.out.println("Target Hub: Delhi");

        findShortestRoute(0, 7);

        System.out.println("\n===== DEPTH FIRST SEARCH =====");

        System.out.println("Starting Hub: Coimbatore");
        System.out.println("Reachable Locations:");

        boolean[] visited = new boolean[10];

        exploreNetwork(0, visited);

        System.out.println();
    }
}
```

## Sample Output

```text
===== DELIVERY HUB NETWORK =====

Connected Hubs:
Coimbatore : Chennai Bangalore Kochi
Chennai : Coimbatore Hyderabad
Bangalore : Coimbatore Hyderabad Mysore
Hyderabad : Chennai Bangalore Mumbai
Mumbai : Hyderabad Pune Delhi
Kochi : Coimbatore
Pune : Mumbai Delhi
Delhi : Mumbai Pune Kolkata
Kolkata : Delhi
Mysore : Bangalore

===== BREADTH FIRST SEARCH =====
Starting Hub: Coimbatore
Target Hub: Delhi
Shortest Delivery Route:
Coimbatore -> Chennai -> Hyderabad -> Mumbai -> Delhi
Number of Hops: 4

===== DEPTH FIRST SEARCH =====
Starting Hub: Coimbatore
Reachable Locations:
Coimbatore Chennai Hyderabad Bangalore Mysore Mumbai Pune Delhi Kolkata Kochi
```

## Explanation

A Graph is a data structure used to represent connections between different locations.

In this program:
- Each logistics hub represents a vertex.
- Each direct route between two hubs represents an edge.

### 1. Adjacency List

An ArrayList is used to store the connected hubs for each location.

The `createNetwork()` method initializes the lists, and `connectHubs()` adds connections between two hubs.

Since the connections are bidirectional, an edge is added to both locations.

### 2. Breadth First Search (BFS)

The `findShortestRoute()` method uses BFS to find the shortest route between two hubs.

- A Queue stores the hubs waiting to be visited.
- A visited array prevents visiting the same hub repeatedly.
- A previous array stores the parent of each visited hub.
- The route is reconstructed using the previous array.

BFS finds the route with the minimum number of hops in an unweighted graph.

### 3. Depth First Search (DFS)

The `exploreNetwork()` method uses recursion to explore connected hubs.

It visits one connected location deeply before returning to explore other locations.

This helps identify all hubs reachable from the central depot.

## Time and Space Complexity

Let:
- V = Number of hubs (vertices).
- E = Number of direct routes (edges).

| Operation | Time Complexity |
|---|---|
| Building Adjacency List | O(V + E) |
| BFS | O(V + E) |
| DFS | O(V + E) |

| Space Usage | Complexity |
|---|---|
| Adjacency List | O(V + E) |
| BFS Auxiliary Space | O(V) |
| DFS Auxiliary Space | O(V) |

The adjacency list stores all vertices and edges. BFS and DFS use additional space for visited information, queues, or recursion.