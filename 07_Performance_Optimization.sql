            
            -----PERFORMANCE OPTIMIZATION-------
 
 --Improve query performance
CREATE NONCLUSTERED INDEX IX_Orders_OrderDate
ON Orders(OrderDate);

CREATE NONCLUSTERED INDEX IX_Orders_CustomerID
ON Orders(CustomerID);

CREATE NONCLUSTERED INDEX IX_OrderDetails_ProductID
ON OrderDetails(ProductID);