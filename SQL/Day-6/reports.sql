USE retail_sales_db;
GO

-- TASK 1: EIGHT CORE RETAIL ANALYTICAL QUERIES
-- (Incorporating Task 2 Formatting: UPPER, CONCAT, DATEDIFF, FORMAT, ROUND)

-- Query 1.1: Top-5 Products by Revenue
SELECT TOP 5
    p.product_id,
    UPPER(p.product_name) AS product_name,
    UPPER(p.category) AS category,
    SUM(oi.quantity) AS units_sold,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price), 2), 'N2')) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY SUM(oi.quantity * oi.unit_price) DESC;
GO

-- Query 1.2: Month-Wise Sales Summary
SELECT 
    FORMAT(o.order_date, 'yyyy-MM') AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_units,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price), 2), 'N2')) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY FORMAT(o.order_date, 'yyyy-MM')
ORDER BY sales_month ASC;

-- Query 1.3: Repeat Customers with More Than Three Orders (HAVING)

SELECT 
    c.customer_id,
    CONCAT(UPPER(c.first_name), ' ', UPPER(c.last_name)) AS customer_name,
    UPPER(c.city) AS city,
    COUNT(o.order_id) AS total_orders,
    CONCAT('$', FORMAT(ROUND(SUM(oi_tot.order_total), 2), 'N2')) AS lifetime_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN (
    SELECT order_id, SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) oi_tot ON o.order_id = oi_tot.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
HAVING COUNT(o.order_id) > 3
ORDER BY total_orders DESC;

-- Query 1.4: Average Basket Value per City
SELECT 
    UPPER(c.city) AS city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price), 2), 'N2')) AS total_city_revenue,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price) * 1.0 / COUNT(DISTINCT o.order_id), 2), 'N2')) AS avg_basket_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY (SUM(oi.quantity * oi.unit_price) * 1.0 / COUNT(DISTINCT o.order_id)) DESC;

-- Query 1.5: Orders Without Payment (LEFT JOIN)
SELECT 
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    UPPER(o.status) AS order_status,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price), 2), 'N2')) AS unpaid_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL
GROUP BY o.order_id, c.first_name, c.last_name, o.order_date, o.status
ORDER BY o.order_date ASC;

-- Query 1.6: Customers With No Orders (LEFT JOIN)

SELECT 
    c.customer_id,
    CONCAT(UPPER(c.first_name), ' ', UPPER(c.last_name)) AS customer_name,
    c.email,
    UPPER(c.city) AS city,
    c.signup_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id ASC;

-- Query 1.7: Category Revenue Share (%)
SELECT 
    UPPER(p.category) AS category,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price), 2), 'N2')) AS category_revenue,
    CONCAT(
        FORMAT(
            ROUND(
                (SUM(oi.quantity * oi.unit_price) * 100.0) / 
                (SELECT SUM(quantity * unit_price) FROM order_items), 
                2
            ),
            'N2'
        ), 
        '%'
    ) AS revenue_share_pct
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY SUM(oi.quantity * oi.unit_price) DESC;

-- Query 1.8: Day With the Highest Sales

SELECT TOP 1
    o.order_date AS peak_sales_date,
    COUNT(DISTINCT o.order_id) AS orders_placed,
    SUM(oi.quantity) AS units_sold,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price), 2), 'N2')) AS daily_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY SUM(oi.quantity * oi.unit_price) DESC;

-- TASK 2: CUSTOMER-FRIENDLY OUTPUT FORMATTING
-- (Demonstrating UPPER, CONCAT, DATEDIFF, FORMAT, ROUND)
SELECT TOP 6
    o.order_id,
    CONCAT(UPPER(c.first_name), ' ', UPPER(c.last_name), ' (', UPPER(c.city), ')') AS customer_label,
    o.order_date,
    o.delivery_date,
    CONCAT(DATEDIFF(DAY, o.order_date, o.delivery_date), ' days') AS fulfillment_time,
    CONCAT('$', FORMAT(ROUND(SUM(oi.quantity * oi.unit_price), 2), 'N2')) AS formatted_order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.delivery_date IS NOT NULL
GROUP BY o.order_id, c.first_name, c.last_name, c.city, o.order_date, o.delivery_date
ORDER BY o.order_id ASC;

-- TASK 3: DATA HYGIENE WITH REGEXP_LIKE AND REGEXP_REPLACE
-- (Requires SQL Server 2025 / Azure SQL; see alternative below for older versions)


-- 3A. Identify customers with invalid email or non-standard phone formats
SELECT 
    customer_id,
    CONCAT(first_name, ' ', last_name) AS customer_name,
    email,
    phone,
    CASE 
        WHEN NOT REGEXP_LIKE(email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') 
             AND NOT REGEXP_LIKE(phone, '^\+91-[0-9]{10}$') THEN 'Invalid Email & Phone'
        WHEN NOT REGEXP_LIKE(email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$') THEN 'Invalid Email'
        ELSE 'Invalid Phone Format'
    END AS validation_issue
FROM customers
WHERE NOT REGEXP_LIKE(email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
   OR NOT REGEXP_LIKE(phone, '^\+91-[0-9]{10}$');

-- 3B. Clean malformed emails and standardize phone numbers using REGEXP_REPLACE
SELECT 
    customer_id,
    email AS raw_email,
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(email, '_at_', '@'),
            '@{2,}', '@'
        ),
        '\.{2,}', '.'
    ) AS cleaned_email,
    phone AS raw_phone,
    CONCAT(
        '+91-',
        RIGHT(REGEXP_REPLACE(phone, '[^0-9]', ''), 10)
    ) AS standardized_phone
FROM customers
WHERE NOT REGEXP_LIKE(email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
   OR NOT REGEXP_LIKE(phone, '^\+91-[0-9]{10}$');

-- TASK 4: DEMONSTRATING NULL BEHAVIOR IN COUNT(*), COUNT(column), AND AVG

SELECT 
    COUNT(*) AS total_line_items,
    COUNT(discount_amount) AS discounted_line_items,
    COUNT(*) - COUNT(discount_amount) AS null_discount_items,
    CONCAT('$', FORMAT(ROUND(SUM(discount_amount), 2), 'N2')) AS total_discount_sum,
    CONCAT('$', FORMAT(ROUND(AVG(discount_amount), 2), 'N2')) AS avg_ignoring_nulls,
    CONCAT('$', FORMAT(ROUND(AVG(COALESCE(discount_amount, 0)), 2), 'N2')) AS avg_treating_null_as_zero
FROM order_items;
