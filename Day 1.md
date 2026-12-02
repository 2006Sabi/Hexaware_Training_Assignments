# RETAIL ORDER DESK
## Data Structures and Algorithms – Set 1

## PROJECT OVERVIEW

The Retail Order Desk is designed to manage approximately 50,000 online orders per day. It demonstrates the application of different data structures and algorithms to improve order retrieval, dispatch prioritization, duplicate detection, order editing, and refund processing.

### Business Requirements

- Retrieve customer orders quickly.
- Rank orders based on their amount.
- Identify duplicate order submissions.
- Support undo operations and dispatch queues.
- Calculate the minimum number of notes or coins for refunds.

---

# TASK 1 – LINEAR SEARCH AND BINARY SEARCH

## Objective

Load order details from `orders.csv` containing Order ID, Customer ID, Amount, and Created At. Implement Linear Search and Binary Search to retrieve an order using its ID.

Benchmark both algorithms using 50,000 records.

## Algorithm 1: Linear Search

**Description:**

Linear Search checks each order sequentially until the required Order ID is found.

### Pseudocode

```text
ALGORITHM LinearSearch(Orders, TargetID)

BEGIN
    FOR each Order in Orders DO
        IF Order.OrderID = TargetID THEN
            RETURN Order
        END IF
    END FOR

    RETURN NOT FOUND
END
```

## Algorithm 2: Binary Search

**Description:**

Binary Search repeatedly divides the sorted order list into two halves and searches the required half.

**Condition:** Orders must be sorted by Order ID before performing Binary Search.

### Pseudocode

```text
ALGORITHM BinarySearch(Orders, TargetID)

BEGIN
    Low = 0
    High = Length(Orders) - 1

    WHILE Low <= High DO

        Mid = (Low + High) DIV 2

        IF Orders[Mid].OrderID = TargetID THEN
            RETURN Orders[Mid]

        ELSE IF Orders[Mid].OrderID < TargetID THEN
            Low = Mid + 1

        ELSE
            High = Mid - 1
        END IF

    END WHILE

    RETURN NOT FOUND
END
```

## Sample Input

```text
Total Orders = 50000
Target Order ID = 50000
```

## Sample Output

```text
LINEAR SEARCH

Order ID: 50000
Customer ID: C50000
Order Found Successfully

BINARY SEARCH

Order ID: 50000
Customer ID: C50000
Order Found Successfully
```

## Benchmarking Procedure

```text
BEGIN

    LOAD 50000 ORDERS FROM CSV FILE

    START TIMER
    PERFORM LINEAR SEARCH
    STOP TIMER
    DISPLAY LINEAR SEARCH TIME

    SORT ORDERS BY ORDER ID

    START TIMER
    PERFORM BINARY SEARCH
    STOP TIMER
    DISPLAY BINARY SEARCH TIME

END
```

## Complexity Analysis

**Linear Search:**
- Best Case: O(1)
- Average Case: O(n)
- Worst Case: O(n)
- Space Complexity: O(1)

**Binary Search:**
- Best Case: O(1)
- Average Case: O(log n)
- Worst Case: O(log n)
- Space Complexity: O(1)

## Comparison and Conclusion

Linear Search checks records one by one and does not require sorted data. Binary Search eliminates half of the remaining search space in every iteration.

Binary Search is more efficient for retrieving orders from large sorted datasets. Therefore, it is preferred for searching through large retail order records.

---

# TASK 2 – SORTING ALGORITHMS

## Objective

Implement one O(n²) sorting algorithm and one O(n log n) sorting algorithm to arrange orders by amount in descending order.

Compare both algorithms with the built-in sorting method using 10,000 records.

## Algorithm 1: Bubble Sort

**Description:**

Bubble Sort compares adjacent elements and swaps them when they are in the wrong order. It repeatedly performs passes until the list is sorted.

### Pseudocode

```text
ALGORITHM BubbleSort(Orders)

BEGIN
    N = Length(Orders)

    FOR I = 0 TO N - 2 DO

        FOR J = 0 TO N - I - 2 DO

            IF Orders[J].Amount < Orders[J+1].Amount THEN

                TEMP = Orders[J]
                Orders[J] = Orders[J+1]
                Orders[J+1] = TEMP

            END IF

        END FOR

    END FOR

    RETURN Orders
END
```

## Algorithm 2: Merge Sort

**Description:**

Merge Sort divides the list into smaller sublists, sorts them recursively, and merges them in descending order.

### Pseudocode

```text
ALGORITHM MergeSort(Orders)

BEGIN
    IF Length(Orders) <= 1 THEN
        RETURN Orders
    END IF

    MID = Length(Orders) DIV 2

    LEFT = First half of Orders
    RIGHT = Second half of Orders

    LEFT = MergeSort(LEFT)
    RIGHT = MergeSort(RIGHT)

    RETURN Merge(LEFT, RIGHT)
END
```

### Merge Procedure

```text
ALGORITHM Merge(LEFT, RIGHT)

BEGIN
    CREATE EMPTY RESULT

    WHILE LEFT and RIGHT are not empty DO

        IF LEFT[0].Amount >= RIGHT[0].Amount THEN
            ADD LEFT[0] TO RESULT
            REMOVE LEFT[0]

        ELSE
            ADD RIGHT[0] TO RESULT
            REMOVE RIGHT[0]

        END IF

    END WHILE

    ADD remaining elements of LEFT to RESULT
    ADD remaining elements of RIGHT to RESULT

    RETURN RESULT
END
```

## First Three Passes of Bubble Sort

### Initial Input

```text
500, 200, 800, 300, 600
```

### Pass 1

```text
500, 200, 800, 300, 600
500, 800, 200, 300, 600
500, 800, 300, 200, 600
500, 800, 300, 600, 200

Result: 500, 800, 300, 600, 200
```

### Pass 2

```text
800, 500, 300, 600, 200
800, 500, 600, 300, 200
800, 600, 500, 300, 200

Result: 800, 600, 500, 300, 200
```

### Pass 3

```text
800, 600, 500, 300, 200

Result: 800, 600, 500, 300, 200
```

## Built-in Sorting Comparison

Use the programming language's built-in sorting function to arrange the same 10,000 records in descending order.

### Benchmarking Procedure

```text
BEGIN

    CREATE THREE COPIES OF THE SAME 10000 ORDERS

    START TIMER
    APPLY BUBBLE SORT
    STOP TIMER
    DISPLAY BUBBLE SORT TIME

    START TIMER
    APPLY MERGE SORT
    STOP TIMER
    DISPLAY MERGE SORT TIME

    START TIMER
    APPLY BUILT-IN SORT
    STOP TIMER
    DISPLAY BUILT-IN SORT TIME

    DISPLAY SORTED ORDERS

END
```

## Sample Output

```text
SORTING RESULTS

Total Records: 10000

Bubble Sort: Measured Time
Merge Sort: Measured Time
Built-in Sort: Measured Time

TOP 5 ORDERS

Order 1005 - Amount: 4500
Order 1003 - Amount: 3500
Order 1001 - Amount: 2500
Order 1004 - Amount: 2000
Order 1002 - Amount: 1500
```

## Complexity Analysis

**Bubble Sort:**
- Best Case: O(n²) for the basic implementation.
- Average Case: O(n²).
- Worst Case: O(n²).
- Space Complexity: O(1).

**Merge Sort:**
- Best Case: O(n log n).
- Average Case: O(n log n).
- Worst Case: O(n log n).
- Space Complexity: O(n).

**Built-in Sort:**
- Worst Case: O(n log n) for typical modern comparison-sort implementations.
- Space Complexity: Implementation-dependent.

## Comparison and Conclusion

Bubble Sort requires more comparisons and swaps, making it inefficient for large datasets. Merge Sort performs better because of its O(n log n) time complexity. Built-in sorting is optimized and suitable for practical applications.

Therefore, Merge Sort and built-in sorting are preferred for ranking large numbers of retail orders.

---

# TASK 3 – DUPLICATE ORDER DETECTION USING HASHING

## Objective

Detect duplicate orders based on the following conditions:

- Same Customer ID.
- Same Order Amount.
- Same order creation minute.

Use a HashSet to store unique order combinations.

## Description

A hash-based structure allows quick insertion and searching. Before adding a new order, check whether the same customer, amount, and minute combination already exists.

## Pseudocode

```text
ALGORITHM DetectDuplicates(Orders)

BEGIN

    CREATE EMPTY HASHSET

    FOR each Order in Orders DO

        EXTRACT CustomerID
        EXTRACT Amount
        EXTRACT Year, Month, Day, Hour and Minute

        CREATE KEY using:
            CustomerID + Amount + Date and Time up to Minute

        IF KEY EXISTS in HASHSET THEN

            DISPLAY "Duplicate Order Found"
            DISPLAY Order.OrderID

        ELSE

            ADD KEY to HASHSET

        END IF

    END FOR

    DISPLAY "Duplicate Detection Completed"

END
```

## Sample Input

```text
Order ID: 1001
Customer ID: C101
Amount: 2500
Created At: 10:15:20

Order ID: 1002
Customer ID: C102
Amount: 1500
Created At: 10:16:10

Order ID: 1003
Customer ID: C101
Amount: 2500
Created At: 10:15:45

Order ID: 1004
Customer ID: C103
Amount: 3500
Created At: 10:17:05

Order ID: 1005
Customer ID: C101
Amount: 2500
Created At: 10:18:10
```

## Sample Output

```text
DUPLICATE ORDER DETECTION

Duplicate Order Found:

Order ID: 1003
Customer ID: C101
Amount: 2500

Duplicate Detection Completed
```

## Complexity Analysis

- HashSet Insertion: O(1) average.
- HashSet Search: O(1) average.
- Complete Duplicate Detection: O(n) average.
- Space Complexity: O(n).

## Conclusion

HashSet provides efficient duplicate detection by storing unique combinations of Customer ID, Amount, and Order Creation Minute. It reduces unnecessary comparisons and helps prevent duplicate order processing.

---

# TASK 4 – STACK AND QUEUE IMPLEMENTATION

## Objective

Implement a custom Stack for undoing the last order edit and a custom Queue for managing the warehouse dispatch line. Compare them with built-in Stack and Queue structures.

## PART A: CUSTOM STACK

### Description

Stack follows the LIFO (Last In, First Out) principle.

The latest order edit is removed first when an undo operation is performed.

### Pseudocode

```text
DATA STRUCTURE CustomStack

BEGIN

    CREATE EMPTY STACK

    OPERATION PUSH(Item)
        ADD Item to TOP of STACK
    END

    OPERATION POP()
        IF STACK is EMPTY THEN
            DISPLAY "Stack Underflow"
        ELSE
            REMOVE and RETURN TOP ITEM
        END IF
    END

    OPERATION PEEK()
        IF STACK is EMPTY THEN
            DISPLAY "Stack is Empty"
        ELSE
            RETURN TOP ITEM
        END IF
    END

END
```

### Sample Input

```text
Push: Order 1001 Edited
Push: Order 1002 Edited
Push: Order 1003 Edited

Perform Undo
```

### Sample Output

```text
STACK OPERATIONS

Order 1001 Edited
Order 1002 Edited
Order 1003 Edited

Undo Operation:
Order 1003 Edited

Last Edit Successfully Undone
```

## PART B: CUSTOM QUEUE

### Description

Queue follows the FIFO (First In, First Out) principle.

The first order added to the dispatch line is processed first.

### Pseudocode

```text
DATA STRUCTURE CustomQueue

BEGIN

    CREATE EMPTY QUEUE

    OPERATION ENQUEUE(Item)
        ADD Item to REAR of QUEUE
    END

    OPERATION DEQUEUE()
        IF QUEUE is EMPTY THEN
            DISPLAY "Queue Underflow"
        ELSE
            REMOVE and RETURN FRONT ITEM
        END IF
    END

    OPERATION PEEK()
        IF QUEUE is EMPTY THEN
            DISPLAY "Queue is Empty"
        ELSE
            RETURN FRONT ITEM
        END IF
    END

END
```

### Sample Input

```text
Enqueue: Order 1001
Enqueue: Order 1002
Enqueue: Order 1003

Perform Dispatch
```

### Sample Output

```text
DISPATCH QUEUE

Order 1001
Order 1002
Order 1003

Dispatching Order: 1001
Dispatching Order: 1002
Dispatching Order: 1003

All Orders Dispatched
```

## PART C: BUILT-IN STACK AND QUEUE

### Description

Use the programming language's built-in Stack and Queue collections instead of custom implementations.

### Pseudocode

```text
BEGIN

    CREATE BUILT-IN STACK

    PUSH Order 1001
    PUSH Order 1002
    PUSH Order 1003

    POP STACK
    DISPLAY "Undo Last Edit"

    CREATE BUILT-IN QUEUE

    ENQUEUE Order 1001
    ENQUEUE Order 1002
    ENQUEUE Order 1003

    DEQUEUE QUEUE
    DISPLAY "Dispatch First Order"

END
```

## Complexity Analysis

**Custom Stack:**
- Push: O(1) amortized.
- Pop: O(1).
- Peek: O(1).
- Space Complexity: O(n).

**Built-in Stack:**
- Push: O(1) amortized.
- Pop: O(1).
- Peek: O(1).
- Space Complexity: O(n).

**Custom Queue (List-based implementation):**
- Enqueue: O(1) amortized.
- Dequeue: O(n).
- Peek: O(1).
- Space Complexity: O(n).

**Built-in Queue:**
- Enqueue: O(1) amortized.
- Dequeue: O(1) amortized.
- Peek: O(1).
- Space Complexity: O(n).

## Comparison and Conclusion

Stack is suitable for undo operations because it follows LIFO. Queue is suitable for warehouse dispatch because it follows FIFO.

Built-in collections provide optimized and reliable implementations compared with basic custom implementations.

---

# TASK 5 – GREEDY ALGORITHM AND DYNAMIC PROGRAMMING

## Objective

Calculate the minimum number of notes or coins required for a refund amount using a Greedy Algorithm. Demonstrate a denomination set where Greedy fails and solve the same problem using Dynamic Programming.

## PART A: GREEDY ALGORITHM

### Description

Greedy selects the largest denomination possible at each step until the refund amount becomes zero.

### Pseudocode

```text
ALGORITHM GreedyChange(Amount, Denominations)

BEGIN

    SORT Denominations in DESCENDING ORDER

    COUNT = 0

    FOR each Coin in Denominations DO

        WHILE Amount >= Coin DO

            Amount = Amount - Coin
            COUNT = COUNT + 1

            DISPLAY Coin

        END WHILE

    END FOR

    IF Amount > 0 THEN
        DISPLAY "Exact Change Not Possible"
    ELSE
        DISPLAY "Minimum Coins:", COUNT
    END IF

END
```

### Sample Input

```text
Refund Amount = 93

Denominations = 50, 20, 10, 5, 2, 1
```

### Sample Output

```text
GREEDY ALGORITHM

Coins Selected:
50 + 20 + 20 + 2 + 1

Total Coins = 5
```

## PART B: GREEDY FAILURE EXAMPLE

Consider the following denomination set:

```text
Denominations = 1, 3, 4
Refund Amount = 6
```

### Greedy Approach

```text
Select 4
Remaining Amount = 2

Select 1
Remaining Amount = 1

Select 1
Remaining Amount = 0

Total Coins = 3
```

### Optimal Solution

```text
3 + 3 = 6

Total Coins = 2
```

**Result:** Greedy fails because it does not always produce the minimum number of coins.

## PART C: DYNAMIC PROGRAMMING

### Description

Dynamic Programming solves the coin change problem by calculating the minimum number of coins needed for every amount from zero to the target amount.

### Pseudocode

```text
ALGORITHM DPChange(Amount, Coins)

BEGIN

    CREATE ARRAY DP[0...Amount]

    SET ALL DP VALUES TO INFINITY

    DP[0] = 0

    FOR I = 1 TO Amount DO

        FOR each Coin in Coins DO

            IF Coin <= I THEN

                DP[I] = MIN(
                    DP[I],
                    1 + DP[I - Coin]
                )

            END IF

        END FOR

    END FOR

    IF DP[Amount] = INFINITY THEN

        DISPLAY "Exact Change Not Possible"

    ELSE

        DISPLAY "Minimum Coins:", DP[Amount]

    END IF

END
```

### Sample Input

```text
Amount = 6
Coins = 1, 3, 4
```

### Sample Output

```text
DYNAMIC PROGRAMMING

Coins Used:
3 + 3

Minimum Coins = 2
```

## Complexity Analysis

**Greedy Algorithm:**
- Time Complexity: O(k log k + n), including denomination sorting.
- Space Complexity: O(1) auxiliary space.

**Dynamic Programming:**
- Time Complexity: O(n × k).
- Space Complexity: O(n).

Where:
- n = Refund amount.
- k = Number of denominations.

