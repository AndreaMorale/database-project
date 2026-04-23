USE OrdersDB

SELECT ProductName, ProductDescription, ProductPrice, CategoryName FROM Product
JOIN Category ON ProductCategoryID = CategoryID
WHERE CategoryID = 'C16'