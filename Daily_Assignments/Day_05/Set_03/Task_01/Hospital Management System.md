# Task 01 – Hospital Management System: Normalization to 3NF

## Objective

To normalize the hospital management data into Third Normal Form (3NF) by separating Patient, Doctor, Department, Visit and Billing details. This helps reduce data redundancy and maintain data consistency.

## 1. Original Unnormalized Relation

Initially, patient, doctor, department, visit and billing details are maintained together in a single table.

| Patient ID | Patient Name | Doctor ID | Doctor Name | Department | Visit ID | Visit Date | Diagnosis | Bill ID | Amount |
|---|---|---|---|---|---|---|---|---|---:|
| P101 | Arun | D01 | Dr. Kumar | Cardiology | V001 | 2026-12-01 | Chest pain | B001 | 1500 |
| P102 | Priya | D02 | Dr. Meena | Neurology | V002 | 2026-12-02 | Headache | B002 | 1000 |
| P101 | Arun | D01 | Dr. Kumar | Cardiology | V003 | 2026-12-10 | Follow-up | B003 | 500 |
| P103 | Rahul | D02 | Dr. Meena | Neurology | V004 | 2026-12-12 | Migraine | B004 | 1200 |

The same patient, doctor and department information is repeated whenever a patient visits the hospital again. This can cause unnecessary duplication and data maintenance problems.

## 2. Anomalies in the Original Table

- **Insertion anomaly:** Doctor or department details cannot be stored independently unless a visit record is also entered.
- **Update anomaly:** If a doctor's name or department changes, multiple records may need to be updated.
- **Deletion anomaly:** Deleting the only visit of a patient or doctor may accidentally remove their other details from the table.

## 3. Functional Dependencies

The following functional dependencies are considered:

```text
patient_id -> patient_name

doctor_id -> doctor_name, department_id

department_id -> department_name

visit_id -> patient_id, doctor_id, visit_date, diagnosis

bill_id -> visit_id, bill_date, amount, payment_status
```

Assumptions:
- Each patient has a unique patient ID.
- Each doctor belongs to one department.
- A patient can have multiple visits.
- A doctor can attend multiple visits.
- Each visit has at most one billing record in this design.
- Each billing record belongs to one visit.

## 4. First Normal Form (1NF)

In 1NF, every column should contain atomic values, and each row must be uniquely identifiable.

The original table contains individual values in each column. I use `visit_id` as the primary key because each visit represents a separate hospital appointment.

```text
hospital_records(
    visit_id, patient_id, patient_name,
    doctor_id, doctor_name, department_id,
    department_name, visit_date, diagnosis,
    bill_id, bill_date, amount, payment_status
)

PK: visit_id
```

The table satisfies 1NF, but patient, doctor and department details are repeated across multiple visits.

## 5. Second Normal Form (2NF)

In 2NF, the table must already satisfy 1NF, and every non-key attribute must depend on the complete candidate key.

Since `visit_id` is a single-column primary key, there are no partial dependencies on a part of that key. However, patient, doctor and department information are repeated and depend on their own identifiers.

To organize the data, I separated the patient, doctor and visit details into different tables.

```text
PATIENT(
    patient_id,
    patient_name
)
PK: patient_id

DOCTOR(
    doctor_id,
    doctor_name,
    department_id,
    department_name
)
PK: doctor_id

VISIT(
    visit_id,
    patient_id,
    doctor_id,
    visit_date,
    diagnosis
)
PK: visit_id
FK: patient_id -> PATIENT(patient_id)
FK: doctor_id -> DOCTOR(doctor_id)
```

This removes repeated patient and doctor details from the visit records. However, the department name is still stored in the Doctor table, creating a transitive dependency.

## 6. Third Normal Form (3NF)

In 3NF, the table must satisfy 2NF and should not contain transitive dependencies between non-key attributes.

In the Doctor table, the department name depends on the department ID, rather than directly on the doctor ID.

```text
doctor_id -> department_id
department_id -> department_name
```

To remove this transitive dependency, I created a separate Department table.

I also separated billing details into their own table because billing information belongs to a visit and should be maintained independently.

### Final Normalized Tables

**1. Patient**

Stores the basic details of each patient.

```text
PATIENT(
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100)
)
```

**2. Department**

Stores the hospital department information.

```text
DEPARTMENT(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
)
```

**3. Doctor**

Stores doctor details and the department to which each doctor belongs.

```text
DOCTOR(
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES DEPARTMENT(department_id)
)
```

**4. Visit**

Stores patient visits, including the assigned doctor, date and diagnosis.

```text
VISIT(
    visit_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    visit_date DATE,
    diagnosis VARCHAR(255),
    FOREIGN KEY (patient_id)
        REFERENCES PATIENT(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES DOCTOR(doctor_id)
)
```

**5. Billing**

Stores the billing information associated with each visit.

```text
BILLING(
    bill_id INT PRIMARY KEY,
    visit_id INT UNIQUE,
    bill_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(30),
    FOREIGN KEY (visit_id)
        REFERENCES VISIT(visit_id)
)
```

## 7. Final Schema Summary

| Table | Primary Key | Foreign Key |
|---|---|---|
| Patient | patient_id | - |
| Department | department_id | - |
| Doctor | doctor_id | department_id |
| Visit | visit_id | patient_id, doctor_id |
| Billing | bill_id | visit_id |

## 8. ER Diagram

The following ER diagram represents the relationships between the five normalized tables.

```mermaid
erDiagram
    PATIENT ||--o{ VISIT : attends
    DOCTOR ||--o{ VISIT : handles
    DEPARTMENT ||--o{ DOCTOR : contains
    VISIT ||--o| BILLING : generates

    PATIENT {
        int patient_id PK
        varchar patient_name
    }

    DEPARTMENT {
        int department_id PK
        varchar department_name
    }

    DOCTOR {
        int doctor_id PK
        varchar doctor_name
        int department_id FK
    }

    VISIT {
        int visit_id PK
        int patient_id FK
        int doctor_id FK
        date visit_date
        varchar diagnosis
    }

    BILLING {
        int bill_id PK
        int visit_id FK
        date bill_date
        decimal amount
        varchar payment_status
    }
```

## 9. ER Diagram Relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| Patient | Visit | One-to-many |
| Doctor | Visit | One-to-many |
| Department | Doctor | One-to-many |
| Visit | Billing | One-to-zero-or-one |

A patient can attend multiple visits, and a doctor can handle multiple visits. Each doctor belongs to one department. A visit may have one billing record, while a billing record must belong to a visit.

## Conclusion

By decomposing the original hospital records into five separate tables, I removed unnecessary data repetition and transitive dependencies. Primary and foreign keys maintain the relationships between the tables. The final schema satisfies 3NF under the stated assumptions and makes patient, doctor, department, visit and billing information easier to manage.