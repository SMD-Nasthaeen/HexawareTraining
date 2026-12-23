Task 4 – Using INNER JOIN, LEFT JOIN and CROSS JOIN
Objective
To understand and use INNER JOIN, LEFT JOIN and CROSS JOIN to retrieve related information from multiple insurance database tables.
1. INNER JOIN
SQL Query
SELECT
    pl.policy_id,
    c.customer_name,
    p.product_name,
    pl.premium
FROM policies pl
INNER JOIN customers c
ON pl.customer_id = c.customer_id
INNER JOIN products p
ON pl.product_id = p.product_id;


Explanation
- INNER JOIN returns only matching records from both tables.
- It connects policies with customer and product information.
- It is useful when complete customer and product details are required for every policy.
Expected Result
Policy ID	Customer Name	Product Name	Premium
1001	Arun Kumar	Motor Insurance	12000
1002	Arun Kumar	Health Insurance	18000
1003	Bala Raj	Motor Insurance	15000
1004	Bala Raj	Life Insurance	25000
1005	Charan Das	Health Insurance	16000
1006	Divya Sri	Motor Insurance	10000
1007	Ezhil Maran	Life Insurance	30000
1008	Charan Das	Motor Insurance	14000
2. LEFT JOIN
SQL Query
SELECT
    pl.policy_id,
    p.product_name,
    pl.premium,
    cl.claim_id,
    cl.claim_amount
FROM policies pl
LEFT JOIN claims cl
ON pl.policy_id = cl.policy_id
JOIN products p
ON pl.product_id = p.product_id
ORDER BY pl.policy_id;


Explanation
- LEFT JOIN returns all records from the policies table.
- Matching claim details are displayed when available.
- If a policy has no claim, the claim columns display NULL.
- It is useful for identifying policies with and without claims.
Expected Result
Policy ID	Product Name	Premium	Claim ID	Claim Amount
1001	Motor Insurance	12000	5001	3000
1002	Health Insurance	18000	NULL	NULL
1003	Motor Insurance	15000	5002	6000
1004	Life Insurance	25000	NULL	NULL
1005	Health Insurance	16000	5003	8000
1006	Motor Insurance	10000	NULL	NULL
1007	Life Insurance	30000	5004	5000
1008	Motor Insurance	14000	5005	2000
3. CROSS JOIN
SQL Query
SELECT
    c.customer_name,
    p.product_name
FROM customers c
CROSS JOIN products p;


Explanation
- CROSS JOIN combines every customer with every product.
- It does not require a matching condition.
- It produces all possible customer and insurance product combinations.
- It is useful for preparing marketing lists and analysing possible product offers.
Expected Result
Customer Name	Product Name
Arun Kumar	Motor Insurance
Arun Kumar	Health Insurance
Arun Kumar	Life Insurance
Bala Raj	Motor Insurance
Bala Raj	Health Insurance
Bala Raj	Life Insurance
Charan Das	Motor Insurance
Charan Das	Health Insurance
Charan Das	Life Insurance
Divya Sri	Motor Insurance
Divya Sri	Health Insurance
Divya Sri	Life Insurance
Ezhil Maran	Motor Insurance
Ezhil Maran	Health Insurance
Ezhil Maran	Life Insurance
Total Records: 5 × 3 = 15 combinations.
Difference Between Joins
Join Type	Purpose
INNER JOIN	Returns only matching records from both tables.
LEFT JOIN	Returns all records from the left table and matching records from the right table.
CROSS JOIN	Returns all possible combinations of records from both tables.