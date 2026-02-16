/*
Project: Retail Sales Analysis
Goal: Calculate total monthly revenue, transactions, and products sold.
*/

SELECT 
    DATEFROMPARTS(YEAR(sale_date), MONTH(sale_date), 1) AS month,
    SUM(quantity * unit_price) AS total_revenue,
    COUNT(DISTINCT sale_id) AS total_transactions,
    SUM(quantity) AS products_sold
FROM
    Sales
GROUP BY
    YEAR(sale_date),
    MONTH(sale_date)
ORDER BY
    YEAR(sale_date),
    MONTH(sale_date);