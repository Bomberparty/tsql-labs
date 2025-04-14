USE AdventureWorks2022;
GO

SELECT TOP 10 Cust.CustomerID CustID, SalesOrderID
FROM	 Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
	ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID

SELECT TOP 15 * 
FROM Person.Person INNER JOIN
	Person.ContactType ON Person.BusinessEntityID = ContactType.ContactTypeID

SELECT Cust.CustomerID CustID, SalesOrderID
FROM Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
	ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID
FOR XML RAW

SELECT Cust.CustomerID CustID, SalesOrderID
FROM Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
	ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID
FOR XML RAW, ELEMENTS

SELECT Cust.CustomerID CustID, SalesOrderID
FROM Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
	ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID
FOR XML RAW('Order'), ROOT('Orders')

SELECT Cust.CustomerID CustID, SalesOrderID
FROM Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID
FOR XML AUTO

SELECT Cust.CustomerID CustID, SalesOrderID
FROM Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID
FOR XML AUTO, ELEMENTS

SELECT Cust.CustomerID CustID, SalesOrderID
FROM Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID
FOR XML AUTO, ELEMENTS, ROOT('Orders')

SELECT tr.SalesOrderID as td, tr.Comment as td, tr.DueDate as td FROM Sales.SalesOrderHeader as tr
FOR XML AUTO, ELEMENTS, ROOT('table');

SELECT 1 AS Tag,
2 AS Parent,
Sales.SalesOrderHeader.SalesOrderID AS [2!Invoice!1!InvoiceNo],
OrderDate AS [2!Invoice!1!Date!Element]
FROM Sales.SalesOrderHeader
FOR XML EXPLICIT

SELECT BusinessEntityID "@EmpID",
FirstName "EmpName/First",
LastName "EmpName/Last"
FROM Person.Person INNER JOIN
Person.ContactType ON Person.BusinessEntityID = ContactType.ContactTypeID
FOR XML PATH

SELECT BusinessEntityID "@EmpID",
FirstName "EmpName/First",
LastName "EmpName/Last"
FROM Person.Person INNER JOIN
Person.ContactType ON Person.BusinessEntityID = ContactType.ContactTypeID
FOR XML PATH('Employee')

SELECT Cust.CustomerID CustID, SalesOrderID
FROM Sales.Customer Cust JOIN Sales.SalesOrderHeader [Order]
ON Cust.CustomerID = [Order].CustomerID
ORDER BY Cust.CustomerID
FOR XML AUTO

SELECT Name CategoryName,
(SELECT Name SubCategoryName
FROM Production.ProductSubCategory SubCategory
WHERE SubCategory.ProductCategoryID=Category.ProductCategoryID
FOR XML AUTO, TYPE, ELEMENTS)
FROM Production.ProductCategory Category
FOR XML AUTO

SELECT Name CategoryName,
(SELECT Name SubCategoryName
FROM Production.ProductSubCategory SubCategory
WHERE SubCategory.ProductCategoryID=Category.ProductCategoryID
FOR XML AUTO, TYPE, ELEMENTS)
FROM Production.ProductCategory Category
FOR XML AUTO