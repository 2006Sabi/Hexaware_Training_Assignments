USE retail;
GO

IF OBJECT_ID('dbo.SupplierFeed', 'U') IS NOT NULL DROP TABLE dbo.SupplierFeed;
GO

CREATE TABLE SupplierFeed (
    FeedID        INT IDENTITY(1,1) PRIMARY KEY,
    SKU           VARCHAR(50)   NOT NULL,
    WarehouseName NVARCHAR(100) NOT NULL,
    ReceivedQty   INT           NOT NULL CHECK (ReceivedQty >= 0),
    ReorderLevel  INT           NOT NULL DEFAULT (10)
);
GO

INSERT INTO SupplierFeed (SKU, WarehouseName, ReceivedQty, ReorderLevel) VALUES
('SKU-1001', 'WH-North-01', 50,  30),
('SKU-1002', 'WH-South-01', 20,  15),
('SKU-1003', 'WH-West-01',  15,  12),
('SKU-1001', 'WH-South-01', 75,  25),
('SKU-1004', 'WH-North-01', 300, 50);
GO

IF OBJECT_ID('dbo.StockSyncAudit', 'U') IS NOT NULL DROP TABLE dbo.StockSyncAudit;
GO

CREATE TABLE StockSyncAudit (
    AuditID       INT IDENTITY(1,1) PRIMARY KEY,
    SyncAction    VARCHAR(10) NOT NULL,
    StockID       INT         NOT NULL,
    ProductID     INT         NOT NULL,
    WarehouseID   INT         NOT NULL,
    OldQuantity   INT         NULL,
    NewQuantity   INT         NOT NULL,
    NewReorderLvl INT         NOT NULL,
    SyncedAt      DATETIME2   NOT NULL DEFAULT SYSDATETIME()
);
GO

MERGE INTO dbo.Stock AS Target
USING (
    SELECT 
        p.ProductID,
        w.WarehouseID,
        sf.ReceivedQty,
        sf.ReorderLevel
    FROM dbo.SupplierFeed sf
    INNER JOIN dbo.Products p   ON sf.SKU = p.SKU
    INNER JOIN dbo.Warehouses w ON sf.WarehouseName = w.WarehouseName
) AS Source
ON (Target.ProductID = Source.ProductID AND Target.WarehouseID = Source.WarehouseID)

WHEN MATCHED THEN
    UPDATE SET 
        Target.Quantity     = Target.Quantity + Source.ReceivedQty,
        Target.ReorderLevel = Source.ReorderLevel,
        Target.LastUpdated  = SYSDATETIME()

WHEN NOT MATCHED BY TARGET THEN
    INSERT (ProductID, WarehouseID, Quantity, ReorderLevel, LastUpdated)
    VALUES (Source.ProductID, Source.WarehouseID, Source.ReceivedQty, Source.ReorderLevel, SYSDATETIME())

OUTPUT 
    $action               AS SyncAction,
    inserted.StockID      AS StockID,
    inserted.ProductID    AS ProductID,
    inserted.WarehouseID  AS WarehouseID,
    deleted.Quantity      AS OldQuantity,
    inserted.Quantity     AS NewQuantity,
    inserted.ReorderLevel AS NewReorderLvl
INTO dbo.StockSyncAudit (SyncAction, StockID, ProductID, WarehouseID, OldQuantity, NewQuantity, NewReorderLvl);
GO

SELECT 
    a.SyncAction,
    p.SKU,
    p.ProductName,
    w.WarehouseName,
    a.OldQuantity,
    a.NewQuantity,
    a.NewReorderLvl,
    a.SyncedAt
FROM dbo.StockSyncAudit a
INNER JOIN dbo.Products p   ON a.ProductID = p.ProductID
INNER JOIN dbo.Warehouses w ON a.WarehouseID = w.WarehouseID
ORDER BY a.AuditID;
GO