/*
Project: Retail Sales Analysis
Goal 5: Calculate monthly revenue and growth percentage
*/

WITH MonthlyRevenue AS (
    SELECT 
        DATEFROMPARTS(YEAR(sale_date), MONTH(sale_date), 1) AS month,
        SUM(quantity * unit_price) AS total_revenue
    FROM Sales
    GROUP BY DATEFROMPARTS(YEAR(sale_date), MONTH(sale_date), 1)
)

SELECT
    month,
    total_revenue,
    
    LAG(total_revenue) OVER (ORDER BY month) AS previous_month_revenue,
    
    total_revenue 
        - LAG(total_revenue) OVER (ORDER BY month) 
        AS revenue_change,
        
    
    CAST(
        CAST(
            CASE 
                WHEN LAG(total_revenue) OVER (ORDER BY month) IS NULL 
                THEN NULL
                ELSE 
                    (total_revenue - LAG(total_revenue) OVER (ORDER BY month)) * 1.0
                    / LAG(total_revenue) OVER (ORDER BY month)
    END AS DECIMAL(10,2)) AS VARCHAR) AS revenue_growth_rate,
    
    RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank

FROM MonthlyRevenue
ORDER BY month;