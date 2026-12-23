# Task 04 – Bank Branch Accounts: DML Operations and Filtering

## Objective

To perform INSERT, UPDATE and DELETE operations on bank account records and retrieve specific accounts using SQL filtering operators.

## 1. Add Opened Date Column

To identify accounts opened during the previous calendar quarter, I added an `opened_date` column to the Accounts table.

```sql
USE bank_branch_accounts;

ALTER TABLE accounts
ADD COLUMN opened_date DATE;
```

## 2. Insert Records

The following query adds a new account. It assumes customer, branch and manager records with IDs 1 already exist.

```sql
INSERT INTO accounts
(account_number, account_type, balance,
 customer_id, branch_id, manager_id, opened_date)
VALUES
('ACC1005', 'Savings', 35000.00, 1, 1, 1, '2026-10-15'),
('ACC1006', 'Current', 60000.00, 1, 1, 1, '2026-11-20'),
('ACC1007', 'Fixed Deposit', 45000.00, 1, 1, 1, '2026-12-05');

SELECT * FROM accounts;
```

## 3. Update Records

I used UPDATE with a WHERE condition to change the balance of a particular account.

```sql
SELECT * FROM accounts
WHERE account_number = 'ACC1005';

UPDATE accounts
SET balance = 40000.00
WHERE account_number = 'ACC1005';

SELECT * FROM accounts
WHERE account_number = 'ACC1005';
```

## 4. Delete Records

The following query removes a specific account using its account number.

```sql
SELECT * FROM accounts
WHERE account_number = 'ACC1007';

DELETE FROM accounts
WHERE account_number = 'ACC1007';

SELECT * FROM accounts
WHERE account_number = 'ACC1007';
```

## 5. Retrieve Accounts Using Operators

### AND

Finds accounts opened in the previous quarter with a balance greater than ₹20,000.

```sql
SET @quarter_start =
    DATE_ADD(
        MAKEDATE(YEAR(CURDATE()), 1),
        INTERVAL ((QUARTER(CURDATE()) - 1) * 3) MONTH
    );

SET @last_quarter_start =
    DATE_SUB(@quarter_start, INTERVAL 3 MONTH);

SELECT *
FROM accounts
WHERE opened_date >= @last_quarter_start
  AND opened_date < @quarter_start
  AND balance > 20000;
```

### OR

Displays accounts that have either a Savings or Current account type.

```sql
SELECT *
FROM accounts
WHERE account_type = 'Savings'
   OR account_type = 'Current';
```

### IN

Finds accounts belonging to selected account types.

```sql
SELECT *
FROM accounts
WHERE account_type IN ('Savings', 'Fixed Deposit');
```

### BETWEEN

Displays accounts with balances between ₹20,000 and ₹50,000.

```sql
SELECT *
FROM accounts
WHERE balance BETWEEN 20000 AND 50000;
```

### LIKE

Finds account numbers that begin with `ACC10`.

```sql
SELECT *
FROM accounts
WHERE account_number LIKE 'ACC10%';
```

## 6. Observations

- INSERT adds new account records.
- UPDATE modifies an existing record when the WHERE condition matches.
- DELETE removes only the selected record.
- AND combines multiple conditions.
- OR checks whether at least one condition is true.
- IN matches values from a specified list.
- BETWEEN checks whether a value falls within a range.
- LIKE searches for a matching text pattern.
- The previous-quarter query uses the current date to calculate the previous calendar quarter automatically.

## Result

INSERT, UPDATE and DELETE operations were performed on the Accounts table. The filtering operators were used to retrieve accounts based on account type, balance, account number and opening date.