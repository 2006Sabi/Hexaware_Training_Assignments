CREATE DATABASE retail;

USE retail;

CREATE TABLE Categories (
    CategoryID   INT IDENTITY(1,1) NOT NULL,
    CategoryName NVARCHAR(100)     NOT NULL,
    CONSTRAINT PK_Categories PRIMARY KEY (CategoryID),
    CONSTRAINT UQ_Categories_Name UNIQUE (CategoryName)
);
CREATE TABLE Suppliers (
    SupplierID    INT IDENTITY(1,1) NOT NULL,
    SupplierName  NVARCHAR(150)     NOT NULL,
    SupplierPhone VARCHAR(20)       NOT NULL,
    CONSTRAINT PK_Suppliers PRIMARY KEY (SupplierID),
    CONSTRAINT UQ_Suppliers_Name UNIQUE (SupplierName)
);
CREATE TABLE Warehouses (
    WarehouseID   INT IDENTITY(1,1) NOT NULL,
    WarehouseName NVARCHAR(100)     NOT NULL,
    LocationCity  NVARCHAR(100)     NOT NULL CONSTRAINT DF_Warehouses_City DEFAULT ('Unassigned'),
    CONSTRAINT PK_Warehouses PRIMARY KEY (WarehouseID),
    CONSTRAINT UQ_Warehouses_Name UNIQUE (WarehouseName)
);
CREATE TABLE Products (
    ProductID   INT IDENTITY(1,1) NOT NULL,
    SKU         VARCHAR(50)       NOT NULL,
    ProductName NVARCHAR(150)     NOT NULL,
    CategoryID  INT               NOT NULL,
    SupplierID  INT               NOT NULL,
    CONSTRAINT PK_Products PRIMARY KEY (ProductID),
    CONSTRAINT UQ_Products_SKU UNIQUE (SKU),
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
        ON DELETE NO ACTION
        ON UPDATE CASCADE,
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (SupplierID)
        REFERENCES Suppliers(SupplierID)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
);
CREATE TABLE Stock (
    StockID      INT IDENTITY(1,1) NOT NULL,
    ProductID    INT               NOT NULL,
    WarehouseID  INT               NOT NULL,
    Quantity     INT               NOT NULL CONSTRAINT DF_Stock_Quantity DEFAULT (0),
    ReorderLevel INT               NOT NULL CONSTRAINT DF_Stock_ReorderLevel DEFAULT (10),
    LastUpdated  DATETIME2         NOT NULL CONSTRAINT DF_Stock_LastUpdated DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_Stock PRIMARY KEY (StockID),
    CONSTRAINT UQ_Stock_Product_Warehouse UNIQUE (ProductID, WarehouseID),
    CONSTRAINT CK_Stock_Quantity CHECK (Quantity >= 0),
    CONSTRAINT CK_Stock_ReorderLevel CHECK (ReorderLevel >= 0),
    CONSTRAINT FK_Stock_Products FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT FK_Stock_Warehouses FOREIGN KEY (WarehouseID)
        REFERENCES Warehouses(WarehouseID)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
);

CREATE SEQUENCE dbo.PurchaseOrderSeq
    AS INT
    START WITH 10001
    INCREMENT BY 1
    MINVALUE 10000
    NO MAXVALUE
    CACHE 10;

CREATE TABLE PurchaseOrders (
    PO_ID        INT           NOT NULL CONSTRAINT DF_PurchaseOrders_ID DEFAULT (NEXT VALUE FOR dbo.PurchaseOrderSeq),
    PONumber     AS ('PO-' + CAST(PO_ID AS VARCHAR(20))) PERSISTED,
    SupplierID   INT           NOT NULL,
    WarehouseID  INT           NOT NULL,
    OrderDate    DATETIME2     NOT NULL CONSTRAINT DF_PurchaseOrders_Date DEFAULT (SYSDATETIME()),
    Status       VARCHAR(20)   NOT NULL CONSTRAINT DF_PurchaseOrders_Status DEFAULT ('Pending'),
    CONSTRAINT PK_PurchaseOrders PRIMARY KEY (PO_ID),
    CONSTRAINT FK_PO_Suppliers FOREIGN KEY (SupplierID)
        REFERENCES Suppliers(SupplierID)
        ON DELETE NO ACTION
        ON UPDATE CASCADE,
    CONSTRAINT FK_PO_Warehouses FOREIGN KEY (WarehouseID)
        REFERENCES Warehouses(WarehouseID)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
);