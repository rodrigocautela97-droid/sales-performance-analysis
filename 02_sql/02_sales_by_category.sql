/*
Project: Retail Sales Analysis
Goal: Calculate sales per category
*/

SELECT
	ISNULL(category, 'Others') AS category,
	SUM(quantity * unit_price) AS total_revenue,
	COUNT(DISTINCT sale_id) AS total_transactions
FROM
	Sales s
LEFT JOIN
	Products p
	ON p.product_id = s.product_id
GROUP BY
    ISNULL(p.category, 'Others')
ORDER BY
    total_revenue DESC;