USE OrdersDB

SELECT OrderDate, OrderItemQuantity, ProductName, ProductDescription, ProductPrice, CategoryName 
FROM Orders

JOIN OrderItems ON OrderItemOrderID = OrderID

JOIN Product ON OrderItemProductID = ProductID

JOIN Category ON ProductCategoryID = CategoryID

WHERE OrderDate = '2025-03-30';
