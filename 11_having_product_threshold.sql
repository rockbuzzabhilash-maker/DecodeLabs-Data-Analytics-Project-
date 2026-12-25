-- Q11. Products whose revenue exceeds 100,000
SELECT
    Product,
    ROUND(SUM(Quantity * Unit_Price), 2) AS revenue
FROM orders
GROUP BY Product
HAVING SUM(Quantity * Unit_Price) > 100000
ORDER BY revenue DESC;
