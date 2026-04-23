USE OrdersDB

SELECT OrderID, ProductName, ProductPrice FROM Orders

JOIN OrderItems ON OrderItemOrderID = OrderID
JOIN Product ON OrderItemProductID = ProductID

WHERE OrderID IN (
	
	SELECT OrderItemOrderID
	FROM OrderItems
	GROUP BY OrderItemOrderID
	HAVING SUM (OrderItemQuantity) > 3
);