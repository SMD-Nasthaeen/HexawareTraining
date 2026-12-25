USE bank_db;

SELECT 'Before Transaction' AS stage;
SELECT * FROM accounts;

DROP PROCEDURE IF EXISTS transfer_with_fee;

DELIMITER //

CREATE PROCEDURE transfer_with_fee()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed' AS message;
    END;

    START TRANSACTION;

    UPDATE accounts
    SET balance = balance - 1000
    WHERE account_id = 101
    AND status = 'ACTIVE'
    AND balance >= 1000;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Debit failed';
    END IF;

    UPDATE accounts
    SET balance = balance + 1000
    WHERE account_id = 102
    AND status = 'ACTIVE';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Credit failed';
    END IF;

    SAVEPOINT transfer_completed;

    SELECT 'After Transfer' AS stage;
    SELECT * FROM accounts;

    UPDATE accounts
    SET balance = balance - 100
    WHERE account_id = 101
    AND balance >= 100;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Fee posting failed';
    END IF;

    SELECT 'After Fee Deduction' AS stage;
    SELECT * FROM accounts;

    ROLLBACK TO SAVEPOINT transfer_completed;

    COMMIT;

    SELECT 'Fee reversed. Transfer successful' AS message;

    SELECT 'Final Balance' AS stage;
    SELECT * FROM accounts;
END //

DELIMITER ;

CALL transfer_with_fee();