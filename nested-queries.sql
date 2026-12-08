SELECT ProductName, UnitPrice FROM products WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM products);

SELECT OrderID, ShipName, ShipAddress FROM orders WHERE ShipVia = (SELECT ShipperID FROM shippers WHERE CompanyName = "Federal Shipping");

SELECT OrderID FROM orders WHERE OrderID IN 
(SELECT OrderID FROM `order details` WHERE ProductID = 
(SELECT ProductID FROM products WHERE ProductName = "Sasquatch Ale"));