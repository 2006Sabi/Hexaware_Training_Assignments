-- Reset existing database if present and create RetailOrderDB cleanly
USE master;
GO

IF DB_ID('RetailOrderDB') IS NOT NULL
BEGIN
    ALTER DATABASE RetailOrderDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE RetailOrderDB;
END
GO

CREATE DATABASE RetailOrderDB;
GO

USE RetailOrderDB;
GO

-- Create tables and insert sample data
CREATE TABLE dbo.Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(15)
);
GO

CREATE TABLE dbo.Products
(
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CostPrice DECIMAL(10,2) NOT NULL,
    SellingPrice DECIMAL(10,2) NOT NULL,
    StockQty INT NOT NULL,
    ReorderLevel INT NOT NULL,
    SupplierName VARCHAR(100),
    CONSTRAINT CK_Products_CostPrice CHECK (CostPrice >= 0),
    CONSTRAINT CK_Products_SellingPrice CHECK (SellingPrice >= 0),
    CONSTRAINT CK_Products_StockQty CHECK (StockQty >= 0)
);
GO

CREATE TABLE dbo.Orders
(
    OrderID INT IDENTITY(1001,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    OrderStatus VARCHAR(20) NOT NULL DEFAULT 'Pending',
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID)
);
GO

CREATE TABLE dbo.OrderLine
(
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_OrderLine_Orders FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderLine_Products FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID),
    CONSTRAINT CK_OrderLine_Quantity CHECK (Quantity > 0),
    CONSTRAINT CK_OrderLine_UnitPrice CHECK (UnitPrice >= 0)
);
GO

CREATE TABLE dbo.FollowUp
(
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    FollowUpDate DATE NOT NULL,
    Remarks VARCHAR(200),
    CreatedDate DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_FollowUp_Orders FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID)
);
GO

INSERT INTO dbo.Customers (CustomerName, Email, Phone)
VALUES
('Arun', 'arun@gmail.com', '9876543210'),
('Priya', 'priya@gmail.com', '9876543211'),
('Kumar', 'kumar@gmail.com', '9876543212'),
('Divya', 'divya@gmail.com', '9876543213');
GO

INSERT INTO dbo.Products
(ProductName, CostPrice, SellingPrice, StockQty, ReorderLevel, SupplierName)
VALUES
('Laptop', 35000, 45000, 20, 5, 'Dell Supplier'),
('Mouse', 300, 500, 4, 10, 'HP Supplier'),
('Keyboard', 600, 900, 8, 10, 'Logitech Supplier'),
('Monitor', 8000, 12000, 15, 5, 'Samsung Supplier'),
('Headphones', 1000, 1800, 3, 8, 'Sony Supplier');
GO

INSERT INTO dbo.Orders (CustomerID, OrderDate, OrderStatus)
VALUES
(1, DATEADD(DAY, -5, CAST(GETDATE() AS DATE)), 'Pending'),
(2, DATEADD(DAY, -4, CAST(GETDATE() AS DATE)), 'Pending'),
(3, DATEADD(DAY, -2, CAST(GETDATE() AS DATE)), 'Completed'),
(4, CAST(GETDATE() AS DATE), 'Pending');
GO

INSERT INTO dbo.OrderLine (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1001, 1, 1, 45000),
(1001, 2, 2, 500),
(1002, 3, 1, 900),
(1003, 4, 2, 12000),
(1004, 5, 1, 1800);
GO

-- Task 1: Create vw_OrderSummary and vw_LowStock with WITH CHECK OPTION and test updatable view
CREATE OR ALTER VIEW dbo.vw_OrderSummary
AS
SELECT
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    o.OrderStatus,
    p.ProductName,
    ol.Quantity,
    ol.UnitPrice,
    ol.Quantity * ol.UnitPrice AS LineTotal
FROM dbo.Orders o
INNER JOIN dbo.Customers c
    ON o.CustomerID = c.CustomerID
INNER JOIN dbo.OrderLine ol
    ON o.OrderID = ol.OrderID
INNER JOIN dbo.Products p
    ON ol.ProductID = p.ProductID;
GO

CREATE OR ALTER VIEW dbo.vw_LowStock
AS
SELECT
    ProductID,
    ProductName,
    StockQty,
    ReorderLevel
FROM dbo.Products
WHERE StockQty <= ReorderLevel
WITH CHECK OPTION;
GO

SELECT * FROM dbo.vw_OrderSummary;
SELECT * FROM dbo.vw_LowStock;

UPDATE dbo.vw_LowStock
SET StockQty = 5
WHERE ProductID = 2;

SELECT * FROM dbo.vw_LowStock;
GO

-- Task 2: Create an indexed view for daily sales totals using SCHEMABINDING
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET ARITHABORT ON;
SET NUMERIC_ROUNDABORT OFF;
GO

CREATE VIEW dbo.vw_DailySales
WITH SCHEMABINDING
AS
SELECT
    o.OrderDate,
    COUNT_BIG(*) AS TotalOrderLines,
    SUM(ol.Quantity * ol.UnitPrice) AS DailySales
FROM dbo.Orders o
INNER JOIN dbo.OrderLine ol
    ON o.OrderID = ol.OrderID
GROUP BY o.OrderDate;
GO

CREATE UNIQUE CLUSTERED INDEX IX_vw_DailySales
ON dbo.vw_DailySales(OrderDate);
GO

SELECT * FROM dbo.vw_DailySales;
GO

-- Task 3: Create usp_PlaceOrder with transaction, stock validation, OUTPUT parameter, and TRY...CATCH
CREATE TYPE dbo.OrderItemType AS TABLE
(
    ProductID INT NOT NULL,
    Quantity INT NOT NULL
);
GO

CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
(
    @CustomerID INT,
    @Items dbo.OrderItemType READONLY,
    @OrderNumber INT OUTPUT
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @OrderNumber = NULL;

    BEGIN TRY

        BEGIN TRANSACTION;

        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.Customers
            WHERE CustomerID = @CustomerID
        )
        BEGIN
            THROW 50001, 'Invalid Customer ID.', 1;
        END

        IF NOT EXISTS (SELECT 1 FROM @Items)
        BEGIN
            THROW 50002, 'Order must contain at least one product.', 1;
        END

        IF EXISTS
        (
            SELECT 1
            FROM @Items
            WHERE Quantity <= 0
        )
        BEGIN
            THROW 50003, 'Quantity must be greater than zero.', 1;
        END

        IF EXISTS
        (
            SELECT 1
            FROM @Items i
            LEFT JOIN dbo.Products p
                ON i.ProductID = p.ProductID
            WHERE p.ProductID IS NULL
        )
        BEGIN
            THROW 50004, 'Invalid Product ID.', 1;
        END

        IF EXISTS
        (
            SELECT ProductID
            FROM @Items
            GROUP BY ProductID
            HAVING COUNT(*) > 1
        )
        BEGIN
            THROW 50005, 'Duplicate products are not allowed.', 1;
        END

        IF EXISTS
        (
            SELECT 1
            FROM @Items i
            INNER JOIN dbo.Products p WITH (UPDLOCK, HOLDLOCK)
                ON i.ProductID = p.ProductID
            WHERE p.StockQty < i.Quantity
        )
        BEGIN
            THROW 50006, 'Insufficient stock.', 1;
        END

        INSERT INTO dbo.Orders
        (CustomerID, OrderDate, OrderStatus)
        VALUES
        (@CustomerID, CAST(GETDATE() AS DATE), 'Pending');

        SET @OrderNumber = CONVERT(INT, SCOPE_IDENTITY());

        INSERT INTO dbo.OrderLine
        (OrderID, ProductID, Quantity, UnitPrice)
        SELECT
            @OrderNumber,
            i.ProductID,
            i.Quantity,
            p.SellingPrice
        FROM @Items i
        INNER JOIN dbo.Products p
            ON i.ProductID = p.ProductID;

        UPDATE p
        SET p.StockQty = p.StockQty - i.Quantity
        FROM dbo.Products p
        INNER JOIN @Items i
            ON p.ProductID = i.ProductID;

        COMMIT TRANSACTION;

        PRINT 'Order placed successfully.';

    END TRY

    BEGIN CATCH

        IF XACT_STATE() <> 0
        BEGIN
            ROLLBACK TRANSACTION;
        END

        SET @OrderNumber = NULL;

        PRINT ERROR_MESSAGE();

        THROW;

    END CATCH
END;
GO

DECLARE @NewItems dbo.OrderItemType;

INSERT INTO @NewItems (ProductID, Quantity)
VALUES
(1, 2),
(2, 1);

DECLARE @NewOrderNumber INT;

EXEC dbo.usp_PlaceOrder
    @CustomerID = 1,
    @Items = @NewItems,
    @OrderNumber = @NewOrderNumber OUTPUT;

SELECT @NewOrderNumber AS GeneratedOrderNumber;

SELECT *
FROM dbo.Orders
WHERE OrderID = @NewOrderNumber;

SELECT *
FROM dbo.OrderLine
WHERE OrderID = @NewOrderNumber;

SELECT * FROM dbo.Products;
GO

-- Task 4: Create scalar function fn_OrderTotalWithTax and inline table-valued function fn_CustomerOrders
CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax
(
    @OrderID INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN

    DECLARE @Total DECIMAL(18,2);

    SELECT
        @Total = COALESCE(SUM(Quantity * UnitPrice), 0) * 1.10
    FROM dbo.OrderLine
    WHERE OrderID = @OrderID;

    RETURN @Total;

END;
GO

SELECT
    OrderID,
    dbo.fn_OrderTotalWithTax(OrderID) AS TotalWithTax
FROM dbo.Orders;
GO

CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        o.OrderID,
        o.CustomerID,
        o.OrderDate,
        o.OrderStatus,
        SUM(ol.Quantity * ol.UnitPrice) AS SubTotal,
        SUM(ol.Quantity * ol.UnitPrice) * 0.10 AS TaxAmount,
        SUM(ol.Quantity * ol.UnitPrice) * 1.10 AS TotalWithTax
    FROM dbo.Orders o
    INNER JOIN dbo.OrderLine ol
        ON o.OrderID = ol.OrderID
    WHERE o.CustomerID = @CustomerID
    GROUP BY
        o.OrderID,
        o.CustomerID,
        o.OrderDate,
        o.OrderStatus
);
GO

SELECT *
FROM dbo.fn_CustomerOrders(1);
GO

-- Task 5: Create FAST_FORWARD cursor for pending order follow-ups and rewrite as set-based query
DECLARE @CurrentOrderID INT;

DECLARE OrderFollowUpCursor CURSOR FAST_FORWARD
FOR
SELECT OrderID
FROM dbo.Orders
WHERE OrderStatus = 'Pending'
AND OrderDate < DATEADD(DAY, -3, CAST(GETDATE() AS DATE));

OPEN OrderFollowUpCursor;

FETCH NEXT FROM OrderFollowUpCursor
INTO @CurrentOrderID;

WHILE @@FETCH_STATUS = 0
BEGIN

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.FollowUp
        WHERE OrderID = @CurrentOrderID
    )
    BEGIN

        INSERT INTO dbo.FollowUp
        (OrderID, FollowUpDate, Remarks)
        VALUES
        (
            @CurrentOrderID,
            CAST(GETDATE() AS DATE),
            'Follow-up required for pending order.'
        );

    END

    FETCH NEXT FROM OrderFollowUpCursor
    INTO @CurrentOrderID;

END

CLOSE OrderFollowUpCursor;
DEALLOCATE OrderFollowUpCursor;

SELECT * FROM dbo.FollowUp;
GO

DELETE FROM dbo.FollowUp
WHERE Remarks = 'Follow-up required for pending order.'
AND OrderID IN
(
    SELECT OrderID
    FROM dbo.Orders
    WHERE OrderStatus = 'Pending'
    AND OrderDate < DATEADD(DAY, -3, CAST(GETDATE() AS DATE))
);
GO

INSERT INTO dbo.FollowUp
(OrderID, FollowUpDate, Remarks)
SELECT
    o.OrderID,
    CAST(GETDATE() AS DATE),
    'Follow-up required for pending order.'
FROM dbo.Orders o
WHERE o.OrderStatus = 'Pending'
AND o.OrderDate < DATEADD(DAY, -3, CAST(GETDATE() AS DATE))
AND NOT EXISTS
(
    SELECT 1
    FROM dbo.FollowUp f
    WHERE f.OrderID = o.OrderID
);
GO

-- Final verification of all tables, views, and functions
SELECT * FROM dbo.FollowUp;

SELECT * FROM dbo.Customers;
SELECT * FROM dbo.Products;
SELECT * FROM dbo.Orders;
SELECT * FROM dbo.OrderLine;

SELECT * FROM dbo.vw_OrderSummary;
SELECT * FROM dbo.vw_LowStock;
SELECT * FROM dbo.vw_DailySales;

SELECT
    OrderID,
    dbo.fn_OrderTotalWithTax(OrderID) AS TotalWithTax
FROM dbo.Orders;

SELECT * FROM dbo.fn_CustomerOrders(1);
GO