USE retail_db;

CREATE TABLE IF NOT EXISTS monthly_sales (
    sales_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    sales_month DATE NOT NULL,
    sales_amount DECIMAL(12,2) NOT NULL,
    UNIQUE (product_id, sales_month),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
) ENGINE = InnoDB;

INSERT IGNORE INTO monthly_sales
(product_id, sales_month, sales_amount)
VALUES
(101, '2026-09-01', 100000),
(101, '2026-10-01', 150000),
(101, '2026-11-01', 120000),
(101, '2026-12-01', 200000),

(102, '2026-09-01', 75000),
(102, '2026-10-01', 90000),
(102, '2026-11-01', 105000),
(102, '2026-12-01', 120000),

(201, '2026-09-01', 8000),
(201, '2026-10-01', 12000),
(201, '2026-11-01', 10000),
(201, '2026-12-01', 16000),

(301, '2026-09-01', 12000),
(301, '2026-10-01', 18000),
(301, '2026-11-01', 15000),
(301, '2026-12-01', 24000);

WITH sales_comparison AS (
    SELECT
        p.product_id,
        p.product_name,
        m.sales_month,
        m.sales_amount,

        LAG(m.sales_amount) OVER (
            PARTITION BY p.product_id
            ORDER BY m.sales_month
        ) AS previous_month_sales,

        LEAD(m.sales_amount) OVER (
            PARTITION BY p.product_id
            ORDER BY m.sales_month
        ) AS next_month_sales

    FROM monthly_sales m
    JOIN products p
        ON m.product_id = p.product_id
)

SELECT
    product_id,
    product_name,
    DATE_FORMAT(sales_month, '%Y-%m') AS sales_month,
    sales_amount,
    previous_month_sales,
    next_month_sales,

    sales_amount - previous_month_sales
        AS monthly_change,

    ROUND(
        (sales_amount - previous_month_sales)
        * 100.0 / NULLIF(previous_month_sales, 0),
        2
    ) AS growth_percentage

FROM sales_comparison
ORDER BY product_id, sales_month;