USE OrdersDB

SELECT VendorSellerName, VendorFirstName, VendorLastName, VendorStatus FROM Vendor
WHERE VendorStatus = 'Suspended'

ORDER BY VendorSellerName

--Vendor Statuses = Active, Suspended