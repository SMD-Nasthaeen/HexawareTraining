# Task 03 – Database and Table Management

## Objective

To create a user-defined database, rename an existing table, and demonstrate how to drop and recreate a database using MySQL commands.

## 1. Create a User-Defined Database

I created a separate database named `hospital_lab_demo` for practising database management operations.

```sql
CREATE DATABASE IF NOT EXISTS hospital_lab_demo;

SHOW DATABASES;

USE hospital_lab_demo;
```

**Observation:** The database was created successfully and can be selected for further operations.

## 2. Create a Sample Table

I created a temporary table named `patient_details` to demonstrate the table renaming operation.

```sql
CREATE TABLE patient_details (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT
);

SHOW TABLES;

DESC patient_details;
```

## 3. Rename the Table

I renamed `patient_details` to `hospital_patients`.

```sql
RENAME TABLE patient_details
TO hospital_patients;

SHOW TABLES;

DESC hospital_patients;
```

**Observation:** The table name was changed successfully. Its structure and existing records are retained after renaming.

## 4. Drop the Database

I removed the demonstration database using the DROP DATABASE command.

```sql
DROP DATABASE hospital_lab_demo;

SHOW DATABASES;
```

**Observation:** The database and all tables stored inside it are removed.

## 5. Recreate the Database

I created the same database again after dropping it.

```sql
CREATE DATABASE hospital_lab_demo;

SHOW DATABASES;

USE hospital_lab_demo;

SHOW TABLES;
```

**Observation:** The database was created again, but the previously created table is no longer available because dropping the database removed its contents.

## 6. What Happens to the Database Files?

- When a database is created, MySQL creates the required storage structures on the server.
- Renaming a table changes its name while retaining its data.
- Dropping a database removes its tables and associated database data from MySQL's storage.
- Recreating the database creates a fresh, empty database.
- Deleted database contents cannot be recovered through the CREATE DATABASE command. A backup is needed to restore them.

## Result

The database creation, table renaming, database deletion and recreation operations were performed using MySQL. The results were verified using SHOW DATABASES, SHOW TABLES and DESC.

**Note:** I used a separate demonstration database so that the main `hospital_records` database created in Task 02 remains safe.