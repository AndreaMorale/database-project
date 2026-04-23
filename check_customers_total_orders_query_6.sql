USE OrdersDB

SELECT CustomerUserName, COUNT(OrderID) AS total_orders
FROM Orders

JOIN Customer ON OrderCustomerID = CustomerID

GROUP BY CustomerUserName
