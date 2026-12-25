-- Q9. Average order value by customer-age segment
SELECT
    CASE
        WHEN Customer_Age < 25 THEN 'Under 25'
        WHEN Customer_Age < 40 THEN '25-39'
        WHEN Customer_Age < 55 THEN '40-54'
        ELSE '55+'
    END AS age_segment,
    COUNT(*) AS order_count,
    ROUND(AVG(Quantity * Unit_Price), 2) AS average_order_revenue
FROM orders
GROUP BY age_segment
ORDER BY
    CASE age_segment
        WHEN 'Under 25' THEN 1
        WHEN '25-39' THEN 2
        WHEN '40-54' THEN 3
        ELSE 4
    END;
