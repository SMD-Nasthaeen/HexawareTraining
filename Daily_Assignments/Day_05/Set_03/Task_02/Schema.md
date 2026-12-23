# Task 02 – Hospital Patient Records: Create Schema with Constraints

## Objective

To create the hospital database schema with appropriate primary keys, foreign keys and constraints. The design ensures valid visit dates, prevents negative billing amounts and sets the default billing status to `OPEN`.

## 1. Create Database

```sql
CREATE DATABASE IF NOT EXISTS hospital_records;
USE hospital_records;
```

## 2. Create Department Table

This table stores the different departments available in the hospital.

```sql
CREATE TABLE Department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
```

## 3. Create Patient Table

This table maintains the basic information of patients.

```sql
CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(255)
);
```

## 4. Create Doctor Table

Each doctor is associated with a department using a foreign key.

```sql
CREATE TABLE Doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);
```

## 5. Create Visit Table

This table records patient visits, including the assigned doctor, visit date and diagnosis.

```sql
CREATE TABLE Visit (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255),
    prescription TEXT,
    FOREIGN KEY (patient_id)
        REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES Doctor(doctor_id)
);
```

## 6. Create Billing Table

This table stores the bill amount and payment status for each visit.

```sql
CREATE TABLE Billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    FOREIGN KEY (visit_id)
        REFERENCES Visit(visit_id),
    CONSTRAINT chk_bill_amount
        CHECK (bill_amount >= 0)
);
```

## 7. Validate Visit Dates

A visit date must not be NULL or a future date. The following triggers enforce this rule.

```sql
DELIMITER //

CREATE TRIGGER check_visit_date_insert
BEFORE INSERT ON Visit
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END //

CREATE TRIGGER check_visit_date_update
BEFORE UPDATE ON Visit
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END //

DELIMITER ;
```

## 8. Verify the Database and Tables

```sql
SHOW TABLES;

DESC Department;
DESC Patient;
DESC Doctor;
DESC Visit;
DESC Billing;

SHOW CREATE TABLE Billing;
SHOW TRIGGERS;
```

## 9. Constraint Summary

| Constraint | Table | Purpose |
|---|---|---|
| PRIMARY KEY | All tables | Uniquely identifies each record. |
| FOREIGN KEY | Doctor, Visit, Billing | Maintains relationships between tables. |
| NOT NULL | Patient, Doctor, Visit, Billing | Prevents missing required values. |
| UNIQUE | Department, Billing | Prevents duplicate department names and multiple bills for one visit. |
| CHECK | Billing | Prevents negative bill amounts. |
| DEFAULT | Billing | Automatically sets the status to `OPEN`. |
| TRIGGER | Visit | Prevents future visit dates. |

## Result

The hospital database was created with five related tables. Primary and foreign keys maintain data relationships, the billing constraint prevents negative amounts, and the default status is automatically set to `OPEN`. Triggers ensure that future visit dates cannot be inserted or updated.