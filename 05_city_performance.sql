-- Q5. Orders and revenue by city (raw city labels retained)
SELECT
    City,
    COUNT(*) AS order_count,
    ROUND(SUM(Quantity * Unit_Price), 2) AS revenue
FROM orders
GROUP BY City
ORDER BY revenue DESC;
