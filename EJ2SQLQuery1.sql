SELECT S.SupplierID, CompanyName, COUNT(*) AS TotalActivos
from Suppliers as S
JOIN Products as P ON S.SupplierID=P.SupplierID
WHERE Discontinued=1
GROUP BY S.SupplierID, CompanyName

SELECT SupplierID, CompanyName
FROM Suppliers


SELECT COUNT(*)TotalActivos  
FROM Products
WHERE SupplierID=1
and Discontinued=0

--los subqueries se pueden poner en el from, where y en el select.

select SupplierID AS ID, CompanyName AS NombreProveedor, 
	  (Select count(*) 
	  from Products AS X
	  where X.SupplierID=S.SupplierID
	  and Discontinued=0) Total_Activos, 
	  (Select count(*) 
	  from Products AS X
	  where X.SupplierID=S.SupplierID
	  and Discontinued=1) Total_Inactivos, 

	  (SELECT SUM(OD.UnitPrice * quantity * (1-discount)) VentaNeta
			FROM Orders O
			JOIN [Order Details] OD ON O.OrderID=OD.OrderID
			JOIN Products P ON OD.ProductID=P.ProductID
			WHERE P.SupplierID=1
			AND YEAR (O.OrderDate) = (SELECT YEAR (MAX(OrderDate))
		FROM Orders)) VentaNetaUltimoAño
from Suppliers AS S


SELECT SUM(unitprice * quantity * (1-discount)) venta
FROM [Order Details]
WHERE OrderID=10250

SELECT *
FROM [Order Details]
WHERE OrderID=10250

SELECT MAX(orderdate)
FROM Orders


SELECT AVG(UnitPrice)Promedio
FROM Products 


SELECT ProductID, productName, unitPrice
FROM Products
WHERE UnitPrice > (select avg(unitprice)
					FROM Products)


		(SELECT Count(*)  
		FROM Orders
		WHERE EmployeeID=1 and 
		ShipVia=3) 



SELECT EmployeeID ID, FirstName + ' ' + LastName as NombreCompleto , (SELECT Count(*)  
		FROM Orders
		WHERE EmployeeID=E.EmployeeID AND 
		ShipVia=1) #Orders
		, (SELECT Count(*)  
		FROM Orders
		WHERE EmployeeID=E.EmployeeID AND 
		ShipVia=2) #OrderPackage
		, (SELECT Count(*)  
		FROM Orders
		WHERE EmployeeID=E.EmployeeID AND 
		ShipVia=2) #OrdersFS
FROM Employees E


