USE OrdersDB

SELECT OrderID, CONCAT(CustomerFirstName,' ', CustomerLastName) AS CustomerName, CustomerEmail, ShipmentStatus
FROM Orders

JOIN Customer ON OrderCustomerID = CustomerID
JOIN Shipment ON OrderShipmentID = ShipmentID

ORDER BY ShipmentStatus