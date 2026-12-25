-- Q10. Top 10 customers by calculated revenue
SELECT
    Customer,
    COUNT(*) AS order_count,
    ROUND(SUM(Quantity * Unit_Price), 2) AS total_revenue
FROM orders
GROUP BY Customer
ORDER BY total_revenue DESC
LIMIT 10;
