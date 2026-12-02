# Retail Inventory Database — 3NF Normalisation & Architecture

## 1. Original Unnormalized Spreadsheet
`InventorySheet (SKU, product_name, category, supplier_name, supplier_phone, warehouse, quantity, reorder_level)`

### Data Anomalies in the Original Spreadsheet
* **Insertion Anomaly:** Cannot add a new supplier, product category, or warehouse until an active product with a valid `SKU` is placed into stock at that location.
* **Update Anomaly:** A supplier's phone number (`supplier_phone`) is repeated across every row of every product they supply. Updating a phone number requires editing multiple rows; missing even one row causes inconsistent contact records.
* **Deletion Anomaly:** Deleting the last stock row when a product sells out permanently erases all master details about the product (`SKU`, `product_name`, `category`) and its supplier (`supplier_name`, `supplier_phone`).

---

## 2. Step-by-Step Normalisation to 3NF

### Step 1: First Normal Form (1NF)
* **Rule:** All columns must contain atomic (single, indivisible) values, there must be no repeating groups, and each row must have a unique primary key.
* **Application:** Since the same `SKU` can be stored in multiple warehouses, neither `SKU` alone nor `warehouse` alone uniquely identifies a row. Therefore, the composite primary key is `(SKU, warehouse)`.
* **1NF Schema:**
  * `Stock_1NF (SKU [PK], warehouse [PK], product_name, category, supplier_name, supplier_phone, quantity, reorder_level)`

---

### Step 2: Second Normal Form (2NF)
* **Rule:** Must be in 1NF, and every non-key attribute must depend on the **entire** composite primary key—eliminating **partial dependencies**.
* **Functional Dependency Analysis:**
  * `quantity` and `reorder_level` depend on the full key `(SKU, warehouse)`.
  * `product_name`, `category`, `supplier_name`, and `supplier_phone` depend **only on `SKU`**, not on which warehouse holds the item.
* **Application:** Separate product attributes and warehouse attributes into their own tables, introducing surrogate `IDENTITY` primary keys (`ProductID`, `WarehouseID`) and linking them through a `Stock` junction table.
* **2NF Schemas:**
  * `Products_2NF (ProductID [PK], SKU [UQ], product_name, category, supplier_name, supplier_phone)`
  * `Warehouses_2NF (WarehouseID [PK], warehouse_name [UQ], location_city)`
  * `Stock_2NF (StockID [PK], ProductID [FK], WarehouseID [FK], quantity, reorder_level)`

---

### Step 3: Third Normal Form (3NF)
* **Rule:** Must be in 2NF, and all non-key attributes must depend **only** on the primary key—eliminating **transitive dependencies** (where a non-key attribute determines another non-key attribute).
* **Functional Dependency Analysis:**
  * Inside `Products_2NF`, `supplier_phone` depends on `supplier_name` (`SKU → supplier_name → supplier_phone`), which is a transitive dependency.
  * `category` is extracted into a dedicated lookup table to prevent duplicate or misspelled category names and enforce referential integrity.
* **Application:** Extract `Suppliers` and `Categories` into independent master tables and replace their text columns in `Products` with foreign keys (`SupplierID`, `CategoryID`).
* **Final 3NF Schemas:**
  * `Categories (CategoryID [PK], CategoryName [UQ])`
  * `Suppliers (SupplierID [PK], SupplierName [UQ], SupplierPhone)`
  * `Warehouses (WarehouseID [PK], WarehouseName [UQ], LocationCity)`
  * `Products (ProductID [PK], SKU [UQ], ProductName, CategoryID [FK], SupplierID [FK])`
  * `Stock (StockID [PK], ProductID [FK], WarehouseID [FK], Quantity, ReorderLevel, LastUpdated)`
