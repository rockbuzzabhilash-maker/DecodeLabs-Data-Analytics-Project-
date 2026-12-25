-- Q8. Average order revenue by status
SELECT
    Status,
    COUNT(*) AS order_count,
    ROUND(AVG(Quantity * Unit_Price), 2) AS average_order_revenue
FROM orders
GROUP BY Status
ORDER BY average_order_revenue DESC;
