-- ============================================================
--   ONLINE RETAIL SALES ANALYSIS SYSTEM
--   Database: retail_sales_db
--   Tool: MySQL Workbench
-- ============================================================

-- ============================================================
-- 1. CREATE & SELECT DATABASE
-- ============================================================

CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;

-- ============================================================
-- 2. CREATE TABLES
-- ============================================================

-- CUSTOMERS
CREATE TABLE customers (
    customer_id   INT AUTO_INCREMENT PRIMARY KEY,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) UNIQUE NOT NULL,
    phone         VARCHAR(15),
    city          VARCHAR(50),
    state         VARCHAR(50),
    country       VARCHAR(50)  DEFAULT 'India',
    join_date     DATE,
    customer_type ENUM('Regular', 'Premium', 'VIP') DEFAULT 'Regular'
);

-- CATEGORIES
CREATE TABLE categories (
    category_id   INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50)  NOT NULL,
    description   VARCHAR(200)
);

-- PRODUCTS
CREATE TABLE products (
    product_id    INT AUTO_INCREMENT PRIMARY KEY,
    product_name  VARCHAR(100) NOT NULL,
    category_id   INT,
    price         DECIMAL(10,2) NOT NULL,
    stock_qty     INT           DEFAULT 0,
    brand         VARCHAR(50),
    rating        DECIMAL(2,1)  DEFAULT 0.0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- ORDERS
CREATE TABLE orders (
    order_id      INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT,
    order_date    DATE NOT NULL,
    status        ENUM('Pending','Processing','Shipped','Delivered','Cancelled') DEFAULT 'Pending',
    payment_mode  ENUM('Credit Card','Debit Card','UPI','Net Banking','COD'),
    total_amount  DECIMAL(10,2),
    shipping_city VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ORDER ITEMS
CREATE TABLE order_items (
    item_id      INT AUTO_INCREMENT PRIMARY KEY,
    order_id     INT,
    product_id   INT,
    quantity     INT           NOT NULL,
    unit_price   DECIMAL(10,2) NOT NULL,
    discount_pct DECIMAL(4,2)  DEFAULT 0.00,
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- REVIEWS
CREATE TABLE reviews (
    review_id   INT AUTO_INCREMENT PRIMARY KEY,
    product_id  INT,
    customer_id INT,
    rating      INT CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (product_id)  REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ============================================================
-- 3. INSERT SAMPLE DATA
-- ============================================================

-- CATEGORIES (6)
INSERT INTO categories (category_name, description) VALUES
('Electronics',    'Phones, Laptops, Gadgets'),
('Clothing',       'Men and Women Fashion'),
('Home & Kitchen', 'Appliances and Decor'),
('Books',          'Academic and Fiction'),
('Sports',         'Fitness and Outdoor gear'),
('Beauty',         'Skincare and Cosmetics');

-- CUSTOMERS (10)
INSERT INTO customers (first_name, last_name, email, phone, city, state, join_date, customer_type) VALUES
('Swetha',  'U',       'swetha@gmail.com',   '9876543210', 'Chennai',    'Tamil Nadu',  '2023-01-15', 'VIP'),
('Ravi',    'Kumar',   'ravi@gmail.com',     '9876543211', 'Bangalore',  'Karnataka',   '2023-02-20', 'Premium'),
('Priya',   'Sharma',  'priya@gmail.com',    '9876543212', 'Mumbai',     'Maharashtra', '2023-03-10', 'Regular'),
('Arjun',   'Singh',   'arjun@gmail.com',    '9876543213', 'Delhi',      'Delhi',       '2023-04-05', 'Regular'),
('Meena',   'Reddy',   'meena@gmail.com',    '9876543214', 'Hyderabad',  'Telangana',   '2023-05-18', 'Premium'),
('Karthik', 'Nair',    'karthik@gmail.com',  '9876543215', 'Kochi',      'Kerala',      '2023-06-22', 'Regular'),
('Ananya',  'Patel',   'ananya@gmail.com',   '9876543216', 'Ahmedabad',  'Gujarat',     '2023-07-30', 'VIP'),
('Vikram',  'Joshi',   'vikram@gmail.com',   '9876543217', 'Pune',       'Maharashtra', '2023-08-14', 'Regular'),
('Deepika', 'Menon',   'deepika@gmail.com',  '9876543218', 'Chennai',    'Tamil Nadu',  '2023-09-01', 'Premium'),
('Suresh',  'Iyer',    'suresh@gmail.com',   '9876543219', 'Coimbatore', 'Tamil Nadu',  '2023-10-11', 'Regular');

-- PRODUCTS (20)
INSERT INTO products (product_name, category_id, price, stock_qty, brand, rating) VALUES
('iPhone 15',            1,  79999.00,  50, 'Apple',      4.8),
('Samsung Galaxy S24',   1,  64999.00,  60, 'Samsung',    4.6),
('OnePlus 12',           1,  52999.00,  75, 'OnePlus',    4.5),
('Dell Inspiron 15',     1,  58999.00,  30, 'Dell',       4.3),
('Sony Headphones',      1,  12999.00, 100, 'Sony',       4.7),
('Men Casual Shirt',     2,   1299.00, 200, 'Arrow',      4.2),
('Women Kurti',          2,    899.00, 300, 'Biba',       4.4),
('Denim Jeans',          2,   1799.00, 150, 'Levis',      4.5),
('Air Fryer',            3,   6999.00,  40, 'Philips',    4.6),
('Mixer Grinder',        3,   3499.00,  55, 'Butterfly',  4.3),
('LED Desk Lamp',        3,    999.00, 120, 'Syska',      4.1),
('Harry Potter Set',     4,   1499.00,  80, 'Bloomsbury', 4.9),
('Data Structures Book', 4,    599.00,  60, 'Pearson',    4.5),
('Yoga Mat',             5,    799.00,  90, 'Boldfit',    4.4),
('Dumbbells 5kg',        5,   1299.00,  70, 'Kore',       4.3),
('Face Serum',           6,    899.00, 110, 'Minimalist', 4.7),
('Sunscreen SPF50',      6,    449.00, 150, 'Neutrogena', 4.6),
('MacBook Air M2',       1, 114999.00,  20, 'Apple',      4.9),
('Running Shoes',        5,   3499.00,  85, 'Nike',       4.6),
('Vitamin C Cream',      6,    599.00, 130, 'Mamaearth',  4.5);

-- ORDERS (20)
INSERT INTO orders (customer_id, order_date, status, payment_mode, total_amount, shipping_city) VALUES
(1,  '2024-01-05', 'Delivered',  'UPI',         80999.00, 'Chennai'),
(2,  '2024-01-12', 'Delivered',  'Credit Card', 66298.00, 'Bangalore'),
(3,  '2024-01-20', 'Delivered',  'Debit Card',   3198.00, 'Mumbai'),
(4,  '2024-02-03', 'Delivered',  'COD',          2598.00, 'Delhi'),
(5,  '2024-02-14', 'Delivered',  'UPI',         65998.00, 'Hyderabad'),
(6,  '2024-02-28', 'Shipped',    'Net Banking',  7998.00, 'Kochi'),
(7,  '2024-03-05', 'Delivered',  'Credit Card',115999.00, 'Ahmedabad'),
(8,  '2024-03-18', 'Delivered',  'UPI',          2598.00, 'Pune'),
(9,  '2024-04-02', 'Processing', 'Debit Card',  13998.00, 'Chennai'),
(10, '2024-04-15', 'Delivered',  'COD',          1798.00, 'Coimbatore'),
(1,  '2024-04-22', 'Delivered',  'UPI',         53999.00, 'Chennai'),
(2,  '2024-05-01', 'Delivered',  'Credit Card',  6999.00, 'Bangalore'),
(3,  '2024-05-10', 'Cancelled',  'UPI',          1299.00, 'Mumbai'),
(4,  '2024-05-20', 'Delivered',  'COD',           899.00, 'Delhi'),
(5,  '2024-06-03', 'Delivered',  'Net Banking',  3498.00, 'Hyderabad'),
(6,  '2024-06-18', 'Delivered',  'UPI',          1798.00, 'Kochi'),
(7,  '2024-07-04', 'Delivered',  'Credit Card', 12999.00, 'Ahmedabad'),
(8,  '2024-07-19', 'Shipped',    'Debit Card',   3498.00, 'Pune'),
(9,  '2024-08-05', 'Delivered',  'UPI',          1348.00, 'Chennai'),
(10, '2024-08-22', 'Delivered',  'COD',          2598.00, 'Coimbatore');

-- ORDER ITEMS (33)
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_pct) VALUES
(1,  1,  1,  79999.00, 0.00),
(1,  5,  1,  12999.00, 10.00),
(2,  2,  1,  64999.00, 2.00),
(2,  6,  2,   1299.00, 0.00),
(3,  7,  2,    899.00, 0.00),
(3,  17, 2,    449.00, 10.00),
(4,  8,  1,   1799.00, 0.00),
(4,  14, 1,    799.00, 0.00),
(5,  2,  1,  64999.00, 0.00),
(5,  17, 2,    449.00, 5.00),
(6,  9,  1,   6999.00, 0.00),
(6,  11, 1,    999.00, 0.00),
(7,  18, 1, 114999.00, 0.00),
(7,  16, 1,    899.00, 10.00),
(8,  8,  1,   1799.00, 0.00),
(8,  14, 1,    799.00, 0.00),
(9,  5,  1,  12999.00, 5.00),
(9,  11, 1,    999.00, 0.00),
(10, 6,  1,   1299.00, 0.00),
(10, 14, 1,    799.00, 0.00),
(11, 3,  1,  52999.00, 0.00),
(11, 16, 1,    899.00, 0.00),
(12, 9,  1,   6999.00, 0.00),
(13, 6,  1,   1299.00, 0.00),
(14, 7,  1,    899.00, 0.00),
(15, 10, 1,   3498.00, 0.00),
(16, 8,  1,   1799.00, 0.00),
(17, 5,  1,  12999.00, 0.00),
(18, 19, 1,   3499.00, 0.00),
(19, 16, 1,    899.00, 5.00),
(19, 20, 1,    599.00, 0.00),
(20, 8,  1,   1799.00, 0.00),
(20, 15, 1,    799.00, 0.00);

-- REVIEWS (10)
INSERT INTO reviews (product_id, customer_id, rating, review_text, review_date) VALUES
(1,  1, 5, 'Amazing phone, super fast!',             '2024-01-10'),
(2,  2, 4, 'Great camera, good value.',              '2024-01-18'),
(3,  1, 5, 'Best OnePlus ever!',                     '2024-04-28'),
(5,  9, 5, 'Crystal clear sound, love it.',          '2024-04-10'),
(18, 7, 5, 'MacBook is a beast. Worth every penny.', '2024-03-12'),
(9,  6, 4, 'Air fryer works great, easy to use.',    '2024-03-05'),
(16, 7, 5, 'Skin feels amazing after using it.',     '2024-07-10'),
(14, 4, 4, 'Good quality yoga mat, non-slip.',       '2024-02-08'),
(8,  8, 5, 'Perfect fit, great quality denim.',      '2024-03-25'),
(12, 5, 5, 'Magical series, must read!',             '2024-06-10');

-- ============================================================
-- 4. ANALYSIS QUERIES
-- ============================================================

-- Q1. Total Revenue Generated
SELECT
    CONCAT('₹', FORMAT(SUM(total_amount), 2)) AS total_revenue
FROM orders
WHERE status != 'Cancelled';

-- Q2. Total Orders by Status
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

-- Q3. Monthly Sales Revenue (2024)
SELECT
    MONTHNAME(order_date)                     AS month,
    MONTH(order_date)                         AS month_num,
    COUNT(order_id)                           AS total_orders,
    CONCAT('₹', FORMAT(SUM(total_amount), 2)) AS revenue
FROM orders
WHERE YEAR(order_date) = 2024
  AND status != 'Cancelled'
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_num;

-- Q4. Top 5 Best Selling Products
SELECT
    p.product_name,
    c.category_name,
    SUM(oi.quantity)                                          AS total_sold,
    CONCAT('₹', FORMAT(SUM(oi.quantity * oi.unit_price), 2)) AS revenue
FROM order_items oi
JOIN products   p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders     o ON oi.order_id   = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_sold DESC
LIMIT 5;

-- Q5. Revenue by Category
SELECT
    c.category_name,
    COUNT(DISTINCT o.order_id)                                AS total_orders,
    SUM(oi.quantity)                                          AS items_sold,
    CONCAT('₹', FORMAT(SUM(oi.quantity * oi.unit_price), 2)) AS revenue
FROM order_items oi
JOIN products   p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders     o ON oi.order_id   = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY c.category_id, c.category_name
ORDER BY SUM(oi.quantity * oi.unit_price) DESC;

-- Q6. Top 5 Customers by Spending
SELECT
    CONCAT(c.first_name, ' ', c.last_name)      AS customer_name,
    c.city,
    c.customer_type,
    COUNT(o.order_id)                            AS total_orders,
    CONCAT('₹', FORMAT(SUM(o.total_amount), 2)) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name, c.city, c.customer_type
ORDER BY SUM(o.total_amount) DESC
LIMIT 5;

-- Q7. Revenue by City
SELECT
    shipping_city,
    COUNT(order_id)                              AS total_orders,
    CONCAT('₹', FORMAT(SUM(total_amount), 2))   AS revenue
FROM orders
WHERE status != 'Cancelled'
GROUP BY shipping_city
ORDER BY SUM(total_amount) DESC;

-- Q8. Payment Mode Preference
SELECT
    payment_mode,
    COUNT(order_id)                             AS total_orders,
    CONCAT('₹', FORMAT(SUM(total_amount), 2))  AS revenue,
    CONCAT(ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders), 1), '%') AS percentage
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

-- Q9. Average Order Value by Customer Type
SELECT
    c.customer_type,
    COUNT(o.order_id)                           AS total_orders,
    CONCAT('₹', FORMAT(AVG(o.total_amount), 2)) AS avg_order_value,
    CONCAT('₹', FORMAT(SUM(o.total_amount), 2)) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_type
ORDER BY AVG(o.total_amount) DESC;

-- Q10. Products with Low Stock (less than 50 units)
SELECT
    p.product_name,
    c.category_name,
    p.brand,
    p.stock_qty,
    p.price
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.stock_qty < 50
ORDER BY p.stock_qty ASC;

-- Q11. Top Rated Products
SELECT
    p.product_name,
    c.category_name,
    p.brand,
    p.rating,
    COUNT(r.review_id) AS total_reviews
FROM products p
JOIN categories c   ON p.category_id = c.category_id
LEFT JOIN reviews r ON p.product_id  = r.product_id
GROUP BY p.product_id, p.product_name, c.category_name, p.brand, p.rating
ORDER BY p.rating DESC, total_reviews DESC
LIMIT 10;

-- Q12. Customer Purchase Frequency
SELECT
    CONCAT(c.first_name, ' ', c.last_name)         AS customer_name,
    c.customer_type,
    COUNT(o.order_id)                               AS total_orders,
    MIN(o.order_date)                               AS first_order,
    MAX(o.order_date)                               AS last_order,
    DATEDIFF(MAX(o.order_date), MIN(o.order_date))  AS days_active
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.customer_type
ORDER BY total_orders DESC;

-- Q13. Orders with Discounts Applied
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name)                         AS customer_name,
    p.product_name,
    oi.unit_price,
    oi.discount_pct,
    CONCAT('₹', FORMAT(oi.unit_price * oi.discount_pct / 100, 2))  AS discount_amount,
    CONCAT('₹', FORMAT(oi.unit_price * (1 - oi.discount_pct/100), 2)) AS final_price
FROM order_items oi
JOIN orders    o ON oi.order_id   = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products  p ON oi.product_id = p.product_id
WHERE oi.discount_pct > 0
ORDER BY oi.discount_pct DESC;

-- Q14. Cancelled Orders Analysis
SELECT
    CONCAT(c.first_name, ' ', c.last_name)      AS customer_name,
    o.order_date,
    o.payment_mode,
    CONCAT('₹', FORMAT(o.total_amount, 2))      AS order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.status = 'Cancelled';

-- Q15. Overall Sales Summary Report
SELECT
    COUNT(DISTINCT o.order_id)                  AS total_orders,
    COUNT(DISTINCT o.customer_id)               AS unique_customers,
    COUNT(DISTINCT oi.product_id)               AS products_sold,
    SUM(oi.quantity)                            AS total_items_sold,
    CONCAT('₹', FORMAT(SUM(o.total_amount), 2)) AS gross_revenue,
    CONCAT('₹', FORMAT(AVG(o.total_amount), 2)) AS avg_order_value,
    CONCAT('₹', FORMAT(MAX(o.total_amount), 2)) AS highest_order,
    CONCAT('₹', FORMAT(MIN(o.total_amount), 2)) AS lowest_order
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled';

-- ============================================================
-- 5. VIEWS FOR QUICK REPORTING
-- ============================================================

CREATE OR REPLACE VIEW vw_sales_summary AS
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.customer_type,
    c.city,
    o.order_date,
    o.status,
    o.payment_mode,
    o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_name,
    cat.category_name,
    p.brand,
    p.price,
    p.rating,
    SUM(oi.quantity)                 AS total_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products    p
JOIN categories  cat ON p.category_id = cat.category_id
JOIN order_items oi  ON p.product_id  = oi.product_id
JOIN orders      o   ON oi.order_id   = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name, cat.category_name, p.brand, p.price, p.rating;

SELECT * FROM vw_sales_summary       ORDER BY order_date DESC;
SELECT * FROM vw_product_performance ORDER BY total_revenue DESC;

-- ============================================================
-- END OF SCRIPT
-- ============================================================