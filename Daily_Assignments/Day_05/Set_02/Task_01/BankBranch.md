# Task 01 – Bank Branch Accounts

## 1. Original spreadsheet

The bank maintains customer, account, branch and relationship manager details in a single spreadsheet.

| Customer Name | Address | Account Number | Account Type | Branch | Relationship Manager | Balance |
|---|---|---|---|---|---|---:|
| Arun | Chennai | ACC1001 | Savings | Chennai Main | Ravi | 25000.00 |
| Priya | Coimbatore | ACC1002 | Current | Coimbatore | Kumar | 45000.00 |
| Arun | Chennai | ACC1003 | Fixed Deposit | Chennai Main | Ravi | 50000.00 |
| Karthik | Madurai | ACC1004 | Savings | Madurai | Suresh | 18000.00 |

The same customer, branch and relationship manager details may be repeated when a customer has multiple accounts. This can cause unnecessary duplication and data inconsistencies.

## 2. Anomalies in the original spreadsheet

- **Insertion anomaly:** A new branch or relationship manager cannot be stored independently unless an account record is also added.
- **Update anomaly:** If a branch address or manager's details change, every related row must be updated. Missing a row may result in inconsistent information.
- **Deletion anomaly:** If the only account associated with a customer or branch is deleted, their details may also be lost.

## 3. Functional dependencies

I have assumed that each account belongs to one customer, one branch and one relationship manager. Each account number is unique, and each relationship manager belongs to one branch.

```text
customer_id -> customer_name, address

branch_id -> branch_name, branch_address

manager_id -> manager_name, manager_phone, branch_id

account_id -> account_number, account_type, balance,
              customer_id, branch_id, manager_id

account_number -> account_id, account_type, balance,
                  customer_id, branch_id, manager_id
```

These dependencies help identify the keys and separate the data into related tables.

## 4. Candidate keys and primary keys

A candidate key is a minimal set of attributes that uniquely identifies a record.

| Table | Candidate Key | Primary Key |
|---|---|---|
| Customers | customer_id | customer_id |
| Branches | branch_id | branch_id |
| Relationship Managers | manager_id | manager_id |
| Accounts | account_id, account_number | account_id |

In the Accounts table, both `account_id` and `account_number` uniquely identify an account. I selected `account_id` as the primary key and maintained `account_number` as a UNIQUE key.

## 5. Composite keys

A composite key consists of two or more columns that together uniquely identify a record.

Under the assumption that each account belongs to only one customer, the main four tables do not require composite primary keys.

However, if the bank supports joint accounts, a separate mapping table can be introduced:

```sql
CREATE TABLE account_customers (
    account_id INT,
    customer_id INT,
    PRIMARY KEY (account_id, customer_id),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
```

Here, `(account_id, customer_id)` acts as a composite primary key. It allows multiple customers to be associated with an account without creating duplicate relationships.

## 6. First Normal Form (1NF)

A table satisfies 1NF when:
- Every column contains a single atomic value.
- There are no repeating groups.
- Each record can be uniquely identified.

The original spreadsheet contains individual values in its columns. However, customer, branch and manager information is repeated across account records.

To organise the data, I separated it into Customers, Branches, Relationship Managers and Accounts using unique identifiers.

## 7. Second Normal Form (2NF)

A table satisfies 2NF when:
- It is already in 1NF.
- Every non-key attribute depends on the complete candidate key.
- There are no partial dependencies.

The proposed tables use single-column primary keys. Therefore, partial dependencies on part of a composite primary key do not occur.

The optional `account_customers` mapping table contains only key columns, so it also has no partial dependency involving non-key attributes.

## 8. Third Normal Form (3NF)

A table satisfies 3NF when:
- It is already in 2NF.
- There are no transitive dependencies of non-key attributes on candidate keys.

For example, branch details are determined by `branch_id`, not directly by `manager_id`.

```text
manager_id -> branch_id -> branch_name, branch_address
```

To avoid storing branch information repeatedly in the relationship manager records, I created a separate Branches table.

Customer details and relationship manager details are also maintained independently from account records.

Therefore, the proposed schema satisfies 3NF under the stated assumptions.

## 9. Boyce-Codd Normal Form (BCNF)

BCNF is a stronger form of 3NF. A table is in BCNF when every determinant in a non-trivial functional dependency is a candidate key.

In the proposed design:
- `customer_id` determines customer details.
- `branch_id` determines branch details.
- `manager_id` determines manager details.
- `account_id` and `account_number` uniquely determine account details.

Since every determinant is a candidate key in its respective table, the proposed design satisfies BCNF under the defined functional dependencies.

## 10. Final normalized schema

| Table | Columns | Primary Key | Foreign Keys |
|---|---|---|---|
| customers | customer_id, customer_name, address | customer_id | - |
| branches | branch_id, branch_name, branch_address | branch_id | - |
| relationship_managers | manager_id, manager_name, manager_phone, branch_id | manager_id | branch_id |
| accounts | account_id, account_number, account_type, balance, customer_id, branch_id, manager_id | account_id | customer_id, branch_id, manager_id |

## 11. ER Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ACCOUNTS : owns
    BRANCHES ||--o{ ACCOUNTS : maintains
    BRANCHES ||--o{ RELATIONSHIP_MANAGERS : employs
    RELATIONSHIP_MANAGERS ||--o{ ACCOUNTS : manages

    CUSTOMERS {
        int customer_id PK
        varchar customer_name
        varchar address
    }

    BRANCHES {
        int branch_id PK
        varchar branch_name
        varchar branch_address
    }

    RELATIONSHIP_MANAGERS {
        int manager_id PK
        varchar manager_name
        varchar manager_phone
        int branch_id FK
    }

    ACCOUNTS {
        int account_id PK
        varchar account_number UK
        varchar account_type
        decimal balance
        int customer_id FK
        int branch_id FK
        int manager_id FK
    }
```

## 12. Relationship explanation

| Parent Table | Child Table | Relationship |
|---|---|---|
| Customers | Accounts | One-to-many |
| Branches | Accounts | One-to-many |
| Branches | Relationship Managers | One-to-many |
| Relationship Managers | Accounts | One-to-many |

One customer can have multiple accounts. A branch can maintain multiple accounts and employ multiple relationship managers. A relationship manager can manage multiple accounts.

## Result

The original bank spreadsheet was divided into four related tables to reduce data duplication and avoid insertion, update and deletion anomalies. Candidate keys, primary keys and foreign keys were identified, and the schema was designed to satisfy 3NF and BCNF under the stated assumptions. The ER diagram represents the relationships between the four tables.