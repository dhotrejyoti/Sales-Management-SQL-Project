-- Customers
INSERT INTO Customers VALUES
(1,'Rahul Sharma','Male','Pune','Maharashtra','2025-01-10'),
(2,'Priya Patil','Female','Mumbai','Maharashtra','2025-02-15'),
(3,'Amit Verma','Male','Delhi','Delhi','2025-03-20'),
(4,'Sneha Joshi','Female','Pune','Maharashtra','2025-04-12'),
(5,'Neha Singh','Female','Bangalore','Karnataka','2025-05-05'),
(6,'Rohan Mehta','Male','Mumbai','Maharashtra','2025-06-18'),
(7,'Pooja Shah','Female','Nashik','Maharashtra','2025-07-22'),
(8,'Karan Gupta','Male','Delhi','Delhi','2025-08-11'),
(9,'Anjali Rao','Female','Bangalore','Karnataka','2025-09-09'),
(10,'Vikas Kumar','Male','Pune','Maharashtra','2025-10-14');

-- Employees
INSERT INTO Employees VALUES
(101,'Arjun Patil','Sales',35000,'2023-01-10'),
(102,'Meera Shah','Sales',42000,'2022-05-15'),
(103,'Ravi Kumar','Marketing',38000,'2023-07-20'),
(104,'Kavita Joshi','Sales',45000,'2021-03-12'),
(105,'Aakash Verma','Support',30000,'2024-01-05');

-- Products
INSERT INTO Products VALUES
(201,'Laptop','Electronics',55000,20),
(202,'Mobile','Electronics',25000,50),
(203,'Headphones','Accessories',2000,100),
(204,'Keyboard','Accessories',1500,80),
(205,'Monitor','Electronics',12000,30),
(206,'Mouse','Accessories',800,120),
(207,'Tablet','Electronics',30000,25),
(208,'Printer','Electronics',15000,15);

-- Orders
INSERT INTO Orders VALUES
(1001,1,101,'2025-01-15','Delivered'),
(1002,2,102,'2025-01-20','Delivered'),
(1003,3,101,'2025-02-05','Delivered'),
(1004,4,104,'2025-02-15','Cancelled'),
(1005,5,102,'2025-03-10','Delivered'),
(1006,6,104,'2025-03-18','Delivered'),
(1007,7,101,'2025-04-05','Pending'),
(1008,8,102,'2025-04-20','Delivered'),
(1009,9,104,'2025-05-12','Delivered'),
(1010,10,101,'2025-05-25','Delivered'),
(1011,1,102,'2025-06-05','Delivered'),
(1012,2,104,'2025-06-18','Pending'),
(1013,3,101,'2025-07-10','Delivered'),
(1014,5,102,'2025-07-20','Delivered'),
(1015,6,104,'2025-08-15','Delivered');

-- Order Details
INSERT INTO OrderDetails VALUES
(1,1001,201,1,55000),
(2,1001,203,2,2000),
(3,1002,202,1,25000),
(4,1002,204,2,1500),
(5,1003,205,2,12000),
(6,1003,206,3,800),
(7,1004,201,1,55000),
(8,1005,207,1,30000),
(9,1005,203,2,2000),
(10,1006,202,2,25000),
(11,1007,208,1,15000),
(12,1008,201,1,55000),
(13,1008,206,2,800),
(14,1009,205,1,12000),
(15,1010,202,1,25000),
(16,1011,207,2,30000),
(17,1012,203,3,2000),
(18,1013,201,1,55000),
(19,1014,204,4,1500),
(20,1015,208,2,15000);
