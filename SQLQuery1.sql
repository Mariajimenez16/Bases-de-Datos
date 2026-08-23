SELECT OrderID, SUM(Quantity) AS TotaL_Cantidad, COUNT(*) Total_registros, AVG(Quantity) promedio_registros
FROM "Order Details"
GROUP BY OrderID 
HAVING COUNT(*) >3
ORDER BY promedio_registros ASC


SELECT ProductName Producto , SUM (QUANTITY) AS Total_cantidad
FROM Products AS P
JOIN "Order Details" AS O ON P.ProductID = O.ProductID
JOIN Orders as R ON R.OrderID = O.OrderID
WHERE R.EmployeeID= 1
GROUP BY ProductName
ORDER BY ProductName



SELECT COUNT (1) Total_ordenes
FROM Orders
WHERE EmployeeID =1
ORDER BY EmployeeID DES



