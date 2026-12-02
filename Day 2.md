# E-COMMERCE CATALOGUE AND TRAFFIC ANALYSIS

## PROJECT OVERVIEW

The E-Commerce Catalogue and Traffic Analysis system is designed to improve product category browsing, SKU searching, microservice deployment, traffic analysis, and gift-card order matching.

This project demonstrates the practical application of Binary Search Trees, Hash Tables, Graphs, Sliding Window, and Two Pointer techniques.

### Business Requirements

- Organize product categories for faster searching.
- Perform instant SKU look-ups.
- Manage microservice deployment dependencies.
- Identify the busiest continuous three-hour traffic window.
- Find pairs of order values matching a gift-card amount.

---

# TASK 1 – BINARY SEARCH TREE

## Objective

Build a Binary Search Tree (BST) containing 15 sample product categories. Implement insertion and searching operations and display inorder, preorder, and postorder traversals.

## Description

A Binary Search Tree is a hierarchical data structure in which each node contains a value.

- The left child contains a smaller value than the parent.
- The right child contains a greater value than the parent.
- Each category is inserted according to its alphabetical order.

## Sample Input

```text
Product Categories:

Electronics
Clothing
Books
Furniture
Footwear
Groceries
Mobiles
Laptops
Accessories
Home Appliances
Sports
Beauty
Toys
Jewellery
Kitchen
```

## Pseudocode – BST Insertion

```text
ALGORITHM Insert(ROOT, CATEGORY)

BEGIN

    IF ROOT = NULL THEN
        CREATE NEW NODE WITH CATEGORY
        RETURN NEW NODE
    END IF

    IF CATEGORY < ROOT.DATA THEN

        ROOT.LEFT = Insert(ROOT.LEFT, CATEGORY)

    ELSE IF CATEGORY > ROOT.DATA THEN

        ROOT.RIGHT = Insert(ROOT.RIGHT, CATEGORY)

    END IF

    RETURN ROOT

END
```

## Pseudocode – BST Searching

```text
ALGORITHM Search(ROOT, TARGET)

BEGIN

    IF ROOT = NULL THEN
        RETURN NOT FOUND
    END IF

    IF ROOT.DATA = TARGET THEN
        RETURN FOUND
    END IF

    IF TARGET < ROOT.DATA THEN

        RETURN Search(ROOT.LEFT, TARGET)

    ELSE

        RETURN Search(ROOT.RIGHT, TARGET)

    END IF

END
```

## Pseudocode – Inorder Traversal

```text
ALGORITHM Inorder(ROOT)

BEGIN

    IF ROOT != NULL THEN

        Inorder(ROOT.LEFT)

        DISPLAY ROOT.DATA

        Inorder(ROOT.RIGHT)

    END IF

END
```

## Pseudocode – Preorder Traversal

```text
ALGORITHM Preorder(ROOT)

BEGIN

    IF ROOT != NULL THEN

        DISPLAY ROOT.DATA

        Preorder(ROOT.LEFT)

        Preorder(ROOT.RIGHT)

    END IF

END
```

## Pseudocode – Postorder Traversal

```text
ALGORITHM Postorder(ROOT)

BEGIN

    IF ROOT != NULL THEN

        Postorder(ROOT.LEFT)

        Postorder(ROOT.RIGHT)

        DISPLAY ROOT.DATA

    END IF

END
```

## Sample Output

```text
BINARY SEARCH TREE

15 Categories Inserted Successfully

Search Category: Mobiles
Result: Category Found

Search Category: Medicines
Result: Category Not Found
```

### Inorder Traversal

```text
Accessories
Beauty
Books
Clothing
Electronics
Footwear
Furniture
Groceries
Home Appliances
Jewellery
Kitchen
Laptops
Mobiles
Sports
Toys
```

### Preorder Traversal

```text
Electronics
Clothing
Books
Accessories
Beauty
Footwear
Furniture
Groceries
Home Appliances
Kitchen
Jewellery
Mobiles
Laptops
Sports
Toys
```

### Postorder Traversal

```text
Beauty
Accessories
Books
Furniture
Home Appliances
Groceries
Footwear
Kitchen
Jewellery
Laptops
Toys
Sports
Mobiles
Clothing
Electronics
```

## Complexity Analysis

**Insertion:**

- Average Time Complexity: O(log n).
- Worst Case Time Complexity: O(n).

**Searching:**

- Average Time Complexity: O(log n).
- Worst Case Time Complexity: O(n).

**Tree Traversal:**

- Time Complexity: O(n).
- Space Complexity: O(h), where h is the height of the tree due to recursion.

---

# TASK 2 – HASH TABLE WITH CHAINING

## Objective

Implement a small Hash Table using chaining to perform SKU look-ups. Demonstrate a collision and compare it with the built-in Hash Map by measuring the look-up time for 100,000 SKUs.

## Description

A Hash Table stores data using a hash function that converts a key into an array index.

When two or more SKU values generate the same index, a collision occurs.

Chaining handles collisions by storing multiple elements at the same index using a linked list.

## Sample Input

```text
SKU101 - Laptop
SKU102 - Mobile
SKU103 - Headphones
SKU104 - Keyboard
SKU105 - Mouse
```

## Pseudocode – Hash Function

```text
ALGORITHM HashFunction(SKU, TABLE_SIZE)

BEGIN

    INDEX = HASH(SKU) MOD TABLE_SIZE

    RETURN INDEX

END
```

## Pseudocode – Insertion Using Chaining

```text
ALGORITHM Insert(HASH_TABLE, SKU, PRODUCT)

BEGIN

    INDEX = HashFunction(SKU)

    IF INDEX is EMPTY THEN

        CREATE NEW LINKED LIST

    END IF

    ADD SKU AND PRODUCT TO LINKED LIST AT INDEX

END
```

## Pseudocode – Searching

```text
ALGORITHM Search(HASH_TABLE, TARGET_SKU)

BEGIN

    INDEX = HashFunction(TARGET_SKU)

    FOR each ELEMENT in LINKED LIST at INDEX DO

        IF ELEMENT.SKU = TARGET_SKU THEN

            RETURN ELEMENT.PRODUCT

        END IF

    END FOR

    RETURN NOT FOUND

END
```

## Collision Demonstration

Consider a hash table with a table size of 5 and a simple hash function based on the sum of the digits in the SKU number modulo 5.

```text
SKU101 = (1 + 0 + 1) MOD 5 = 2
SKU104 = (1 + 0 + 4) MOD 5 = 0
SKU106 = (1 + 0 + 6) MOD 5 = 2
```

SKU101 and SKU106 generate the same index.

Therefore, a collision occurs at index 2.

### Collision Output

```text
HASH TABLE

Index 0: SKU104
Index 1: EMPTY
Index 2: SKU101 -> SKU106
Index 3: EMPTY
Index 4: EMPTY

Collision Detected at Index 2
Chaining Applied Successfully
```

## Built-in Hash Map

A built-in Hash Map uses a key-value structure to store SKU numbers and product details.

It automatically handles collisions internally.

### Pseudocode

```text
BEGIN

    CREATE BUILT-IN HASH MAP

    FOR each PRODUCT DO

        STORE PRODUCT using SKU as KEY

    END FOR

    SEARCH TARGET SKU

    IF KEY EXISTS THEN

        DISPLAY PRODUCT DETAILS

    ELSE

        DISPLAY "SKU NOT FOUND"

    END IF

END
```

## Benchmarking Procedure

Generate 100,000 unique SKUs and store them in both the custom Hash Table and built-in Hash Map.

```text
BEGIN

    GENERATE 100000 UNIQUE SKUS

    INSERT ALL SKUS INTO CUSTOM HASH TABLE

    INSERT ALL SKUS INTO BUILT-IN HASH MAP

    START TIMER

    SEARCH TARGET SKU IN CUSTOM HASH TABLE

    STOP TIMER

    DISPLAY CUSTOM HASH TABLE SEARCH TIME

    START TIMER

    SEARCH TARGET SKU IN BUILT-IN HASH MAP

    STOP TIMER

    DISPLAY BUILT-IN HASH MAP SEARCH TIME

END
```

## Sample Output

```text
HASH TABLE PERFORMANCE

Total SKUs: 100000

Custom Hash Table:
SKU Found Successfully
Lookup Time: Measured Time

Built-in Hash Map:
SKU Found Successfully
Lookup Time: Measured Time

Collision Handling: Successful
```

## Complexity Analysis

**Custom Hash Table with Chaining:**

- Average Insertion: O(1).
- Average Searching: O(1).
- Worst Case Searching: O(n).
- Space Complexity: O(n + m), where m is the table size.

**Built-in Hash Map:**

- Average Searching: O(1).
- Worst Case Searching: O(n) in general.
- Space Complexity: O(n).

---

# TASK 3 – GRAPH AND MICROSERVICE DEPENDENCIES

## Objective

Model microservice deployment dependencies using a Graph. Produce a valid deployment order using BFS or DFS and detect circular dependencies.

## Description

A Graph consists of vertices and edges.

In this scenario:

- Each microservice is represented as a vertex.
- Each dependency is represented as a directed edge.
- An edge A → B means service A must be deployed before service B.

The given dependencies are:

```text
Cart → Pricing
Pricing → Inventory
```

Additional services are included to demonstrate a complete deployment order.

## Sample Graph

```text
Cart → Pricing → Inventory
                  ↓
               Database

Payment → Notification
```

The graph represents the following deployment dependencies:

```text
Cart depends on Pricing.
Pricing depends on Inventory.
Inventory depends on Database.
Payment depends on Notification.
```

## Pseudocode – Graph Creation

```text
ALGORITHM CreateGraph()

BEGIN

    CREATE EMPTY GRAPH

    ADD VERTICES:
        Cart
        Pricing
        Inventory
        Database
        Payment
        Notification

    ADD DIRECTED EDGES:

        Cart → Pricing
        Pricing → Inventory
        Inventory → Database
        Payment → Notification

    RETURN GRAPH

END
```

## Pseudocode – BFS-Based Topological Sorting

```text
ALGORITHM BFS_TopologicalSort(GRAPH)

BEGIN

    CALCULATE INDEGREE OF EACH VERTEX

    CREATE EMPTY QUEUE

    FOR each VERTEX DO

        IF INDEGREE = 0 THEN
            ENQUEUE VERTEX
        END IF

    END FOR

    CREATE EMPTY RESULT

    WHILE QUEUE is NOT EMPTY DO

        CURRENT = DEQUEUE

        ADD CURRENT TO RESULT

        FOR each NEIGHBOR of CURRENT DO

            DECREASE INDEGREE of NEIGHBOR BY 1

            IF INDEGREE of NEIGHBOR = 0 THEN

                ENQUEUE NEIGHBOR

            END IF

        END FOR

    END WHILE

    IF LENGTH(RESULT) != NUMBER OF VERTICES THEN

        DISPLAY "Circular Dependency Detected"

    ELSE

        DISPLAY RESULT

    END IF

END
```

## Pseudocode – DFS Traversal

```text
ALGORITHM DFS(VERTEX)

BEGIN

    MARK VERTEX AS VISITED

    DISPLAY VERTEX

    FOR each NEIGHBOR of VERTEX DO

        IF NEIGHBOR is NOT VISITED THEN

            DFS(NEIGHBOR)

        END IF

    END FOR

END
```

DFS traversal alone does not guarantee a deployment order. For deployment, use DFS-based topological sorting by recording each vertex after visiting all its dependencies and then reversing the finishing order.

## Circular Dependency Detection

A circular dependency occurs when a service depends directly or indirectly on itself.

Example:

```text
Cart → Pricing
Pricing → Inventory
Inventory → Cart
```

This creates a cycle.

### Pseudocode

```text
ALGORITHM DetectCycle(GRAPH)

BEGIN

    MARK all VERTICES as UNVISITED

    FOR each VERTEX DO

        IF VERTEX is UNVISITED THEN

            IF DFS detects a BACK EDGE THEN

                DISPLAY "Circular Dependency Detected"

                RETURN TRUE

            END IF

        END IF

    END FOR

    DISPLAY "No Circular Dependency"

    RETURN FALSE

END
```

For directed graphs, DFS cycle detection uses three states: unvisited, currently visiting, and completely visited. An edge to a currently visiting vertex indicates a cycle.

## Sample Output

```text
MICROSERVICE DEPLOYMENT

Services:
Cart
Pricing
Inventory
Database
Payment
Notification

Valid Deployment Order:

Database
Inventory
Pricing
Cart
Notification
Payment

Deployment Order Generated Successfully.
```

### Circular Dependency Output

```text
Circular Dependency Test:

Cart → Pricing
Pricing → Inventory
Inventory → Cart

Result:
Circular Dependency Detected

Deployment Cannot Proceed.
```

## Complexity Analysis

**Graph Representation:**

- Space Complexity: O(V + E).

**BFS Topological Sorting:**

- Time Complexity: O(V + E).
- Space Complexity: O(V).

**DFS Traversal and Cycle Detection:**

- Time Complexity: O(V + E).
- Space Complexity: O(V).

Where:

- V = Number of vertices.
- E = Number of edges.

---

# TASK 4 – SLIDING WINDOW

## Objective

Given the number of requests received per minute for 24 hours, identify the busiest continuous three-hour window.

## Description

The Sliding Window technique calculates the sum of requests within a fixed-size window.

Since three hours contain 180 minutes, the algorithm considers 180 consecutive values at a time.

Instead of calculating the sum from the beginning for every window, it removes the outgoing value and adds the incoming value.

## Sample Input

For demonstration, consider hourly request counts for 24 hours.

```text
Hour 1  = 1000
Hour 2  = 1200
Hour 3  = 1500
Hour 4  = 1800
Hour 5  = 2200
Hour 6  = 2500
Hour 7  = 3000
Hour 8  = 3500
Hour 9  = 4000
Hour 10 = 4500
Hour 11 = 5000
Hour 12 = 4800
Hour 13 = 4200
Hour 14 = 3900
Hour 15 = 3500
Hour 16 = 3200
Hour 17 = 2800
Hour 18 = 2500
Hour 19 = 2200
Hour 20 = 2000
Hour 21 = 1800
Hour 22 = 1500
Hour 23 = 1200
Hour 24 = 1000
```

## Pseudocode

```text
ALGORITHM SlidingWindow(Requests, K)

BEGIN

    WINDOW_SUM = 0

    FOR I = 0 TO K - 1 DO

        WINDOW_SUM = WINDOW_SUM + Requests[I]

    END FOR

    MAX_SUM = WINDOW_SUM

    BEST_START = 0

    FOR I = K TO LENGTH(Requests) - 1 DO

        WINDOW_SUM = WINDOW_SUM
                     - Requests[I - K]
                     + Requests[I]

        IF WINDOW_SUM > MAX_SUM THEN

            MAX_SUM = WINDOW_SUM

            BEST_START = I - K + 1

        END IF

    END FOR

    DISPLAY BEST_START

    DISPLAY MAX_SUM

END
```

## Sample Output

```text
SLIDING WINDOW ANALYSIS

Total Duration: 24 Hours

Window Size: 3 Hours

Busiest Window:
Hour 10 to Hour 12

Total Requests:
14300

Peak Traffic Identified Successfully.
```

## Complexity Analysis

- Time Complexity: O(n).
- Space Complexity: O(1).

Where:

- n = Number of time intervals.
- K = Window size.

For the actual requirement, use 1,440 minute-level values and K = 180. The hourly example above is only a simplified demonstration.

## Conclusion

Sliding Window efficiently identifies the busiest continuous time period without recalculating every window from scratch. It helps e-commerce platforms identify peak traffic and plan infrastructure capacity.

---

# TASK 5 – TWO POINTER TECHNIQUE

## Objective

Given a sorted list of order values, find all pairs whose sum equals a specified gift-card value.

## Description

The Two Pointer technique uses two indexes:

- Left Pointer starts at the beginning.
- Right Pointer starts at the end.

If the sum is smaller than the target, move the left pointer forward.

If the sum is greater than the target, move the right pointer backward.

If the sum equals the target, record the pair and move both pointers inward.

## Sample Input

```text
Order Values:

10, 20, 30, 40, 50, 60, 70, 80

Gift Card Value = 90
```

## Pseudocode

```text
ALGORITHM TwoPointer(Values, TARGET)

BEGIN

    LEFT = 0

    RIGHT = LENGTH(Values) - 1

    WHILE LEFT < RIGHT DO

        SUM = Values[LEFT] + Values[RIGHT]

        IF SUM = TARGET THEN

            DISPLAY Values[LEFT], Values[RIGHT]

            LEFT = LEFT + 1

            RIGHT = RIGHT - 1

        ELSE IF SUM < TARGET THEN

            LEFT = LEFT + 1

        ELSE

            RIGHT = RIGHT - 1

        END IF

    END WHILE

END
```

## Sample Output

```text
TWO POINTER TECHNIQUE

Gift Card Value: 90

Matching Pairs:

10 + 80 = 90
20 + 70 = 90
30 + 60 = 90
40 + 50 = 90

All Matching Pairs Found Successfully.
```

## Complexity Analysis

- Time Complexity: O(n).
- Auxiliary Space Complexity: O(1), excluding the output list.
