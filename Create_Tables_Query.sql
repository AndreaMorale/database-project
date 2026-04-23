USE OrdersDB;

CREATE TABLE Category (
    CategoryID				VARCHAR(3)			NOT NULL PRIMARY KEY,
    CategoryName			VARCHAR(50)			UNIQUE NOT NULL
);

CREATE TABLE Vendor (
    VendorID				VARCHAR(7)			NOT NULL PRIMARY KEY,
    VendorSellerName		VARCHAR(100)		NOT NULL UNIQUE,
    VendorFirstName			VARCHAR(50)			NOT NULL,
	VendorLastName			VARCHAR(50)			NOT NULL,
    VendorEmail				VARCHAR(100)		NOT NULL UNIQUE,
    VendorPhoneNumber		VARCHAR(20)			NOT NULL UNIQUE,
	VendorState				VARCHAR(50)			NOT NULL,
	VendorCity				VARCHAR(50)			NOT NULL,
    VendorAddress			VARCHAR(200)		NOT NULL,
    VendorStatus			VARCHAR(20)			NOT NULL,
    VendorBankAccount		VARCHAR(50)			DEFAULT NULL,
);

CREATE TABLE Product (
    ProductID				VARCHAR(7)			NOT NULL PRIMARY KEY,
    ProductName				VARCHAR(100)		NOT NULL UNIQUE,
    ProductDescription		VARCHAR(1000)		NOT NULL,
    ProductWeight			DECIMAL(10,2)		NOT NULL,
	ProductWidth			DECIMAL(10,2)		NOT NULL,
    ProductHeight			DECIMAL(10,2)		NOT NULL,
    ProductDepth			DECIMAL(10,2)		NOT NULL,
    ProductColor			VARCHAR(30)			NOT NULL,
	ProductInventory		INT					NOT NULL,
    ProductPrice			DECIMAL(10,2)		NOT NULL,
    ProductCategoryID		VARCHAR(3)			FOREIGN KEY REFERENCES Category(CategoryID),
	ProductVendorID			VARCHAR(7)			FOREIGN KEY REFERENCES Vendor(VendorID)
);

CREATE TABLE Customer (
    CustomerID				VARCHAR(7)			NOT NULL PRIMARY KEY,
    CustomerUsername		VARCHAR(100)		NOT NULL UNIQUE,
    CustomerAge				INT					CHECK (CustomerAge >= 18),
    CustomerFirstName		VARCHAR(50)			NOT NULL,
	CustomerLastName		VARCHAR(50)			NOT NULL,
    CustomerEmail			VARCHAR(100)		NOT NULL UNIQUE,
    CustomerAddress			VARCHAR(100)		NOT NULL,
	CustomerState			VARCHAR(50)			NOT NULL,
	CustomerCity			VARCHAR(50)			NOT NULL,
	CustomerPhoneNumber		VARCHAR(20)			NOT NULL UNIQUE,
    CustomerZipCode			VARCHAR(10)			NOT NULL
);

CREATE TABLE Payment (
    PaymentID				VARCHAR(7)			NOT NULL PRIMARY KEY,
    PaymentType				VARCHAR(50)			NOT NULL,
    PaymentDate				DATE				NOT NULL DEFAULT GETDATE(),
    PaymentStatus			VARCHAR(25)			NOT NULL,
    PaymentAmount			DECIMAL(10,2)		NOT NULL
);


CREATE TABLE Shipment (
    ShipmentID				VARCHAR(7)			NOT NULL PRIMARY KEY,
    ShipmentStatus			VARCHAR(25)			NOT NULL,
    ShipmentTrackingNumber  VARCHAR(50)			UNIQUE NOT NULL,
	ShipmentShipDate		DATE				DEFAULT	NULL,
	ShipmentEstimatedDate	DATE				DEFAULT	NULL,
	ShipmentDeliveredDate	DATE				DEFAULT	NULL,
);


CREATE TABLE Orders (
    OrderID					VARCHAR(7)			NOT NULL PRIMARY KEY,
    OrderDate				DATE				NOT NULL DEFAULT GETDATE(),
    OrderCustomerID			VARCHAR(7)			FOREIGN KEY  REFERENCES Customer(CustomerID),
    OrderPaymentID			VARCHAR(7)			FOREIGN KEY  REFERENCES Payment(PaymentID),
	OrderShipmentID			VARCHAR(7)			FOREIGN KEY REFERENCES  Shipment(ShipmentID)
);


CREATE TABLE OrderItems (
    OrderItemID				VARCHAR(7)			NOT NULL PRIMARY KEY,
    OrderItemQuantity		INT					NOT NULL CHECK (OrderItemQuantity >= 1 AND OrderItemQuantity <= 100),
    OrderItemProductID		VARCHAR(7)			FOREIGN KEY REFERENCES Product(ProductID),
    OrderItemOrderID		VARCHAR(7)			FOREIGN KEY REFERENCES Orders(OrderID),
);