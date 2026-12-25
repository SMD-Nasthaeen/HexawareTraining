USE retail_db;

SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.stock,

    (
        SELECT ROUND(AVG(p2.stock), 2)
        FROM products p2
        WHERE p2.category_id = p.category_id
    ) AS average_stock

FROM products p

JOIN categories c
ON p.category_id = c.category_id

WHERE p.stock < (
    SELECT AVG(p2.stock)
    FROM products p2
    WHERE p2.category_id = p.category_id
)

ORDER BY p.category_id, p.stock;