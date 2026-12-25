-- Q2. Overall order quantity and revenue
SELECT
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Quantity * Unit_Price), 2) AS total_revenue,
    ROUND(AVG(Quantity), 2) AS average_quantity_per_order
FROM orders;
