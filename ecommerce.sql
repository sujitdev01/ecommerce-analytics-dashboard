CREATE DATABASE EcommerceAnalytics;


USE EcommerceAnalytics;


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerName VARCHAR(50),
    City VARCHAR(50),
    Category VARCHAR(50),
    ProductName VARCHAR(100),
    Quantity INT,
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2)
);

Select * From Orders;

INSERT INTO Orders VALUES
(1,'2025-01-05','Rahul','Mumbai','Electronics','Laptop',1,55000,8000),
(2,'2025-01-07','Priya','Delhi','Fashion','Shoes',2,3000,800),
(3,'2025-01-10','Amit','Pune','Electronics','Mobile',1,25000,4000),
(4,'2025-01-12','Sneha','Mumbai','Home','Mixer',1,4000,700),
(5,'2025-01-15','Rohit','Bangalore','Fashion','T-Shirt',3,1500,400),
(6,'2025-01-18','Neha','Delhi','Electronics','Headphones',2,5000,1000),
(7,'2025-01-20','Arjun','Pune','Home','Chair',2,6000,1200),
(8,'2025-01-22','Pooja','Mumbai','Fashion','Jeans',2,2500,600),
(9,'2025-01-25','Vikas','Delhi','Electronics','Tablet',1,18000,2500),
(10,'2025-01-28','Megha','Bangalore','Home','Table',1,7000,1500),
(11,'2025-01-06','Anurag','Kanpur','Electronics','Laptop',2,45000,9000),
(12,'2025-01-11','Vansika','Mirzapur','Fashion','Shoes',4,1000,700),
(13,'2025-01-18','Akash','Pune','Electronics','Mobile',1,25000,40000),
(14,'2025-01-12','Shreya','Delhi','Home','Mixer',1,4000,700),
(15,'2025-01-15','Rahul','Noida','Fashion','T-Shirt',3,1500,400),
(16,'2025-01-22','Nikita','Delhi','Electronics','Headphones',2,5000,1000),
(17,'2025-01-20','Atul','Varanasi','Home','Chair',2,6000,1200),
(18,'2025-01-24','Baby','Mumbai','Fashion','Jeans',2,2500,600),
(19,'2025-01-25','Vinay','Delhi','Electronics','Tablet',1,18000,2500),
(20,'2025-01-30','Kriti','Bangalore','Home','Table',1,7000,1500);


SELECT SUM(Sales) AS TotalSales FROM Orders;

SELECT SUM(Profit) AS TotalProfit FROM Orders;

SELECT COUNT(*) AS TotalOrders FROM Orders;

SELECT Category, SUM(Sales) AS TotalSales FROM Orders GROUP BY Category;

select Category from Orders;

SELECT COUNT(Category) AS TotalCategory FROM Orders;

SELECT City, SUM(Sales) AS TotalSales FROM Orders GROUP BY City;

SELECT ProductName, SUM(Sales) AS TotalSales FROM Orders GROUP BY ProductName ORDER BY TotalSales DESC;

SELECT ProductName,Quantity, SUM(Sales) AS TotalSales FROM Orders GROUP BY ProductName,Quantity ORDER BY TotalSales DESC;

