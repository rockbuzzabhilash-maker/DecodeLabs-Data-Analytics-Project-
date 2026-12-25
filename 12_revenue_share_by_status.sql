-- Q12. Percentage contribution of each status to total revenue
SELECT
    Status,
    ROUND(SUM(Quantity * Unit_Price), 2) AS revenue,
    ROUND(
        100.0 * SUM(Quantity * Unit_Price) /
        (SELECT SUM(Quantity * Unit_Price) FROM orders),
        2
    ) AS revenue_percentage
FROM orders
GROUP BY Status
ORDER BY revenue_percentage DESC;
