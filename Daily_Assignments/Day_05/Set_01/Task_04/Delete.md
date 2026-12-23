

USE retail_inventory;

-- 1. View supplier details before updating
SELECT * FROM suppliers
WHERE supplier_name = 'ABC Traders';

-- 2. Update supplier phone number
UPDATE suppliers
SET supplier_phone = '9876500000'
WHERE supplier_name = 'ABC Traders';

-- 3. View supplier details after updating
SELECT * FROM suppliers
WHERE supplier_name = 'ABC Traders';


-- 4. View discontinued product before deletion
SELECT * FROM products
WHERE sku = 'P110';

-- 5. View its inventory details
SELECT * FROM inventory
WHERE sku = 'P110';

-- 6. Delete related inventory records first
DELETE FROM inventory
WHERE sku = 'P110';

-- 7. Delete the discontinued product
DELETE FROM products
WHERE sku = 'P110';

-- 8. Verify product deletion
SELECT * FROM products
WHERE sku = 'P110';

-- 9. Verify inventory deletion
SELECT * FROM inventory
WHERE sku = 'P110';

-- 10. Display remaining products
SELECT * FROM products;

-- 11. Display remaining inventory
SELECT * FROM inventory;
