-- Q7. Monthly order count and revenue
SELECT
    strftime('%Y-%m', Order_Date) AS order_month,
    COUNT(*) AS order_count,
    ROUND(SUM(Quantity * Unit_Price), 2) AS revenue
FROM orders
GROUP BY strftime('%Y-%m', Order_Date)
ORDER BY order_month;
