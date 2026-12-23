# Task 05 – Exploring MySQL System Databases

## Objective

To explore the MySQL system databases and retrieve information about the tables created in the `retail_inventory` database.

## System databases

| Database | Purpose |
|---|---|
| information_schema | Stores metadata about databases, tables, columns and constraints. |
| mysql | Maintains user accounts, privileges and server-related information. |
| performance_schema | Collects server performance and runtime statistics. |
| sys | Provides simplified views for analysing performance and database activity. |

## Table information

I used the `information_schema.TABLES` view to retrieve the table names, storage engines and row counts from my database.

The query filters the results using `TABLE_SCHEMA = 'retail_inventory'`.

## Expected tables

| Table Name | Engine |
|---|---|
| categories | InnoDB |
| suppliers | InnoDB |
| warehouses | InnoDB |
| products | InnoDB |
| inventory | InnoDB |

The row count depends on the records inserted in Task 03 and deleted in Task 04. For InnoDB, `TABLE_ROWS` is an approximate count rather than an exact count.

## Result

The system databases were explored successfully. The `information_schema` database was used to retrieve metadata about the five tables in `retail_inventory`, including their storage engines and estimated row counts.