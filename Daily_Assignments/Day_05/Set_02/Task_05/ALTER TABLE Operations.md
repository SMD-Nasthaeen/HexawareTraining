# Task 05 – Bank Branch Accounts: ALTER TABLE Operations

## Objective

To modify the existing database structure using ALTER TABLE by adding a new column, renaming a table and dropping a constraint.

## 1. Add a KYC Status Column

I added a `kyc_status` column to the Accounts table to maintain the verification status of each account.

```sql
USE bank_branch_accounts;

ALTER TABLE accounts
ADD COLUMN kyc_status VARCHAR(20)
NOT NULL DEFAULT 'PENDING';

-- Verify the new column
DESC accounts;

SELECT account_number, kyc_status
FROM accounts;
```

**Observation:** The new column is added successfully. Existing records receive the default value `PENDING`.

## 2. Rename a Table

I renamed the `relationship_managers` table to `bank_relationship_managers`.

```sql
RENAME TABLE relationship_managers
TO bank_relationship_managers;

-- Verify the renamed table
SHOW TABLES;

-- Display the table structure
DESC bank_relationship_managers;
```

**Observation:** The table name changes, but the existing records and table structure are retained. MySQL updates the associated InnoDB foreign key references when the table is renamed.

## 3. Drop a Constraint

I used `SHOW CREATE TABLE` to identify the automatically generated name of the account type CHECK constraint.

```sql
SHOW CREATE TABLE accounts;
```

In the Task 02 script, the balance CHECK constraint was created first and the account type CHECK constraint second. MySQL normally names them `accounts_chk_1` and `accounts_chk_2`, respectively.

I removed the account type CHECK constraint using:

```sql
ALTER TABLE accounts
DROP CHECK accounts_chk_2;

-- Verify the updated table definition
SHOW CREATE TABLE accounts;
```

**Observation:** The account type CHECK constraint is removed. The other constraints, including the primary key, foreign keys, UNIQUE account number and balance CHECK constraint, remain unchanged.

## 4. Summary of ALTER TABLE Operations

| Operation | SQL Command | Effect |
|---|---|---|
| Add column | ADD COLUMN | Adds `kyc_status` to Accounts. |
| Rename table | RENAME TABLE | Changes the table name while retaining its records. |
| Drop constraint | DROP CHECK | Removes the selected account type validation rule. |

## Result

The ALTER TABLE operations were performed successfully. A KYC status column was added to the Accounts table, the Relationship Managers table was renamed, and the account type CHECK constraint was removed. The effects were verified using DESC, SHOW TABLES and SHOW CREATE TABLE.