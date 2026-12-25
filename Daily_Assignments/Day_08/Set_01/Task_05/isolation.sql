USE bank_db;

SET autocommit = 1;

CREATE TABLE IF NOT EXISTS isolation_demo (
    account_id INT PRIMARY KEY,
    balance DECIMAL(12,2) NOT NULL
) ENGINE = InnoDB;

INSERT INTO isolation_demo VALUES (101, 10000)
ON DUPLICATE KEY UPDATE balance = 10000;

SELECT 'Initial Balance' AS stage;
SELECT * FROM isolation_demo;

-- Autocommit Enabled

SET autocommit = 1;

UPDATE isolation_demo
SET balance = balance - 1000
WHERE account_id = 101;

ROLLBACK;

SELECT 'Autocommit ON - After Rollback' AS stage;
SELECT * FROM isolation_demo;

-- Autocommit Disabled

SET autocommit = 0;

UPDATE isolation_demo
SET balance = balance - 1000
WHERE account_id = 101;

SELECT 'Autocommit OFF - Before Rollback' AS stage;
SELECT * FROM isolation_demo;

ROLLBACK;

SELECT 'Autocommit OFF - After Rollback' AS stage;
SELECT * FROM isolation_demo;

SET autocommit = 1;

-- READ COMMITTED - Session A - Step 1

UPDATE isolation_demo
SET balance = 10000
WHERE account_id = 101;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT 'READ COMMITTED - First Read' AS stage;
SELECT * FROM isolation_demo;

-- READ COMMITTED - Session B - Step 2

USE bank_db;

START TRANSACTION;

UPDATE isolation_demo
SET balance = balance + 2000
WHERE account_id = 101;

COMMIT;

-- READ COMMITTED - Session A - Step 3

SELECT 'READ COMMITTED - Second Read' AS stage;
SELECT * FROM isolation_demo;

COMMIT;

-- REPEATABLE READ - Session A - Step 1

UPDATE isolation_demo
SET balance = 10000
WHERE account_id = 101;

SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;

START TRANSACTION;

SELECT 'REPEATABLE READ - First Read' AS stage;
SELECT * FROM isolation_demo;

-- REPEATABLE READ - Session B - Step 2

START TRANSACTION;

UPDATE isolation_demo
SET balance = balance + 2000
WHERE account_id = 101;

COMMIT;

-- REPEATABLE READ - Session A - Step 3

SELECT 'REPEATABLE READ - Second Read' AS stage;
SELECT * FROM isolation_demo;

COMMIT;

SELECT 'REPEATABLE READ - After Commit' AS stage;
SELECT * FROM isolation_demo;