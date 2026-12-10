              --Advanced SQL analysis------

----Rank products based on revenue using RANK()
SELECT
    P.ProductName,
    SUM(OD.Quantity * OD.UnitPrice) AS Revenue,
    RANK() OVER (
        ORDER BY SUM(OD.Quantity * OD.UnitPrice) DESC
    ) AS ProductRank
FROM Products P
JOIN OrderDetails OD
    ON P.ProductID = OD.ProductID
JOIN Orders O
    ON OD.OrderID = O.OrderID
WHERE O.OrderStatus = 'Delivered'
GROUP BY P.ProductName;

--Find customers who placed more than one delivered order.
SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders
FROM Customers C
JOIN Orders O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderStatus = 'Delivered'
GROUP BY C.CustomerName
HAVING COUNT(O.OrderID) > 1;

----Customer segmentation using CASE WHEN.
WITH CustomerSales AS
(
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(OD.Quantity * OD.UnitPrice) AS TotalSpent
    FROM Customers C
    JOIN Orders O
        ON C.CustomerID = O.CustomerID
    JOIN OrderDetails OD
        ON O.OrderID = OD.OrderID
    WHERE O.OrderStatus = 'Delivered'
    GROUP BY C.CustomerID, C.CustomerName
)
SELECT
    CustomerName,
    TotalSpent,
    CASE
        WHEN TotalSpent >= 50000 THEN 'High Value'
        WHEN TotalSpent >= 20000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS CustomerSegment
FROM CustomerSales
ORDER BY TotalSpent DESC;

--Find employees generating the highest sales revenue.
SELECT
    E.EmployeeName,
    E.Department,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalRevenue
FROM Employees E
JOIN Orders O
    ON E.EmployeeID = O.EmployeeID
JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
WHERE O.OrderStatus = 'Delivered'
GROUP BY E.EmployeeName, E.Department
ORDER BY TotalRevenue DESC;

--Calculate running monthly revenue using a window function.
WITH MonthlySales AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(O.OrderDate),
            MONTH(O.OrderDate),
            1
        ) AS SalesMonth,
        SUM(OD.Quantity * OD.UnitPrice) AS Revenue
    FROM Orders O
    JOIN OrderDetails OD
        ON O.OrderID = OD.OrderID
    WHERE O.OrderStatus = 'Delivered'
    GROUP BY
        YEAR(O.OrderDate),
        MONTH(O.OrderDate)
)
SELECT
    SalesMonth,
    Revenue,
    SUM(Revenue) OVER (
        ORDER BY SalesMonth
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningRevenue
FROM MonthlySales
ORDER BY SalesMonth;


-- Business performance reports
-- Order status summary.
SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders
FROM Orders
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;

--Find customers who have never placed an order.
SELECT
    C.CustomerID,
    C.CustomerName
FROM Customers C
LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

--Calculate average order value.
WITH OrderRevenue AS
(
    SELECT
        O.OrderID,
        SUM(OD.Quantity * OD.UnitPrice) AS OrderAmount
    FROM Orders O
    JOIN OrderDetails OD
        ON O.OrderID = OD.OrderID
    WHERE O.OrderStatus = 'Delivered'
    GROUP BY O.OrderID
)
SELECT
    AVG(OrderAmount) AS AverageOrderValue
FROM OrderRevenue;