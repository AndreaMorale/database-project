USE OrdersDB

SELECT CategoryName, COUNT(ProductID) AS totalProducts
FROM Category

JOIN Product ON CategoryID = ProductCategoryID

GROUP BY CategoryName