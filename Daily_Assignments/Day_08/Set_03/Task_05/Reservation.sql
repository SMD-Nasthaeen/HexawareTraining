USE retail_db;

SET autocommit = 1;

CREATE TABLE IF NOT EXISTS acid_innodb (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    stock INT NOT NULL CHECK (stock >= 0)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS acid_myisam (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    stock INT NOT NULL
) ENGINE = MyISAM;

INSERT INTO acid_innodb VALUES
(101, 'Laptop', 20)
ON DUPLICATE KEY UPDATE stock = 20;

INSERT INTO acid_myisam VALUES
(101, 'Laptop', 20)
ON DUPLICATE KEY UPDATE stock = 20;

SELECT 'Initial Stock' AS stage;

SELECT 'InnoDB' AS storage_engine,
       product_name, stock
FROM acid_innodb

UNION ALL

SELECT 'MyISAM',
       product_name, stock
FROM acid_myisam;

START TRANSACTION;

UPDATE acid_innodb
SET stock = stock - 5
WHERE product_id = 101;

SELECT 'InnoDB Before Rollback' AS stage;

SELECT * FROM acid_innodb;

ROLLBACK;

SELECT 'InnoDB After Rollback' AS stage;

SELECT * FROM acid_innodb;

START TRANSACTION;

UPDATE acid_myisam
SET stock = stock - 5
WHERE product_id = 101;

SELECT 'MyISAM Before Rollback' AS stage;

SELECT * FROM acid_myisam;

ROLLBACK;

SELECT 'MyISAM After Rollback' AS stage;

SELECT * FROM acid_myisam;

SELECT
    'InnoDB' AS storage_engine,
    product_name,
    20 AS initial_stock,
    stock AS final_stock,
    'Rollback Successful' AS result
FROM acid_innodb

UNION ALL

SELECT
    'MyISAM',
    product_name,
    20,
    stock,
    'Rollback Failed'
FROM acid_myisam;

SELECT
    TABLE_NAME,
    ENGINE
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_db'
AND TABLE_NAME IN ('acid_innodb', 'acid_myisam');