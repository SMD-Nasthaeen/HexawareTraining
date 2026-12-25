USE bank_db;

SELECT 'Before Transaction' AS stage;

SELECT * FROM accounts;

DROP PROCEDURE IF EXISTS demonstrate_rollback;

DELIMITER //

CREATE PROCEDURE demonstrate_rollback()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;

        SELECT 'Transaction failed. Rollback successful' AS message;

        SELECT 'After Rollback' AS stage;

        SELECT * FROM accounts;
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

    SELECT 'After Debit - Before Rollback' AS stage;

    SELECT * FROM accounts;

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Deliberate failure after debit';

    UPDATE accounts
    SET balance = balance + 1000
    WHERE account_id = 102;

    COMMIT;
END //

DELIMITER ;

CALL demonstrate_rollback();

SELECT * FROM accounts;