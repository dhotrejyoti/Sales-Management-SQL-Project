              
            --Create a SQL reporting view


---A view allows management to access a reusable sales report.
CREATE VIEW vw_SalesReport
AS
SELECT
    O.OrderID,
    O.OrderDate,
    C.CustomerName,
    C.City,
    P.ProductName,
    P.Category,
    OD.Quantity,
    OD.UnitPrice,
    OD.Quantity * OD.UnitPrice AS Revenue,
    E.EmployeeName
FROM Orders O
JOIN Customers C
    ON O.CustomerID = C.CustomerID
JOIN Employees E
    ON O.EmployeeID = E.EmployeeID
JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
JOIN Products P
    ON OD.ProductID = P.ProductID
WHERE O.OrderStatus = 'Delivered';
GO

-- Run the report
SELECT *
FROM vw_SalesReport;

                   ----Create a stored procedure------


--Management can select a date range and generate a sales report.
CREATE PROCEDURE sp_SalesByDate
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT
        O.OrderDate,
        COUNT(DISTINCT O.OrderID) AS TotalOrders,
        SUM(OD.Quantity * OD.UnitPrice) AS TotalRevenue
    FROM Orders O
    JOIN OrderDetails OD
        ON O.OrderID = OD.OrderID
    WHERE O.OrderStatus = 'Delivered'
      AND O.OrderDate BETWEEN @StartDate AND @EndDate
    GROUP BY O.OrderDate
    ORDER BY O.OrderDate;
END;
GO

-- Execute procedure
EXEC sp_SalesByDate
    @StartDate = '2025-01-01',
    @EndDate = '2025-12-31';
