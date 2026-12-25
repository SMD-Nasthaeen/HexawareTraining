USE bank_db;

CREATE TABLE IF NOT EXISTS monthly_transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    balance_after DECIMAL(12,2) NOT NULL,
    transaction_date DATE NOT NULL,
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
) ENGINE = InnoDB;

INSERT IGNORE INTO monthly_transactions VALUES
(1, 101, 'CREDIT', 10000, 10000, '2026-12-01'),
(2, 101, 'DEBIT', 2000, 8000, '2026-12-05'),
(3, 101, 'CREDIT', 3000, 11000, '2026-12-10'),
(4, 101, 'DEBIT', 1000, 10000, '2026-12-15'),
(5, 101, 'DEBIT', 3000, 7000, '2026-12-20'),
(6, 102, 'CREDIT', 5000, 5000, '2026-12-01'),
(7, 102, 'CREDIT', 2000, 7000, '2026-12-05'),
(8, 102, 'DEBIT', 1000, 6000, '2026-12-10'),
(9, 102, 'CREDIT', 2000, 8000, '2026-12-20');

SELECT * FROM monthly_transactions;

WITH transaction_statement AS (
    SELECT
        transaction_id,
        account_id,
        transaction_date,
        transaction_type,
        amount,
        balance_after,

        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS transaction_no,

        LAG(balance_after) OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS previous_balance

    FROM monthly_transactions
)
SELECT
    account_id,
    transaction_no,
    transaction_date,
    transaction_type,
    amount,
    COALESCE(
        previous_balance,
        CASE
            WHEN transaction_type = 'CREDIT'
            THEN balance_after - amount
            ELSE balance_after + amount
        END
    ) AS previous_balance,
    balance_after AS current_balance
FROM transaction_statement
WHERE transaction_date >= '2026-12-01'
AND transaction_date < '2027-01-01'
ORDER BY account_id, transaction_no;