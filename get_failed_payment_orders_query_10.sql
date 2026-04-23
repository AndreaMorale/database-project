USE OrdersDB

SELECT OrderID, CONCAT(CustomerFirstName,' ', CustomerLastName) AS CustomerName, PaymentStatus
FROM Orders

JOIN Payment ON OrderPaymentID = PaymentID
JOIN Customer ON OrderCustomerID = CustomerID

WHERE PaymentStatus = 'Failed';