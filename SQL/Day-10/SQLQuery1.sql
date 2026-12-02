
-- =====================================================
-- PROJECT: RETAIL PRICE CHANGE AUDIT
-- DATABASE: RetailPriceAuditDB
-- =====================================================

-- DATABASE CREATION
CREATE DATABASE RetailPriceAuditDB;
GO

USE RetailPriceAuditDB;
GO


-- =====================================================
-- TASK 1: PRICE CHANGE AUDIT
-- Create tables and AFTER UPDATE trigger
-- =====================================================

CREATE TABLE ProductPrice
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2)
);
GO

CREATE TABLE PriceAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    OldPrice DECIMAL(10,2),
    NewPrice DECIMAL(10,2),
    ChangedBy VARCHAR(100),
    ChangedAt DATETIME
);
GO

-- Sample products

INSERT INTO ProductPrice
VALUES
(1, 'Laptop', 40000, 45000),
(2, 'Mobile', 10000, 12000),
(3, 'Keyboard', 500, 800),
(4, 'Mouse', 200, 350),
(5, 'Monitor', 8000, 9500);
GO

-- AFTER UPDATE TRIGGER

CREATE TRIGGER trg_PriceChangeAudit
ON ProductPrice
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO PriceAudit
    (ProductID, OldPrice, NewPrice, ChangedBy, ChangedAt)

    SELECT
        d.ProductID,
        d.SellingPrice,
        i.SellingPrice,
        ORIGINAL_LOGIN(),
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i
        ON d.ProductID = i.ProductID
    WHERE d.SellingPrice <> i.SellingPrice;
END;
GO

-- Test Task 1: Single-row update

UPDATE ProductPrice
SET SellingPrice = 47000
WHERE ProductID = 1;

-- Check audit records

SELECT * FROM PriceAudit;
GO


-- =====================================================
-- TASK 2: PRICE VALIDATION
-- Create INSTEAD OF UPDATE trigger
-- =====================================================

CREATE TABLE RejectedPriceAudit
(
    RejectionID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    OldPrice DECIMAL(10,2),
    AttemptedPrice DECIMAL(10,2),
    CostPrice DECIMAL(10,2),
    AttemptedBy VARCHAR(100),
    AttemptedAt DATETIME,
    Reason VARCHAR(200)
);
GO

CREATE TRIGGER trg_ValidatePrice
ON ProductPrice
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Log rejected price changes

    INSERT INTO RejectedPriceAudit
    (ProductID, OldPrice, AttemptedPrice, CostPrice,
     AttemptedBy, AttemptedAt, Reason)

    SELECT
        i.ProductID,
        d.SellingPrice,
        i.SellingPrice,
        i.CostPrice,
        ORIGINAL_LOGIN(),
        GETDATE(),
        'Selling price is below cost price'
    FROM inserted i
    INNER JOIN deleted d
        ON i.ProductID = d.ProductID
    WHERE i.SellingPrice < i.CostPrice;

    -- Apply only valid price changes

    UPDATE p
    SET
        p.ProductName = i.ProductName,
        p.CostPrice = i.CostPrice,
        p.SellingPrice = i.SellingPrice
    FROM ProductPrice p
    INNER JOIN inserted i
        ON p.ProductID = i.ProductID
    WHERE i.SellingPrice >= i.CostPrice;
END;
GO

-- Test Task 2: Rejected price

UPDATE ProductPrice
SET SellingPrice = 30000
WHERE ProductID = 1;

-- Check rejected attempts

SELECT * FROM RejectedPriceAudit;

-- Check actual product prices

SELECT * FROM ProductPrice;
GO


-- =====================================================
-- TASK 3: MULTI-ROW TESTING
-- Test single-row and multiple-row updates
-- =====================================================

-- Single-row valid update

UPDATE ProductPrice
SET SellingPrice = 13000
WHERE ProductID = 2;

-- Multi-row valid update

UPDATE ProductPrice
SET SellingPrice = SellingPrice + 100
WHERE ProductID IN (3, 4, 5);

-- Multi-row update with one invalid price

UPDATE ProductPrice
SET SellingPrice =
    CASE
        WHEN ProductID = 2 THEN 9000
        WHEN ProductID = 3 THEN 1000
        WHEN ProductID = 4 THEN 300
    END
WHERE ProductID IN (2, 3, 4);

-- Final product details

SELECT * FROM ProductPrice;

-- Successful price changes

SELECT * FROM PriceAudit;

-- Rejected price changes

SELECT * FROM RejectedPriceAudit;
GO


-- =====================================================
-- TASK 4: TRIGGER PITFALLS
-- Two risks and one application-level alternative
-- =====================================================

/*
RISK 1: HIDDEN LOGIC
Triggers execute automatically when a table is modified.
Developers may not know that additional operations are
happening, making debugging difficult.

RISK 2: CASCADING EFFECTS
One trigger may modify another table and activate another
trigger. This can cause unexpected operations and
performance problems.

WHEN APPLICATION CODE IS BETTER:
For complex business validation involving multiple
conditions, external API calls or user confirmation,
application code is better because it is easier to test,
debug and maintain.
*/


-- =====================================================
-- TASK 5: DYNAMIC PRICE REPORT
-- Stored procedure using sp_executesql
-- =====================================================

CREATE PROCEDURE sp_PriceReport
    @SortColumn VARCHAR(50),
    @SortDirection VARCHAR(4)
AS
BEGIN
    SET NOCOUNT ON;

    -- Allow only valid column names

    IF @SortColumn NOT IN
       ('ProductID', 'ProductName', 'CostPrice', 'SellingPrice')
    BEGIN
        PRINT 'Invalid sort column';
        RETURN;
    END;

    -- Allow only ASC or DESC

    IF UPPER(@SortDirection) NOT IN ('ASC', 'DESC')
    BEGIN
        PRINT 'Invalid sort direction';
        RETURN;
    END;

    DECLARE @SQL NVARCHAR(MAX);

    SET @SQL =
        N'SELECT ProductID, ProductName, CostPrice, SellingPrice
          FROM ProductPrice
          ORDER BY ' + QUOTENAME(@SortColumn) +
          N' ' + UPPER(@SortDirection);

    EXEC sp_executesql @SQL;
END;
GO

-- Test: Sort by selling price

EXEC sp_PriceReport
    @SortColumn = 'SellingPrice',
    @SortDirection = 'DESC';

-- Test: Sort by product name

EXEC sp_PriceReport
    @SortColumn = 'ProductName',
    @SortDirection = 'ASC';


-- SQL INJECTION TEST

-- Attempt to inject malicious SQL

EXEC sp_PriceReport
    @SortColumn = 'SellingPrice; DROP TABLE ProductPrice--',
    @SortDirection = 'ASC';

-- The procedure rejects the invalid column.
-- ProductPrice table remains safe.

SELECT * FROM ProductPrice;
GO


-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

PRINT 'PRODUCT PRICE DETAILS';
SELECT * FROM ProductPrice;

PRINT 'SUCCESSFUL PRICE CHANGES';
SELECT * FROM PriceAudit;

PRINT 'REJECTED PRICE CHANGES';
SELECT * FROM RejectedPriceAudit;

PRINT 'RETAIL PRICE AUDIT COMPLETED';
GO
