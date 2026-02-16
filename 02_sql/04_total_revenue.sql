/*
Project: Retail Sales Analysis
Goal 4: Calculate total revenue
*/

SELECT
	SUM(quantity * unit_price) AS total_revenue

FROM
	sales