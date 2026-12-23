# Task 02 – Bank Branch Accounts: Database and Table Creation

## Objective

To create a MySQL database for managing bank customers, branches, relationship managers and accounts using primary keys, foreign keys, UNIQUE and CHECK constraints.

## SQL Implementation

```sql
-- Day 05 - Set 02
-- Task 02 - Create Database and Tables

CREATE DATABASE IF NOT EXISTS bank_branch_accounts;

USE bank_branch_accounts;

-- 1. Customers Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL
) ENGINE = InnoDB;

-- 2. Branches Table
CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    branch_address VARCHAR(255) NOT NULL
) ENGINE = InnoDB;

-- 3. Relationship Managers Table
CREATE TABLE relationship_managers (
    manager_id INT AUTO_INCREMENT PRIMARY KEY,
    manager_name VARCHAR(100) NOT NULL,
    manager_phone VARCHAR(15) NOT NULL,
    branch_id INT NOT NULL,

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE = InnoDB;

-- 4. Accounts Table
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    manager_id INT NOT NULL,

    CHECK (balance >= 0),

    CHECK (account_type IN
        ('Savings', 'Current', 'Fixed Deposit')),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (manager_id)
        REFERENCES relationship_managers(manager_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE = InnoDB;

-- 5. Display Created Tables
SHOW TABLES;

-- 6. Check Table Structures
DESC customers;
DESC branches;
DESC relationship_managers;
DESC accounts;

-- 7. Verify Account Constraints
SHOW CREATE TABLE accounts;
```

## Data Type Justification

| Data type | Used for | Reason |
|---|---|---|
| INT | Primary and foreign keys | Stores numeric identifiers and supports AUTO_INCREMENT. |
| VARCHAR(100) | Names | Stores variable-length names. |
| VARCHAR(255) | Addresses | Allows longer address values. |
| VARCHAR(20) | Account number | Supports alphanumeric values and leading zeros. |
| VARCHAR(15) | Phone number | Supports country codes and leading zeros. |
| DECIMAL(15,2) | Account balance | Stores monetary values accurately with two decimal places. |

### Constraints Used

- **PRIMARY KEY:** Uniquely identifies each record.
- **AUTO_INCREMENT:** Generates IDs automatically.
- **UNIQUE:** Prevents duplicate account numbers.
- **NOT NULL:** Ensures mandatory values are provided.
- **CHECK:** Prevents negative balances and invalid account types.
- **FOREIGN KEY:** Maintains relationships between tables.
- **DEFAULT:** Assigns zero when no initial balance is provided.
- **ON DELETE RESTRICT:** Prevents deleting parent records that are referenced.
- **ON UPDATE CASCADE:** Updates related foreign key values when a parent key changes.

## Result

The `bank_branch_accounts` database was created with four tables: customers, branches, relationship_managers and accounts. Primary keys, foreign keys, UNIQUE and CHECK constraints were added to maintain data integrity.