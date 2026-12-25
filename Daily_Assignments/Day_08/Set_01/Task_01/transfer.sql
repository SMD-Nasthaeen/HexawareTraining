CREATE DATABASE IF NOT EXISTS bank_db;
USE bank_db;

CREATE TABLE IF NOT EXISTS accounts (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    status ENUM('ACTIVE', 'INACTIVE') NOT NULL,
    CHECK (balance >= 0)
) ENGINE = InnoDB;

INSERT IGNORE INTO accounts VALUES
(101, 'Arun', 10000.00, 'ACTIVE'),
(102, 'Kumar', 5000.00, 'ACTIVE'),
(103, 'Rahul', 3000.00, 'INACTIVE'),
(104, 'Priya', 15000.00, 'ACTIVE');

SELECT * FROM accounts;

DROP PROCEDURE IF EXISTS transfer_funds;

DELIMITER //

CREATE PROCEDURE transfer_funds(
    IN sender_id INT,
    IN receiver_id INT,
    IN transfer_amount DECIMAL(12,2)
)
BEGIN
    DECLARE sender_balance DECIMAL(12,2);
    DECLARE sender_status VARCHAR(20);
    DECLARE receiver_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed' AS message;
    END;

    START TRANSACTION;

    SELECT balance, status
    INTO sender_balance, sender_status
    FROM accounts
    WHERE account_id = sender_id
    FOR UPDATE;

    SELECT status
    INTO receiver_status
    FROM accounts
    WHERE account_id = receiver_id
    FOR UPDATE;

    IF sender_status IS NULL OR receiver_status IS NULL THEN
        ROLLBACK;
        SELECT 'Account not found' AS message;

    ELSEIF sender_id = receiver_id THEN
        ROLLBACK;
        SELECT 'Same account transfer not allowed' AS message;

    ELSEIF transfer_amount IS NULL OR transfer_amount <= 0 THEN
        ROLLBACK;
        SELECT 'Invalid transfer amount' AS message;

    ELSEIF sender_status != 'ACTIVE'
        OR receiver_status != 'ACTIVE' THEN
        ROLLBACK;
        SELECT 'Account is inactive' AS message;

    ELSEIF sender_balance < transfer_amount THEN
        ROLLBACK;
        SELECT 'Insufficient balance' AS message;

    ELSE
        UPDATE accounts
        SET balance = balance - transfer_amount
        WHERE account_id = sender_id;

        UPDATE accounts
        SET balance = balance + transfer_amount
        WHERE account_id = receiver_id;

        COMMIT;
        SELECT 'Transfer successful' AS message;
    END IF;
END //

DELIMITER ;

CALL transfer_funds(101, 102, 2000);

SELECT * FROM accounts;

CALL transfer_funds(101, 102, 50000);

CALL transfer_funds(103, 102, 1000);

CALL transfer_funds(101, 102, -500);

CALL transfer_funds(101, 999, 1000);

SELECT * FROM accounts;