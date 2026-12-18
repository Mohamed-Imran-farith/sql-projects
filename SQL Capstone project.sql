USE AdventureWorks2012
GO

SELECT
    p.*,
    e.EmailAddressID,
    e.EmailAddress,
    pp.PhoneNumber,
    pnt.Name AS PhoneNumberType
FROM Person.Person AS p
LEFT JOIN Person.EmailAddress AS e
    ON p.BusinessEntityID = e.BusinessEntityID
LEFT JOIN Person.PersonPhone AS pp
    ON p.BusinessEntityID = pp.BusinessEntityID
LEFT JOIN Person.PhoneNumberType AS pnt
    ON pp.PhoneNumberTypeID = pnt.PhoneNumberTypeID;

SELECT *
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2011-05-01'
  AND OrderDate < '2011-06-01';

SELECT
    sod.*,
    soh.OrderDate
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
WHERE soh.OrderDate >= '2011-05-01'
  AND soh.OrderDate < '2011-06-01';

SELECT
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2011-05-01'
  AND OrderDate < '2011-06-01';

SELECT
    MONTH(OrderDate) AS SalesMonth,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2011-01-01'
  AND OrderDate < '2012-01-01'
GROUP BY MONTH(OrderDate)
ORDER BY TotalSales ASC;

SELECT
    p.FirstName,
    p.LastName,
    SUM(soh.TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
INNER JOIN Person.Person AS p
    ON c.PersonID = p.BusinessEntityID
WHERE p.FirstName = 'Gustavo'
  AND p.LastName = 'Achong'
GROUP BY
    p.FirstName,
    p.LastName;

