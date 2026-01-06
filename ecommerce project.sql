
DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    discount DECIMAL(5,2) DEFAULT 0.00
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (name, email, address) VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Delhi'),
('Anjali Chaudhary', 'anjali@gmail.com', 'Mumbai'),
('Amit Singh', 'amit@gmail.com', 'Bangalore');

INSERT INTO products (name, price, description, discount) VALUES
('Product A', 50.00, 'Electronic item', 5.00),
('Product B', 75.00, 'Home appliance', 10.00),
('Product C', 40.00, 'Fashion item', 0.00),  
('Product D', 120.00, 'Premium product', 15.00);

-- Orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 150.00),
(2, CURDATE() - INTERVAL 20 DAY, 200.00),
(1, CURDATE() - INTERVAL 40 DAY, 90.00),
(3, CURDATE(), 300.00);


INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(2, 2, 1),
(3, 1, 1),
(4, 4, 3);

UPDATE products 
SET price = 45.00 
WHERE id = (
    SELECT id FROM (
        SELECT id FROM products WHERE name = 'Product C' LIMIT 1
    ) AS temp
);

-- 1. Retrieve all customers who have placed an order in the last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- 2. Get total amount of all orders placed by each customer
SELECT c.id, c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

-- 3. Retrieve top 3 products with highest price
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- 4. Get names of customers who have ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- 5. Join orders and customers to retrieve customer's name and order date for each order
SELECT o.id AS order_id, c.name AS customer_name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.id;

-- 6. Retrieve orders with total amount greater than 150.00
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- 7. Retrieve average total amount of all orders
SELECT AVG(total_amount) AS average_order_total
FROM orders;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
