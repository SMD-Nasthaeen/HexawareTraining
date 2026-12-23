# Task 05 – SQL vs NoSQL Comparison for Hospital Patient Records

## Objective

To compare SQL and NoSQL databases and identify which type is more suitable for managing hospital patient records.

## SQL vs NoSQL

| Basis | SQL Database | NoSQL Database |
|---|---|---|
| Structure | Stores data in tables with rows and columns. | Stores data as documents, key-value pairs, graphs or column-based records. |
| Consistency | Supports strong consistency and ACID transactions. | Consistency depends on the database; some systems support strong consistency while others use eventual consistency. |
| Scalability | Generally scales vertically by increasing server resources, though horizontal scaling is also possible. | Commonly designed for horizontal scaling across multiple servers. |
| Typical Use | Suitable for structured data and applications requiring reliable transactions. | Suitable for flexible, large-scale or rapidly changing data. |
| Relationships | Uses primary keys, foreign keys and JOIN operations. | Often uses embedded documents or references to connect related data. |
| Schema | Usually follows a predefined schema. | Often supports flexible or schema-less data models. |

## Application to Hospital Patient Records

### SQL – MySQL

For the hospital system, SQL is suitable because patient, doctor, department, visit and billing information have clearly defined relationships.

- Primary and foreign keys maintain relationships between tables.
- Transactions help maintain accuracy during billing and payment operations.
- Constraints prevent invalid data, such as negative bill amounts.
- JOIN operations help retrieve patient visit details and doctors by department.

### NoSQL – MongoDB

A NoSQL database such as MongoDB can store patient information in flexible documents.

- Patient details and related visit information can be stored in a document structure.
- Flexible fields can support changing medical record formats.
- Horizontal scaling can help manage large amounts of data.
- It can be useful when records have different structures or formats.

## Conclusion

Both SQL and NoSQL databases have their own advantages. For this Hospital Patient Records application, I would choose **SQL (MySQL)** because the system contains structured information with clear relationships between patients, doctors, departments, visits and billing. Its foreign keys, constraints and transaction support help maintain data accuracy and consistency.