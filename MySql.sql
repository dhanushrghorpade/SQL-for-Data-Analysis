CREATE DATABASE sales_db;
USE sales_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    city VARCHAR(50),
    age INT
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers(name, city, age) VALUES
('Rahul', 'Bengaluru', 25),
('Asha', 'Mumbai', 30),
('Karan', 'Delhi', 22),
('Megha', 'Chennai', 28),
('Rohit', 'Bengaluru', 35);
INSERT INTO products(product_name, category, price) VALUES
('Laptop', 'Electronics', 60000),
('Mouse', 'Electronics', 600),
('Keyboard', 'Electronics', 1500),
('Shoes', 'Fashion', 2500),
('T-shirt', 'Fashion', 800);

INSERT INTO orders(customer_id, order_date) VALUES
(1, '2024-01-10'),
(2, '2024-01-12'),
(1, '2024-02-05'),
(3, '2024-03-15'),
(4, '2024-04-01');
INSERT INTO order_items(order_id, product_id, quantity) VALUES
(1, 1, 1),    -- Rahul bought 1 Laptop
(1, 2, 2),    -- Rahul bought 2 Mouse
(2, 4, 1),    -- Asha bought Shoes
(3, 1, 1),    -- Rahul bought another Laptop
(3, 5, 3),    -- Rahul bought 3 T-shirts
(4, 3, 2),    -- Karan bought 2 Keyboards
(5, 5, 1);    -- Megha bought 1 T-shirt
select * from customers
select * from products

SELECT * FROM customers
WHERE city = 'Bengaluru';

SELECT name, age 
FROM customers
ORDER BY age DESC;

SELECT o.order_id, c.name, o.order_date
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

SELECT o.order_id, c.name
FROM orders o
RIGHT JOIN customers c ON c.customer_id = o.customer_id;

SELECT name, age
FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders
);

SELECT p.product_name, SUM(oi.quantity * p.price) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name;

SELECT AVG(age) AS avg_age
FROM customers;

CREATE VIEW customer_orders_summary AS
SELECT c.name, o.order_id, o.order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

CREATE INDEX idx_customer_city ON customers(city);
CREATE INDEX idx_order_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);

SHOW INDEX FROM customers;
SELECT 
    TABLE_NAME, 
    INDEX_NAME, 
    COLUMN_NAME
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'sales_db';







