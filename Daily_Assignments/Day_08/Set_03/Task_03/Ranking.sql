USE retail_db;

WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        c.category_id,
        c.category_name,
        COALESCE(SUM(ol.quantity), 0) AS total_quantity,
        COALESCE(SUM(ol.quantity * ol.unit_price), 0)
            AS total_sales
    FROM products p
    JOIN categories c
        ON p.category_id = c.category_id
    LEFT JOIN order_lines ol
        ON p.product_id = ol.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        c.category_id,
        c.category_name
),

ranked_products AS (
    SELECT
        product_id,
        product_name,
        category_id,
        category_name,
        total_quantity,
        total_sales,

        ROW_NUMBER() OVER (
            PARTITION BY category_id
            ORDER BY total_sales DESC, product_id
        ) AS sales_rank

    FROM product_sales
)

SELECT
    product_id,
    product_name,
    category_name,
    total_quantity,
    total_sales,
    sales_rank
FROM ranked_products
WHERE sales_rank <= 3
ORDER BY category_id, sales_rank;