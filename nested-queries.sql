SELECT ProductName, UnitPrice FROM products WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM products);

SELECT OrderID, ShipName, ShipAddress FROM orders WHERE ShipVia = (SELECT ShipperID FROM shippers WHERE CompanyName = "Federal Shipping");

SELECT OrderID FROM orders WHERE OrderID IN 
(SELECT OrderID FROM `order details` WHERE ProductID = 
(SELECT ProductID FROM products WHERE ProductName = "Sasquatch Ale"));

SELECT CONCAT(FirstName, ' ', LastName) AS EmployeeName FROM employees WHERE EmployeeID = 
(SELECT EmployeeID FROM orders WHERE OrderID = 10266);

SELECT ContactName FROM customers WHERE CustomerID = 
(SELECT CustomerID FROM orders WHERE OrderID = 10266);