# Task 01 – Retail Inventory Management

## Original Spreadsheet

The retailer stores product, supplier and warehouse information in a single spreadsheet, including the available stock quantity and reorder level.

| SKU | Product Name | Category | Supplier Name | Supplier Phone | Warehouse | Quantity | Reorder Level |
|---|---|---|---|---|---|---:|---:|
| P101 | Laptop | Electronics | ABC Traders | 9876543210 | Chennai | 20 | 5 |
| P101 | Laptop | Electronics | ABC Traders | 9876543210 | Coimbatore | 30 | 10 |
| P102 | Mouse | Electronics | ABC Traders | 9876543210 | Chennai | 50 | 15 |
| P103 | Chair | Furniture | XYZ Traders | 9123456780 | Madurai | 15 | 5 |

From the given records, I observed that product and supplier details are repeated when the same product is stored in different warehouses. This creates unnecessary data duplication and makes data maintenance difficult.

## Anomalies in the Original Spreadsheet

- **Insertion anomaly:** Adding a new supplier independently is difficult because the supplier details are stored along with product and stock information. We may need to insert unnecessary or empty values.
- **Update anomaly:** If ABC Traders changes its phone number, every record associated with that supplier must be updated. If one record is missed, inconsistent information may be stored.
- **Deletion anomaly:** If P103 is deleted, XYZ Traders' information may also be lost because it is the only product associated with that supplier in the given example.

## Functional Dependencies

For this database design, I have considered that each product belongs to one category and is supplied by one supplier. Supplier names are unique in the original data, warehouse names identify individual warehouses, and reorder levels are maintained separately for each warehouse.

Since the same product can be available in multiple warehouses, SKU alone cannot uniquely identify a stock record. Therefore, I use `(sku, warehouse)` as the composite primary key in the original relation.

```text
sku -> product_name, category, supplier_name
supplier_name -> supplier_phone
(sku, warehouse) -> quantity, reorder_level
```

## First Normal Form (1NF)

In First Normal Form, every column should contain a single value, and each row must be uniquely identifiable.

The given spreadsheet already contains individual values in each column. By combining SKU and warehouse as the primary key, the original relation satisfies 1NF.

```text
retail_inventory(sku, warehouse, product_name, category,
                 supplier_name, supplier_phone, quantity, reorder_level)

PK: (sku, warehouse)
```

## Second Normal Form (2NF)

In Second Normal Form, every non-key attribute must depend on the complete primary key and not just a part of it.

Here, product name, category and supplier details depend only on SKU, whereas quantity and reorder level depend on both SKU and warehouse. To remove this partial dependency, I separated the original relation into two tables.

```text
products(sku, product_name, category, supplier_name, supplier_phone)
PK: sku

inventory(sku, warehouse, quantity, reorder_level)
PK: (sku, warehouse)
FK: sku -> products(sku)
```

This separation avoids repeating product information for every warehouse. However, supplier phone details are still repeated for products belonging to the same supplier.

## Third Normal Form (3NF)

Third Normal Form requires removing transitive dependencies, where a non-key attribute depends on another non-key attribute.

In the products table, supplier phone number depends on supplier name, and supplier name is associated with SKU.

```text
sku -> supplier_name -> supplier_phone
```

To eliminate this dependency, I moved supplier information into a separate Supplier table and connected it to the Product table using `supplier_id`.

I also created separate Category and Warehouse tables to maintain their information independently and avoid repeated values. These are additional design improvements that make the database easier to maintain.

## Final Normalised Schema

| Table | Columns | Primary Key | Foreign Keys |
|---|---|---|---|
| CATEGORY | category_id, category_name | category_id | - |
| SUPPLIER | supplier_id, supplier_name, supplier_phone | supplier_id | - |
| WAREHOUSE | warehouse_id, warehouse_name, location | warehouse_id | - |
| PRODUCT | product_id, sku, product_name, category_id, supplier_id | product_id | category_id, supplier_id |
| INVENTORY | inventory_id, product_id, warehouse_id, quantity, reorder_level | inventory_id | product_id, warehouse_id |

## ER Diagram Relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| CATEGORY | PRODUCT | One-to-many |
| SUPPLIER | PRODUCT | One-to-many |
| PRODUCT | INVENTORY | One-to-many |
| WAREHOUSE | INVENTORY | One-to-many |

A product can be available in multiple warehouses, and each warehouse can store multiple products. The Inventory table is used to connect Product and Warehouse and maintain the stock quantity and reorder level for each product at each location.

The ER diagram is created in MySQL Workbench using the Reverse Engineer option after creating the database tables in Task 02.

## Conclusion

By dividing the original spreadsheet into five related tables, I reduced duplicate information and removed partial and transitive dependencies. Supplier and category details can now be maintained independently, while stock information is managed separately for each warehouse. The final database structure follows 3NF under the assumptions mentioned above.