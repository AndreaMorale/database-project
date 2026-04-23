USE OrdersDB

SELECT OrderDate, COUNT(OrderDate) AS total_orders FROM Orders
WHERE OrderDate BETWEEN '2025-02-01' AND '2025-04-30'

GROUP BY OrderDate