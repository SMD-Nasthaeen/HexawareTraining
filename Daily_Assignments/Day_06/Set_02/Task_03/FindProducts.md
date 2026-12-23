Task 3 -  Find Products Whose Claim Ratio Is Above 60%
Objective
To use GROUP BY and HAVING clauses to identify insurance products whose claim ratio is greater than 60%.
SQL Query
SELECT
    p.product_id,
    p.product_name,
    SUM(pl.premium) AS total_premium,
    COALESCE(SUM(cl.claim_amount), 0) AS total_claims,
    ROUND(
        COALESCE(SUM(cl.claim_amount), 0) * 100.0 /
        SUM(pl.premium), 2
    ) AS claim_ratio_percentage
FROM products p
JOIN policies pl
ON p.product_id = pl.product_id
LEFT JOIN claims cl
ON pl.policy_id = cl.policy_id
GROUP BY p.product_id, p.product_name
HAVING
    COALESCE(SUM(cl.claim_amount), 0) * 100.0 /
    SUM(pl.premium) > 60;


Explanation
- JOIN connects the products and policies tables.
- LEFT JOIN includes policies even if they do not have claims.
- SUM() calculates the total premium and claim amount.
- COALESCE() replaces NULL claim values with zero.
- GROUP BY groups records based on insurance products.
- HAVING filters products whose claim ratio is greater than 60%.
Claim Ratio Formula
\[
\text{Claim Ratio} =
\frac{\text{Total Claims}}{\text{Total Premium}} \times 100
\]

Expected Result
Product ID	Product Name	Total Premium	Total Claims	Claim Ratio
No rows	No products above 60%	-	-	-
Explanation of Result: Based on the sample data, none of the insurance products have a claim ratio greater than 60%. Therefore, the query returns an empty result.
Conclusion
In this task, GROUP BY and HAVING clauses were used to identify insurance products with a claim ratio above 60%. Aggregate functions such as SUM() were used to calculate premiums and claims. This query helps insurance companies identify products with high claim ratios and monitor their financial performance.