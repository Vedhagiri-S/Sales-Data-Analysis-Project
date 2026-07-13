CREATE DATABASE SalesDB;
USE SalesDB;
CREATE TABLE SalesData(
OrderID INT,
OrderDate DATE,
Customer VARCHAR(50),
City VARCHAR(50),
Product VARCHAR(50),
Category VARCHAR(50),
Quantity INT,
Sales DECIMAL(10,2),
Profit DECIMAL(10,2)
);
SHOW TABLES;
SELECT COUNT(*)FROM SalesData;
SELECT*FROM SalesData;
SELECT COUNT(*) AS Totel_Orders
FROM SalesData;
SELECT SUM(Sales) AS Total_Sales
FROM SalesData;
SELECT SUM(Profit) AS Total_Profit
FROM SalesData;
SELECT*FROM SalesData
ORDER BY Sales DESC LIMIT 5;
SELECT*FROM SalesData
ORDER BY Sales LIMIT 5;
SELECT*FROM SalesData
WHERE city='CHENNAI';
SELECT CITY,COUNT(*) AS Totel_Orders
FROM SalesData
GROUP BY CITY;
TRUNCATE TABLE SalesData;
SELECT COUNT(*) AS TOTAL_ROWS
FROM SalesData;
SELECT AVG(Sales) AS Average_sales
FROM SalesData; 
SELECT MIN(Sales) AS Lowest_Sales
FROM SalesData;
use salesdb;
SELECT city,AVG(sales) AS Average_sales
FROM SalesData
group by city;
SELECT city,sum(sales) AS total_sales
FROM salesData
GROUP BY city;
SELECT city,COUNT(sales) AS total_Count
FROM salesData
GROUP BY city;
SELECT Category,COUNT(*) AS Totel_Orders
FROM Salesdata
GROUP BY Category;
CREATE TABLE Customerdetails(
Customer VARCHAR(50),
Mobile VARCHAR(15)
);
INSERT INTO Customerdetails VALUES
('Arun','9876543210'),
('Priya','9876543211'),
('Kumar','9876543212'),
('Divya','9876543213'),
('Mani','9876543214');
SELECT 
salesdata.customer,
salesdata.city,
customerdetails.mobile
FROM salesdata
INNER JOIN Customerdetails
ON salesdata.customer=customerdetails.customer;
SELECT category,COUNT(*) AS totel_orders
FROM SALESDATA
GROUP BY category
HAVING totel_orders >10;
SELECT *
FROM salesdata
where profit=(
SELECT MAX(profit)
FROM salesdata
);
SELECT *
FROM salesdata
where city in(
select city
FROM salesdata
where category='Electronics'
);
select *
from CUSTOMERDETAILS c
WHERE EXISTS(
SELECT*
FROM salesdata s
where s.customer=c.customer
);
SELECT
Customer,
Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) AS Row_Num
FROM Salesdata;
SELECT
Customer,
Sales,
RANK() OVER(ORDER BY Sales DESC) AS Rank_Num
FROM Salesdata;
SELECT
Customer,
Sales,
dense_rank() OVER(ORDER BY Sales DESC) AS Dense_Rank_Num
FROM Salesdata;
WITH Highsales AS
(
SELECT*
FROM salesdata
WHERE Sales>50000
)
SELECT*
FROM Highsales;
CREATE VIEW Chennaisale AS
SELECT*
FROM Salesdata
WHERE City='Chennai';
SELECT *
FROM Chennaisale;
DELIMITER //
CREATE PROCEDURE GetAllSales()
BEGIN
SELECT*
FROM Salesdata;
END//
DELIMITER ;
CALL GetAllSales();
SELECT*
FROM Salesdata;