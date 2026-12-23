# Task 04 – Hospital Patient Records: Insert, Update, Delete and Retrieve Data

## Objective

To insert sample patient, doctor, department, visit and billing records, perform update and delete operations, and retrieve patients visited during a particular month and doctors belonging to a selected department.

## 1. Select the Database

```sql
USE hospital_records;
```

## 2. Insert Department Records

```sql
INSERT INTO Department (department_id, department_name)
VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Orthopaedics');
```

## 3. Insert Patient Records

```sql
INSERT INTO Patient (patient_id, patient_name, address)
VALUES
(101, 'Arun', 'Coimbatore'),
(102, 'Priya', 'Chennai'),
(103, 'Rahul', 'Madurai'),
(104, 'Divya', 'Salem');
```

## 4. Insert Doctor Records

```sql
INSERT INTO Doctor (doctor_id, doctor_name, department_id)
VALUES
(201, 'Dr. Kumar', 1),
(202, 'Dr. Meena', 2),
(203, 'Dr. Ravi', 3);
```

## 5. Insert Visit Records

```sql
INSERT INTO Visit
(visit_id, patient_id, doctor_id, visit_date, diagnosis, prescription)
VALUES
(301, 101, 201, '2026-12-02', 'Chest Pain', 'ECG and medication'),
(302, 102, 202, '2026-12-05', 'Headache', 'Rest and medication'),
(303, 101, 201, '2026-12-15', 'Regular Checkup', 'Continue medication'),
(304, 103, 203, '2026-11-20', 'Knee Pain', 'Physiotherapy'),
(305, 104, 202, '2026-12-18', 'Migraine', 'Prescribed medication');
```

## 6. Insert Billing Records

```sql
INSERT INTO Billing
(bill_id, visit_id, bill_amount, status)
VALUES
(401, 301, 1500.00, 'PAID'),
(402, 302, 1000.00, 'OPEN'),
(403, 303, 500.00, 'PAID'),
(404, 304, 2000.00, 'OPEN'),
(405, 305, 1200.00, 'PAID');
```

The billing table uses the default status `OPEN` when the status column is not supplied.

## 7. Update Patient Information

I updated the address of patient 101.

```sql
UPDATE Patient
SET address = 'Chennai'
WHERE patient_id = 101;

SELECT * FROM Patient
WHERE patient_id = 101;
```

**Observation:** The address of the selected patient was updated successfully.

## 8. Update Billing Information

I changed the payment status of bill 402 from `OPEN` to `PAID`.

```sql
UPDATE Billing
SET status = 'PAID'
WHERE bill_id = 402;

SELECT * FROM Billing
WHERE bill_id = 402;
```

**Observation:** The billing status was updated successfully.

## 9. Delete a Sample Patient Record

I inserted a temporary patient record and deleted it to demonstrate the DELETE operation without affecting the visit records.

```sql
INSERT INTO Patient (patient_id, patient_name, address)
VALUES (105, 'Karthik', 'Erode');

DELETE FROM Patient
WHERE patient_id = 105;

SELECT * FROM Patient;
```

**Observation:** The temporary patient record was deleted successfully. The record had no associated visit, so the foreign key constraint did not prevent deletion.

## 10. Retrieve Patients Who Visited in December 2026

I used a date range to retrieve patients who visited the hospital during December 2026.

```sql
SELECT DISTINCT
    p.patient_id,
    p.patient_name,
    p.address
FROM Patient p
JOIN Visit v
    ON p.patient_id = v.patient_id
WHERE v.visit_date >= '2026-12-01'
  AND v.visit_date < '2027-01-01';
```

**Observation:** The query displays each patient who had at least one visit during December 2026 without repeating patients who visited more than once.

## 11. Retrieve Doctors by Department

I used a JOIN between the Doctor and Department tables to display doctors working in each department.

```sql
SELECT
    d.doctor_id,
    d.doctor_name,
    dep.department_name
FROM Doctor d
JOIN Department dep
    ON d.department_id = dep.department_id
ORDER BY dep.department_name, d.doctor_name;
```

**Observation:** The query displays doctor names along with their respective department names.

## 12. Verify the Records

```sql
SELECT * FROM Department;

SELECT * FROM Patient;

SELECT * FROM Doctor;

SELECT * FROM Visit;

SELECT * FROM Billing;
```

## Result

Sample records were inserted into all five hospital tables. Patient and billing information were updated, a temporary patient record was deleted, and SELECT queries were used to retrieve patients visited during December 2026 and doctors according to their departments. Foreign key relationships helped maintain data consistency.