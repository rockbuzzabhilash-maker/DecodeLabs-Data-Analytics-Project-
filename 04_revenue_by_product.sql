-- Q4. Revenue and units by product
SELECT
    Product,
    COUNT(*) AS order_count,
    SUM(Quantity) AS units_sold,
    ROUND(SUM(Quantity * Unit_Price), 2) AS revenue
FROM orders
GROUP BY Product
ORDER BY revenue DESC;
