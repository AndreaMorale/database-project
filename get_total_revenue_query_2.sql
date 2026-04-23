USE OrdersDB;

SELECT SUM(OrderItemQuantity * ProductPrice) AS TotalRevenue
FROM OrderItems 
JOIN Orders ON OrderItemOrderID = OrderID
JOIN Product ON OrderItemProductID = ProductID;

