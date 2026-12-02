USE retail;

INSERT INTO Categories (CategoryName) VALUES
('Electronics'), ('Home Appliances'), ('Office Furniture'), ('Stationery'), ('Kitchenware'),
('Networking'), ('Audio & Video'), ('Storage Devices'), ('Lighting'), ('Power Accessories');

INSERT INTO Suppliers (SupplierName, SupplierPhone) VALUES
('Apex Tech Distributors', '+91-98401-11001'),
('Global Home Supplies',   '+91-98401-11002'),
('Metro Office Solutions', '+91-98401-11003'),
('Prime Paper & Pens',     '+91-98401-11004'),
('Culina Trade Corp',      '+91-98401-11005'),
('NetLink Systems',        '+91-98401-11006'),
('SonicWave Imports',      '+91-98401-11007'),
('DataVault Logistics',    '+91-98401-11008'),
('Lumina Electricals',     '+91-98401-11009'),
('VoltEdge Wholesale',     '+91-98401-11010');

INSERT INTO Warehouses (WarehouseName, LocationCity) VALUES
('WH-North-01', 'Delhi'),
('WH-South-01', 'Chennai'),
('WH-West-01',  'Mumbai'),
('WH-East-01',  'Kolkata'),
('WH-Cent-01',  'Hyderabad'),
('WH-South-02', 'Bengaluru'),
('WH-West-02',  'Pune'),
('WH-North-02', 'Jaipur'),
('WH-South-03', 'Coimbatore'),
('WH-West-03',  'Ahmedabad');

INSERT INTO Products (SKU, ProductName, CategoryID, SupplierID) VALUES
('SKU-1001', 'Wireless Optical Mouse',      1, 1),
('SKU-1002', 'Electric Kettle 1.5L',        2, 2),
('SKU-1003', 'Ergonomic Mesh Chair',        3, 3),
('SKU-1004', 'A4 Copy Paper Ream (500)',    4, 4),
('SKU-1005', 'Non-Stick Frying Pan 28cm',   5, 5),
('SKU-1006', 'Wi-Fi 6 Dual-Band Router',    6, 6),
('SKU-1007', 'Noise-Cancelling Headphones', 7, 7),
('SKU-1008', '1TB External NVMe SSD',       8, 8),
('SKU-1009', 'Smart LED Desk Lamp',         9, 9),
('SKU-1010', '65W GaN USB-C Charger',      10, 10);

INSERT INTO Stock (ProductID, WarehouseID, Quantity, ReorderLevel) VALUES
(1,  1,  150, 30),
(2,  2,   80, 15),
(3,  3,   25, 10),
(4,  4,  500, 100),
(5,  5,   60, 15),
(6,  6,   45, 10),
(7,  7,   70, 20),
(8,  8,   90, 20),
(9,  9,  110, 25),
(10, 10, 200, 40);

INSERT INTO PurchaseOrders (SupplierID, WarehouseID, Status) VALUES
(1, 1, 'Completed'), (2, 2, 'Completed'), (3, 3, 'Shipped'),
(4, 4, 'Shipped'),   (5, 5, 'Pending'),   (6, 6, 'Pending'),
(7, 7, 'Approved'),  (8, 8, 'Approved'),  (9, 9, 'Pending'),
(10, 10, 'Pending');

BEGIN TRY
    INSERT INTO Products (SKU, ProductName, CategoryID, SupplierID)
    VALUES ('SKU-1001', 'Duplicate Mouse Entry', 1, 1);
END TRY
BEGIN CATCH
    PRINT '1. DUPLICATE KEY FAILURE -> ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO Products (SKU, ProductName, CategoryID, SupplierID)
    VALUES ('SKU-9999', 'Orphan Product', 999, 1);
END TRY
BEGIN CATCH
    PRINT '2. MISSING PARENT FAILURE -> ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO Stock (ProductID, WarehouseID, Quantity, ReorderLevel)
    VALUES (1, 2, -15, 10);
END TRY
BEGIN CATCH
    PRINT '3. NEGATIVE QUANTITY FAILURE -> ' + ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    INSERT INTO Products (SKU, ProductName, CategoryID, SupplierID)
    VALUES ('SKU-8888', NULL, 1, 1);
END TRY
BEGIN CATCH
    PRINT '4. NULL IN MANDATORY COLUMN FAILURE -> ' + ERROR_MESSAGE();
END CATCH;