-- Q3. Number of orders in each status
SELECT Status, COUNT(*) AS order_count
FROM orders
GROUP BY Status
ORDER BY order_count DESC;
