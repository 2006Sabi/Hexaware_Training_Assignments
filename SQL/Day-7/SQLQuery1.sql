CREATE DATABASE LogisticsShipmentAnalysisDB;
  
/* 1. HUBS TABLE */

CREATE TABLE Hubs
(
    HubID INT IDENTITY(1,1) PRIMARY KEY,
    HubName VARCHAR(100) NOT NULL,
    City VARCHAR(100) NOT NULL,
    Region VARCHAR(50) NOT NULL
);


/* 2. CARRIERS TABLE */

CREATE TABLE Carriers
(
    CarrierID INT IDENTITY(1,1) PRIMARY KEY,
    CarrierName VARCHAR(100) NOT NULL,
    ServiceType VARCHAR(50)
);


/* 3. CUSTOMERS TABLE */

CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(15)
);


/* 4. EMPLOYEES TABLE */

CREATE TABLE Employees
(
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    JobTitle VARCHAR(50),
    HubID INT,
    SupervisorID INT NULL,

    FOREIGN KEY (HubID) REFERENCES Hubs(HubID),

    FOREIGN KEY (SupervisorID)
        REFERENCES Employees(EmployeeID)
);


/* 5. SHIPMENTS TABLE */

CREATE TABLE Shipments
(
    ShipmentID INT IDENTITY(1,1) PRIMARY KEY,
    TrackingNumber VARCHAR(30) UNIQUE NOT NULL,
    CustomerID INT NOT NULL,
    CarrierID INT NULL,
    OriginHubID INT NOT NULL,
    DestinationHubID INT NOT NULL,
    BookedDate DATE NOT NULL,
    ScheduledDeliveryDate DATE NOT NULL,
    DeliveredDate DATE NULL,
    ShipmentStatus VARCHAR(30),
    WeightKg DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    FOREIGN KEY (CarrierID)
        REFERENCES Carriers(CarrierID),

    FOREIGN KEY (OriginHubID)
        REFERENCES Hubs(HubID),

    FOREIGN KEY (DestinationHubID)
        REFERENCES Hubs(HubID)
);


/* 6. DELIVERY EVENTS TABLE */

CREATE TABLE DeliveryEvents
(
    EventID INT IDENTITY(1,1) PRIMARY KEY,
    ShipmentID INT NOT NULL,
    HubID INT NULL,
    EventTime DATETIME2 NOT NULL,
    EventType VARCHAR(50) NOT NULL,
    EventDescription VARCHAR(200),

    FOREIGN KEY (ShipmentID)
        REFERENCES Shipments(ShipmentID),

    FOREIGN KEY (HubID)
        REFERENCES Hubs(HubID)
);


/* 7. HUB ROUTES TABLE */

CREATE TABLE HubRoutes
(
    RouteID INT IDENTITY(1,1) PRIMARY KEY,
    FromHubID INT NOT NULL,
    ToHubID INT NOT NULL,
    DistanceKm DECIMAL(10,2),

    FOREIGN KEY (FromHubID)
        REFERENCES Hubs(HubID),

    FOREIGN KEY (ToHubID)
        REFERENCES Hubs(HubID),

    UNIQUE (FromHubID, ToHubID)
);
GO

--   PART 4: DATA INSERTION

/* INSERT HUBS */

INSERT INTO Hubs (HubName, City, Region)
VALUES
('Central Depot', 'Chennai', 'South'),
('Coimbatore Hub', 'Coimbatore', 'South'),
('Bangalore Hub', 'Bangalore', 'South'),
('Hyderabad Hub', 'Hyderabad', 'South'),
('Mumbai Hub', 'Mumbai', 'West'),
('Delhi Hub', 'Delhi', 'North'),
('Pune Hub', 'Pune', 'West');


/* INSERT CARRIERS */

INSERT INTO Carriers (CarrierName, ServiceType)
VALUES
('BlueDart', 'Express'),
('DTDC', 'Standard'),
('Delhivery', 'Express'),
('India Post', 'Economy');


/* INSERT CUSTOMERS */

INSERT INTO Customers (CustomerName, Email, Phone)
VALUES
('Arun Kumar', 'arun@gmail.com', '9876543210'),
('Priya Sharma', 'priya@gmail.com', '9876543211'),
('Karthik Raj', 'karthik@gmail.com', '9876543212'),
('Divya R', 'divya@gmail.com', '9876543213'),
('Rahul Verma', 'rahul@gmail.com', '9876543214'),
('Sneha M', 'sneha@gmail.com', '9876543215'),
('Vijay Kumar', 'vijay@gmail.com', '9876543216'),
('Meena S', 'meena@gmail.com', '9876543217'),
('Ajay Kumar', 'ajay@gmail.com', '9876543218'),
('Nithya R', 'nithya@gmail.com', '9876543219');


/* INSERT EMPLOYEES */

INSERT INTO Employees
(EmployeeName, JobTitle, HubID, SupervisorID)
VALUES
('Ramesh', 'Hub Manager', 1, NULL),
('Suresh', 'Operations Manager', 2, NULL),
('Anitha', 'Supervisor', 1, 1),
('Bala', 'Delivery Executive', 1, 3),
('Kavitha', 'Delivery Executive', 2, 2),
('Manoj', 'Supervisor', 3, NULL),
('Deepa', 'Delivery Executive', 3, 6),
('Arun', 'Delivery Executive', 1, 3);


/* INSERT SHIPMENTS */

INSERT INTO Shipments
(
    TrackingNumber,
    CustomerID,
    CarrierID,
    OriginHubID,
    DestinationHubID,
    BookedDate,
    ScheduledDeliveryDate,
    DeliveredDate,
    ShipmentStatus,
    WeightKg
)
VALUES

('TRK1001', 1, 1, 1, 2,
 '2025-05-01', '2025-05-03', '2025-05-03',
 'Delivered', 5.50),

('TRK1002', 2, 2, 1, 3,
 '2025-05-02', '2025-05-04', '2025-05-08',
 'Delivered', 8.20),

('TRK1003', 3, 1, 2, 4,
 '2025-05-03', '2025-05-06', '2025-05-10',
 'Delivered', 3.50),

('TRK1004', 4, 3, 1, 5,
 '2025-05-05', '2025-05-08', '2025-05-08',
 'Delivered', 6.00),

('TRK1005', 5, 2, 3, 6,
 '2025-05-10', '2025-05-13', '2025-05-19',
 'Delivered', 10.00),

('TRK1006', 6, 3, 2, 3,
 '2025-05-15', '2025-05-18', '2025-05-18',
 'Delivered', 2.50),

('TRK1007', 7, 1, 1, 4,
 '2025-06-01', '2025-06-04', '2025-06-09',
 'Delivered', 7.50),

('TRK1008', 8, 2, 2, 5,
 '2025-06-02', '2025-06-05', '2025-06-06',
 'Delivered', 4.50),

('TRK1009', 9, 3, 3, 7,
 '2025-06-05', '2025-06-08', '2025-06-12',
 'Delivered', 9.00),

('TRK1010', 10, 1, 1, 6,
 '2025-06-08', '2025-06-11', '2025-06-11',
 'Delivered', 5.00),

('TRK1011', 1, 2, 4, 2,
 '2025-06-12', '2025-06-15', NULL,
 'In Transit', 3.00),

('TRK1012', 2, NULL, 1, 3,
 '2025-06-15', '2025-06-18', NULL,
 'Pending', 4.00);


/* INSERT DELIVERY EVENTS */

INSERT INTO DeliveryEvents
(ShipmentID, HubID, EventTime, EventType, EventDescription)
VALUES

(1, 1, '2025-05-01 09:00', 'Booked', 'Shipment booked'),
(1, 2, '2025-05-03 14:00', 'Delivered', 'Delivered successfully'),

(2, 1, '2025-05-02 10:00', 'Booked', 'Shipment booked'),
(2, 3, '2025-05-08 16:00', 'Delivered', 'Delivery delayed'),

(3, 2, '2025-05-03 11:00', 'Picked Up', 'Shipment picked up'),
(3, 4, '2025-05-10 12:00', 'Delivered', 'Delivered successfully'),

(4, 1, '2025-05-05 08:00', 'Booked', 'Shipment booked'),
(4, 5, '2025-05-08 15:00', 'Delivered', 'Delivered successfully'),

(5, 3, '2025-05-10 09:00', 'Booked', 'Shipment booked'),
(5, 6, '2025-05-19 17:00', 'Delivered', 'Delivery delayed'),

(6, 2, '2025-05-15 10:00', 'Booked', 'Shipment booked'),
(6, 3, '2025-05-18 14:00', 'Delivered', 'Delivered successfully'),

(7, 1, '2025-06-01 08:00', 'Booked', 'Shipment booked'),
(7, 4, '2025-06-09 18:00', 'Delivered', 'Delivery delayed'),

(8, 2, '2025-06-02 09:00', 'Booked', 'Shipment booked'),
(8, 5, '2025-06-06 14:00', 'Delivered', 'Delivered successfully'),

(9, 3, '2025-06-05 10:00', 'Booked', 'Shipment booked'),
(9, 7, '2025-06-12 16:00', 'Delivered', 'Delivery delayed'),

(10, 1, '2025-06-08 08:00', 'Booked', 'Shipment booked'),
(10, 6, '2025-06-11 15:00', 'Delivered', 'Delivered successfully'),

(11, 4, '2025-06-12 10:00', 'Picked Up', 'Shipment picked up'),
(11, 2, '2025-06-14 12:00', 'In Transit', 'Arrived at transit hub');


/* INSERT HUB ROUTES */

INSERT INTO HubRoutes
(FromHubID, ToHubID, DistanceKm)
VALUES
(1, 2, 500),
(1, 3, 350),
(2, 4, 400),
(3, 5, 850),
(4, 6, 630),
(5, 7, 150),
(2, 3, 220);

--   PART 5: VERIFY TABLE DATA

SELECT * FROM Hubs;
SELECT * FROM Carriers;
SELECT * FROM Customers;
SELECT * FROM Employees;
SELECT * FROM Shipments;
SELECT * FROM DeliveryEvents;
SELECT * FROM HubRoutes;

--   TASK 1: TEN BUSINESS QUESTIONS USING JOINS

/* QUESTION 1:
   Find shipments delayed by more than two days
   with carrier names.
   JOIN TYPE: INNER JOIN
*/

SELECT
    s.ShipmentID,
    s.TrackingNumber,
    c.CarrierName,
    s.ScheduledDeliveryDate,
    s.DeliveredDate,
    DATEDIFF(DAY, s.ScheduledDeliveryDate,
             s.DeliveredDate) AS DelayDays
FROM Shipments s
INNER JOIN Carriers c
    ON s.CarrierID = c.CarrierID
WHERE s.DeliveredDate IS NOT NULL
  AND DATEDIFF(DAY, s.ScheduledDeliveryDate,
               s.DeliveredDate) > 2;


/* QUESTION 2:
   Find hubs that have no outbound shipments.
   JOIN TYPE: LEFT JOIN
*/

SELECT
    h.HubID,
    h.HubName,
    h.City
FROM Hubs h
LEFT JOIN Shipments s
    ON h.HubID = s.OriginHubID
WHERE s.ShipmentID IS NULL;


/* QUESTION 3:
   Display employees and their supervisors.
   JOIN TYPE: SELF JOIN
*/

SELECT
    e.EmployeeName AS Employee,
    e.JobTitle,
    sup.EmployeeName AS Supervisor
FROM Employees e
LEFT JOIN Employees sup
    ON e.SupervisorID = sup.EmployeeID;


/* QUESTION 4:
   Display shipment details with customer names.
   JOIN TYPE: INNER JOIN
*/

SELECT
    s.ShipmentID,
    s.TrackingNumber,
    c.CustomerName,
    s.ShipmentStatus
FROM Shipments s
INNER JOIN Customers c
    ON s.CustomerID = c.CustomerID;


/* QUESTION 5:
   Display all carriers and their shipments,
   including carriers without shipments and
   shipments without an assigned carrier.
   JOIN TYPE: FULL OUTER JOIN
*/

SELECT
    c.CarrierName,
    s.TrackingNumber,
    s.ShipmentStatus
FROM Carriers c
FULL OUTER JOIN Shipments s
    ON c.CarrierID = s.CarrierID;


/* QUESTION 6:
   Display shipments that do not have delivery events.
   JOIN TYPE: LEFT JOIN
*/

SELECT
    s.ShipmentID,
    s.TrackingNumber,
    s.ShipmentStatus
FROM Shipments s
LEFT JOIN DeliveryEvents d
    ON s.ShipmentID = d.ShipmentID
WHERE d.EventID IS NULL;


/* QUESTION 7:
   Display all hubs and their outbound shipment counts,
   including hubs with zero outbound shipments.
   JOIN TYPE: LEFT JOIN
*/

SELECT
    h.HubName,
    COUNT(s.ShipmentID) AS TotalOutboundShipments
FROM Hubs h
LEFT JOIN Shipments s
    ON h.HubID = s.OriginHubID
GROUP BY h.HubID, h.HubName;


/* QUESTION 8:
   Display shipment origin and destination hub names.
   JOIN TYPE: TWO INNER JOINS
*/

SELECT
    s.TrackingNumber,
    origin.HubName AS OriginHub,
    destination.HubName AS DestinationHub
FROM Shipments s
INNER JOIN Hubs origin
    ON s.OriginHubID = origin.HubID
INNER JOIN Hubs destination
    ON s.DestinationHubID = destination.HubID;


/* QUESTION 9:
   Display delivery events with shipment and hub details.
   JOIN TYPE: INNER JOIN
*/

SELECT
    s.TrackingNumber,
    d.EventType,
    d.EventTime,
    h.HubName
FROM DeliveryEvents d
INNER JOIN Shipments s
    ON d.ShipmentID = s.ShipmentID
LEFT JOIN Hubs h
    ON d.HubID = h.HubID;


/* QUESTION 10:
   Display all customers and their shipment details,
   including customers who have no shipments.
   JOIN TYPE: LEFT JOIN
*/

SELECT
    c.CustomerName,
    s.TrackingNumber,
    s.ShipmentStatus
FROM Customers c
LEFT JOIN Shipments s
    ON c.CustomerID = s.CustomerID;

GO


/* =========================================================
   TASK 2: EXISTS, ANY AND ALL
   FIND CARRIERS WHOSE AVERAGE DELAY IS ABOVE
   THE OVERALL AVERAGE DELAY.
   ========================================================= */


/* QUERY 1: EXISTS WITH CORRELATED SUBQUERY */

SELECT
    c.CarrierID,
    c.CarrierName
FROM Carriers c
WHERE EXISTS
(
    SELECT 1
    FROM Shipments s
    WHERE s.CarrierID = c.CarrierID
      AND s.DeliveredDate IS NOT NULL
    GROUP BY s.CarrierID
    HAVING AVG(
        CAST(
            DATEDIFF(DAY, s.ScheduledDeliveryDate,
                     s.DeliveredDate) AS DECIMAL(10,2)
        )
    )
    >
    (
        SELECT AVG(
            CAST(
                DATEDIFF(DAY, ScheduledDeliveryDate,
                         DeliveredDate) AS DECIMAL(10,2)
            )
        )
        FROM Shipments
        WHERE DeliveredDate IS NOT NULL
    )
);


/* QUERY 2: ANY WITH CORRELATED SUBQUERY */

SELECT
    c.CarrierID,
    c.CarrierName
FROM Carriers c
WHERE
(
    SELECT AVG(
        CAST(
            DATEDIFF(DAY, s.ScheduledDeliveryDate,
                     s.DeliveredDate) AS DECIMAL(10,2)
        )
    )
    FROM Shipments s
    WHERE s.CarrierID = c.CarrierID
      AND s.DeliveredDate IS NOT NULL
)
>
ANY
(
    SELECT AVG(
        CAST(
            DATEDIFF(DAY, ScheduledDeliveryDate,
                     DeliveredDate) AS DECIMAL(10,2)
        )
    )
    FROM Shipments
    WHERE DeliveredDate IS NOT NULL
);


/* QUERY 3: ALL WITH CORRELATED SUBQUERY */

SELECT
    c.CarrierID,
    c.CarrierName
FROM Carriers c
WHERE
(
    SELECT AVG(
        CAST(
            DATEDIFF(DAY, s.ScheduledDeliveryDate,
                     s.DeliveredDate) AS DECIMAL(10,2)
        )
    )
    FROM Shipments s
    WHERE s.CarrierID = c.CarrierID
      AND s.DeliveredDate IS NOT NULL
)
>
ALL
(
    SELECT AVG(
        CAST(
            DATEDIFF(DAY, ScheduledDeliveryDate,
                     DeliveredDate) AS DECIMAL(10,2)
        )
    )
    FROM Shipments
    WHERE DeliveredDate IS NOT NULL
);

GO


/* =========================================================
   TASK 3: UNION, INTERSECT AND EXCEPT
   COMPARE HUBS SERVED IN MAY AND JUNE 2025.

   A HUB IS CONSIDERED SERVED IF IT IS AN ORIGIN
   OR DESTINATION OF A SHIPMENT.
   ========================================================= */


/* QUERY 1: UNION
   Displays hubs served in either month.
*/

SELECT h.HubID, h.HubName
FROM Hubs h
WHERE h.HubID IN
(
    SELECT OriginHubID
    FROM Shipments
    WHERE BookedDate >= '2025-05-01'
      AND BookedDate < '2025-06-01'

    UNION

    SELECT DestinationHubID
    FROM Shipments
    WHERE BookedDate >= '2025-05-01'
      AND BookedDate < '2025-06-01'
)

UNION

SELECT h.HubID, h.HubName
FROM Hubs h
WHERE h.HubID IN
(
    SELECT OriginHubID
    FROM Shipments
    WHERE BookedDate >= '2025-06-01'
      AND BookedDate < '2025-07-01'

    UNION

    SELECT DestinationHubID
    FROM Shipments
    WHERE BookedDate >= '2025-06-01'
      AND BookedDate < '2025-07-01'
);


/* QUERY 2: INTERSECT
   Displays hubs served in BOTH May and June.
*/

SELECT HubID, HubName
FROM
(
    SELECT h.HubID, h.HubName
    FROM Hubs h
    WHERE h.HubID IN
    (
        SELECT OriginHubID
        FROM Shipments
        WHERE BookedDate >= '2025-05-01'
          AND BookedDate < '2025-06-01'

        UNION

        SELECT DestinationHubID
        FROM Shipments
        WHERE BookedDate >= '2025-05-01'
          AND BookedDate < '2025-06-01'
    )
) MayHubs

INTERSECT

SELECT h.HubID, h.HubName
FROM Hubs h
WHERE h.HubID IN
(
    SELECT OriginHubID
    FROM Shipments
    WHERE BookedDate >= '2025-06-01'
      AND BookedDate < '2025-07-01'

    UNION

    SELECT DestinationHubID
    FROM Shipments
    WHERE BookedDate >= '2025-06-01'
      AND BookedDate < '2025-07-01'
);


/* QUERY 3: EXCEPT
   Displays hubs served in May but NOT in June.
*/

SELECT h.HubID, h.HubName
FROM Hubs h
WHERE h.HubID IN
(
    SELECT OriginHubID
    FROM Shipments
    WHERE BookedDate >= '2025-05-01'
      AND BookedDate < '2025-06-01'

    UNION

    SELECT DestinationHubID
    FROM Shipments
    WHERE BookedDate >= '2025-05-01'
      AND BookedDate < '2025-06-01'
)

EXCEPT

SELECT h.HubID, h.HubName
FROM Hubs h
WHERE h.HubID IN
(
    SELECT OriginHubID
    FROM Shipments
    WHERE BookedDate >= '2025-06-01'
      AND BookedDate < '2025-07-01'

    UNION

    SELECT DestinationHubID
    FROM Shipments
    WHERE BookedDate >= '2025-06-01'
      AND BookedDate < '2025-07-01'
);

GO


/* =========================================================
   TASK 4: RANK, DENSE_RANK AND NTILE
   RANK CARRIERS BY AVERAGE DELIVERY DELAY
   WITHIN EACH REGION.
   LOWER AVERAGE DELAY = BETTER PERFORMANCE.
   ========================================================= */

WITH CarrierPerformance AS
(
    SELECT
        h.Region,
        c.CarrierID,
        c.CarrierName,

        COUNT(s.ShipmentID) AS TotalShipments,

        AVG(
            CAST(
                DATEDIFF(DAY, s.ScheduledDeliveryDate,
                         s.DeliveredDate) AS DECIMAL(10,2)
            )
        ) AS AverageDelay

    FROM Shipments s

    INNER JOIN Carriers c
        ON s.CarrierID = c.CarrierID

    INNER JOIN Hubs h
        ON s.DestinationHubID = h.HubID

    WHERE s.DeliveredDate IS NOT NULL

    GROUP BY
        h.Region,
        c.CarrierID,
        c.CarrierName
)

SELECT
    Region,
    CarrierName,
    TotalShipments,
    AverageDelay,

    RANK() OVER
    (
        PARTITION BY Region
        ORDER BY AverageDelay ASC
    ) AS CarrierRank,

    DENSE_RANK() OVER
    (
        PARTITION BY Region
        ORDER BY AverageDelay ASC
    ) AS DenseCarrierRank,

    NTILE(3) OVER
    (
        PARTITION BY Region
        ORDER BY AverageDelay ASC
    ) AS PerformanceGroup

FROM CarrierPerformance

ORDER BY Region, CarrierRank;

GO


/* =========================================================
   TASK 5: RECURSIVE CTE
   FIND THE FULL HUB-TO-HUB ROUTE CHAIN
   STARTING FROM CENTRAL DEPOT.
   ========================================================= */

WITH RouteHierarchy AS
(
    /* ANCHOR MEMBER */

    SELECT
        h.HubID,
        h.HubName,
        CAST(NULL AS INT) AS PreviousHubID,
        CAST(0 AS INT) AS RouteLevel,

        CAST(
            '/' + CAST(h.HubID AS VARCHAR(10)) + '/'
            AS VARCHAR(MAX)
        ) AS RoutePath

    FROM Hubs h
    WHERE h.HubName = 'Central Depot'


    UNION ALL


    /* RECURSIVE MEMBER */

    SELECT
        destination.HubID,
        destination.HubName,
        r.FromHubID AS PreviousHubID,
        rh.RouteLevel + 1,

        CAST(
            rh.RoutePath
            + CAST(destination.HubID AS VARCHAR(10))
            + '/'
            AS VARCHAR(MAX)
        ) AS RoutePath

    FROM RouteHierarchy rh

    INNER JOIN HubRoutes r
        ON rh.HubID = r.FromHubID

    INNER JOIN Hubs destination
        ON r.ToHubID = destination.HubID

    /* PREVENT VISITING THE SAME HUB AGAIN */

    WHERE CHARINDEX(
        '/' + CAST(destination.HubID AS VARCHAR(10)) + '/',
        rh.RoutePath
    ) = 0
)

SELECT
    HubID,
    HubName,
    PreviousHubID,
    RouteLevel,
    RoutePath
FROM RouteHierarchy
ORDER BY RouteLevel, HubID

OPTION (MAXRECURSION 100);

GO


/* =========================================================
   THREE EARLIER QUERIES REWRITTEN USING CTEs
   ========================================================= */


/* CTE 1: DELAYED SHIPMENTS WITH CARRIER NAMES */

WITH DelayedShipments AS
(
    SELECT
        ShipmentID,
        TrackingNumber,
        CarrierID,
        ScheduledDeliveryDate,
        DeliveredDate,

        DATEDIFF(
            DAY,
            ScheduledDeliveryDate,
            DeliveredDate
        ) AS DelayDays

    FROM Shipments

    WHERE DeliveredDate IS NOT NULL
)

SELECT
    d.TrackingNumber,
    c.CarrierName,
    d.DelayDays

FROM DelayedShipments d

INNER JOIN Carriers c
    ON d.CarrierID = c.CarrierID

WHERE d.DelayDays > 2;


/* CTE 2: HUBS WITHOUT OUTBOUND SHIPMENTS */

WITH OutboundHubCounts AS
(
    SELECT
        OriginHubID,
        COUNT(*) AS ShipmentCount

    FROM Shipments

    GROUP BY OriginHubID
)

SELECT
    h.HubID,
    h.HubName,
    COALESCE(o.ShipmentCount, 0) AS OutboundShipments

FROM Hubs h

LEFT JOIN OutboundHubCounts o
    ON h.HubID = o.OriginHubID

WHERE o.OriginHubID IS NULL;


/* CTE 3: EMPLOYEE AND SUPERVISOR DETAILS */

WITH EmployeeDetails AS
(
    SELECT
        EmployeeID,
        EmployeeName,
        JobTitle,
        SupervisorID

    FROM Employees
)

SELECT
    e.EmployeeName AS Employee,
    e.JobTitle,
    s.EmployeeName AS Supervisor

FROM EmployeeDetails e

LEFT JOIN EmployeeDetails s
    ON e.SupervisorID = s.EmployeeID;

GO


/* =========================================================
   END OF LOGISTICS SHIPMENT ANALYSIS
   ========================================================= */
