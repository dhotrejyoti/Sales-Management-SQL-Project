----BASIC_ANALYSIS_QUERIES-----

SELECT * FROM Customers;
SELECT * FROM Employees;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;

--Find all customers from Pune.

SELECT * FROM Customers WHERE City = 'Pune';

--Find the most expensive product.
SELECT TOP 1 * FROM Products ORDER BY Price DESC;

--Find total number of customers.
SELECT COUNT(*) AS TotalCustomers FROM Customers;

--Find products with stock below 30.
SELECT ProductName ,Stock FROM Products WHERE Stock < 30;

--Sales performance analysis
--5. Calculate total revenue from delivered orders.
SELECT 
SUM(od.Quantity * od.UnitPrice) AS TotalRevenue
FROM Orders  O
JOIN OrderDetails od
ON od.OrderID = O.OrderID
WHERE O.OrderStatus = 'Delivered';

--Calculate revenue for each product.
SELECT
    P.ProductName,
    SUM(OD.Quantity) AS TotalQuantitySold,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalRevenue
FROM Products P
JOIN OrderDetails OD
    ON P.ProductID = OD.ProductID
JOIN Orders O
    ON OD.OrderID = O.OrderID
WHERE O.OrderStatus = 'Delivered'
GROUP BY P.ProductName
ORDER BY TotalRevenue DESC;

--Find monthly sales revenue.
SELECT 
YEAR(O.OrderDate) As SalesYear,
MONTH(O.OrderDate)AS SalesMonth,
SUM(OD.Quantity * OD.UnitPrice) AS MonthlyRevenue
FROM Orders O
JOIN OrderDetails OD
ON OD.OrderID = O.OrderID
WHERE O.OrderStatus = 'Delivered'
GROUP BY 
YEAR(O.OrderDate),
MONTH(O.OrderDate)
ORDER BY SalesYear , SalesMonth;

--Find top 5 customers by revenue.

SELECT TOP 5
    C.CustomerName,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalSpent
FROM Customers C
JOIN Orders O
    ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
WHERE O.OrderStatus = 'Delivered'
GROUP BY C.CustomerName
ORDER BY TotalSpent DESC;


--Find revenue by city.
SELECT
    C.City,
    SUM(OD.Quantity * OD.UnitPrice) AS CityRevenue
FROM Customers C
JOIN Orders O
    ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
WHERE O.OrderStatus = 'Delivered'
GROUP BY C.City
ORDER BY CityRevenue DESC;