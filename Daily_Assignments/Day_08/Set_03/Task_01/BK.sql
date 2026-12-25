CREATE DATABASE IF NOT EXISTS retail_db;
USE retail_db;

CREATE TABLE IF NOT EXISTS categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0),
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12,2) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS order_lines (
    line_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
) ENGINE = InnoDB;

INSERT IGNORE INTO categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Groceries');

INSERT IGNORE INTO products VALUES
(101, 1, 'Laptop', 50000, 20),
(102, 1, 'Mobile', 15000, 50),
(103, 1, 'Headphones', 2000, 10),
(104, 1, 'Keyboard', 1000, 30),
(201, 2, 'Shirt', 800, 40),
(202, 2, 'Jeans', 1500, 15),
(203, 2, 'T-Shirt', 500, 60),
(204, 2, 'Jacket', 2500, 5),
(301, 3, 'Rice', 1200, 100),
(302, 3, 'Sugar', 50, 30),
(303, 3, 'Oil', 150, 20),
(304, 3, 'Wheat', 400, 50);

DROP PROCEDURE IF EXISTS reserve_inventory;

DELIMITER //

CREATE PROCEDURE reserve_inventory(
    IN p_customer_name VARCHAR(100),
    IN p_product1 INT,
    IN p_quantity1 INT,
    IN p_product2 INT,
    IN p_quantity2 INT
)
BEGIN
    DECLARE v_order_id INT;
    DECLARE v_price1 DECIMAL(10,2);
    DECLARE v_price2 DECIMAL(10,2);
    DECLARE v_error VARCHAR(255);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_error = MESSAGE_TEXT;

        ROLLBACK;

        SELECT v_error AS reason,
               'Transaction rolled back' AS message;
    END;

    START TRANSACTION;

    IF p_quantity1 IS NULL OR p_quantity1 <= 0
       OR p_quantity2 IS NULL OR p_quantity2 <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid quantity';
    END IF;

    INSERT INTO orders
    (customer_name, total_amount)
    VALUES (p_customer_name, 0);

    SET v_order_id = LAST_INSERT_ID();

    UPDATE products
    SET stock = stock - p_quantity1
    WHERE product_id = p_product1
    AND stock >= p_quantity1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock for product 1';
    END IF;

    SELECT price INTO v_price1
    FROM products
    WHERE product_id = p_product1;

    INSERT INTO order_lines
    (order_id, product_id, quantity, unit_price)
    VALUES
    (v_order_id, p_product1, p_quantity1, v_price1);

    UPDATE products
    SET stock = stock - p_quantity2
    WHERE product_id = p_product2
    AND stock >= p_quantity2;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock for product 2';
    END IF;

    SELECT price INTO v_price2
    FROM products
    WHERE product_id = p_product2;

    INSERT INTO order_lines
    (order_id, product_id, quantity, unit_price)
    VALUES
    (v_order_id, p_product2, p_quantity2, v_price2);

    UPDATE orders
    SET total_amount =
        (v_price1 * p_quantity1) +
        (v_price2 * p_quantity2)
    WHERE order_id = v_order_id;

    COMMIT;

    SELECT 'Order placed successfully' AS message;
END //

DELIMITER ;

CALL reserve_inventory('Arun', 101, 2, 102, 5);

CALL reserve_inventory('Kumar', 201, 5, 202, 3);

CALL reserve_inventory('Priya', 301, 10, 302, 5);

SELECT 'Before Failed Transaction' AS stage;

SELECT product_id, product_name, stock
FROM products
WHERE product_id IN (101, 103);

CALL reserve_inventory('Rahul', 101, 3, 103, 100);

SELECT 'After Failed Transaction' AS stage;

SELECT product_id, product_name, stock
FROM products
WHERE product_id IN (101, 103);

SELECT * FROM products;

SELECT * FROM orders;

SELECT
    ol.line_id,
    ol.order_id,
    o.customer_name,
    p.product_name,
    ol.quantity,
    ol.unit_price,
    ol.quantity * ol.unit_price AS amount
FROM order_lines ol
JOIN orders o ON ol.order_id = o.order_id
JOIN products p ON ol.product_id = p.product_id
ORDER BY ol.line_id;