-- Q6. Orders with line revenue of at least 5,000
SELECT
    Order_ID, Customer, Product, Quantity, Unit_Price,
    ROUND(Quantity * Unit_Price, 2) AS order_revenue
FROM orders
WHERE Quantity * Unit_Price >= 5000
ORDER BY order_revenue DESC;
