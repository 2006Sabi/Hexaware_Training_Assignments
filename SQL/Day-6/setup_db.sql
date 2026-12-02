CREATE DATABASE retail_sales_db;
USE retail_sales_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY IDENTITY(1,1),
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100),
    phone       VARCHAR(30),
    city        VARCHAR(50)  NOT NULL,
    signup_date DATE         NOT NULL
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY IDENTITY(1,1),
    product_name VARCHAR(100)   NOT NULL,
    category     VARCHAR(50)    NOT NULL,
    unit_price   DECIMAL(10, 2) NOT NULL
);

CREATE TABLE orders (
    order_id      INT PRIMARY KEY IDENTITY(1,1),
    customer_id   INT         NOT NULL,
    order_date    DATE        NOT NULL,
    delivery_date DATE        NULL,
    status        VARCHAR(20) NOT NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id   INT PRIMARY KEY IDENTITY(1,1),
    order_id        INT            NOT NULL,
    product_id      INT            NOT NULL,
    quantity        INT            NOT NULL,
    unit_price      DECIMAL(10, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) NULL,
    CONSTRAINT fk_items_order   FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id     INT PRIMARY KEY IDENTITY(1,1),
    order_id       INT            NOT NULL,
    payment_date   DATE           NOT NULL,
    payment_method VARCHAR(30)    NOT NULL,
    amount_paid    DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customers (customer_id, first_name, last_name, email, phone, city, signup_date) VALUES
(1, 'Aarav',  'Sharma', 'aarav.sharma@example.com',    '+91-9876543210',  'Mumbai',    '2025-01-10'),
(2, 'Priya',  'Patel',  'priya.patel@example.com',     '98765-43211',     'Bengaluru', '2025-01-15'),
(3, 'Rohan',  'Verma',  'rohan.verma@invalid_domain',  '(022) 2345-6789', 'Mumbai',    '2025-02-01'),
(4, 'Ananya', 'Nair',   'ananya.nair@example.com',     '+91 91234 56789', 'Bengaluru', '2025-02-12'),
(5, 'Vikram', 'Singh',  'vikram.singh@@example..com',  '998877665',       'Delhi',     '2025-03-05'),
(6, 'Meera',  'Iyer',   'meera.iyer@example.com',      '+91-9811122233',  'Delhi',     '2025-03-20'),
(7, 'Kabir',  'Das',    'kabir.das@example.com',       '+91-9822233344',  'Pune',      '2025-04-02'),

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'UltraBook Pro 14',        'Electronics', 1200.00),
(102, 'NoiseCancel Headphones',  'Electronics',  250.00),
(103, 'Ergonomic Mesh Chair',    'Furniture',    350.00),
(104, 'Standing Desk Converter', 'Furniture',    200.00),
(105, 'Smart Fitness Watch',     'Wearables',    180.00),
(106, 'Mechanical Keyboard',     'Accessories',  120.00),
(107, 'USB-C Docking Station',   'Accessories',   90.00);

INSERT INTO orders (order_id, customer_id, order_date, delivery_date, status) VALUES
(1001, 1, '2026-01-05', '2026-01-08', 'Delivered'),
(1002, 1, '2026-01-18', '2026-01-21', 'Delivered'),
(1003, 1, '2026-02-10', '2026-02-14', 'Delivered'),
(1004, 1, '2026-03-02', '2026-03-05', 'Delivered'),
(1005, 2, '2026-01-12', '2026-01-15', 'Delivered'),
(1006, 2, '2026-02-14', '2026-02-16', 'Delivered'),
(1007, 2, '2026-02-25', '2026-03-01', 'Delivered'),
(1008, 2, '2026-03-10', NULL,         'Pending'),
(1009, 3, '2026-01-18', '2026-01-22', 'Delivered'),
(1010, 3, '2026-03-15', '2026-03-19', 'Delivered'),
(1011, 4, '2026-02-14', '2026-02-18', 'Delivered'),
(1012, 4, '2026-03-20', NULL,         'Shipped'),
(1013, 5, '2026-01-25', '2026-01-29', 'Delivered'),
(1014, 6, '2026-02-14', '2026-02-17', 'Delivered');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1,  1001, 101, 1, 1200.00,  50.00),
(2,  1001, 106, 1,  120.00,  NULL),
(3,  1002, 102, 2,  250.00,  20.00),
(4,  1003, 103, 1,  350.00,  NULL),
(5,  1004, 107, 2,   90.00,  10.00),
(6,  1005, 101, 1, 1200.00,  NULL),
(7,  1006, 103, 2,  350.00,  30.00),
(8,  1006, 105, 1,  180.00,  NULL),
(9,  1007, 104, 1,  200.00,  15.00),
(10, 1008, 102, 1,  250.00,  NULL),
(11, 1009, 105, 2,  180.00,  25.00),
(12, 1010, 106, 3,  120.00,  NULL),
(13, 1011, 101, 1, 1200.00, 100.00),
(14, 1012, 107, 1,   90.00,  NULL),
(15, 1013, 104, 2,  200.00,  40.00),
(16, 1014, 102, 2,  250.00,  NULL);

INSERT INTO payments (payment_id, order_id, payment_date, payment_method, amount_paid) VALUES
(501, 1001, '2026-01-05', 'Credit Card', 1320.00),
(502, 1002, '2026-01-18', 'UPI',          500.00),
(503, 1003, '2026-02-10', 'Net Banking',  350.00),
(504, 1004, '2026-03-02', 'UPI',          180.00),
(505, 1005, '2026-01-12', 'Credit Card', 1200.00),
(506, 1006, '2026-02-14', 'Credit Card',  880.00),
(507, 1007, '2026-02-25', 'Debit Card',   200.00),
(508, 1009, '2026-01-18', 'UPI',          360.00),
(509, 1010, '2026-03-15', 'Credit Card',  360.00),
(510, 1011, '2026-02-14', 'Net Banking', 1200.00),
(511, 1013, '2026-01-25', 'Debit Card',   400.00),
(512, 1014, '2026-02-14', 'UPI',          500.00);

