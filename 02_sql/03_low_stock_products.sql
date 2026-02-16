/*
Project: Retail Sales Analysis
Goal 3: Calculate products with low stock
*/

SELECT
	product_id,
	stock_quantity
FROM
	Inventory
WHERE
	stock_quantity <= 20
