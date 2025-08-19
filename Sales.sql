create database Sales;
use Sales;
create table admin(AdminID int primary key , AdminName varchar(30) , Role varchar(30));
desc admin;
select * from admin;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    ContactNumber VARCHAR(15)
);
desc Customers;
select * from Customers;
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2),
    StockQty INT
);
desc Products;
select * from Products;
drop  table Products;
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2),
    StockQty INT
);
select * from Products;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Salary DECIMAL(10,2),
    WorkCategory VARCHAR(50),
    FloorAssigned VARCHAR(20),
    ShiftStart TIME,
    ShiftEnd TIME,
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);
desc Employees;
select * from Employees;
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    SaleDate DATE,
    QuantitySold INT,
    TotalSaleAmount DECIMAL(10,2),
    ProfitLoss DECIMAL(10,2),
    CustomerID INT,
    EmployeeID INT,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
desc Sales;
select * from Sales;
CREATE TABLE Billing (
    BillID INT PRIMARY KEY,
    SaleID INT,
    PaymentMethod VARCHAR(20),
    TotalProducts INT,
    TotalBilling DECIMAL(10,2),
    CounterNumber INT,
    EmployeeID INT,
    CustomerID INT,
    FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
desc Billing;
select * from Billing;
select Customers.CustomerName , Employees.EmployeeName , Billing.PaymentMethod
from Billing join Customers on Customers.CustomerID = Billing.CustomerID join  Employees on Billing.EmployeeID = Employees.EmployeeID;
select ProductName , count(ProductID)  from Products group by ProductName; 
select AdminName, count(EmployeeID) from Admin   join Employees on Admin.AdminID = Employees.AdminID group by AdminName;
select max(TotalSaleAmount) from sales;
select ProductID from Sales where ( select max(TotalSaleAmount) from sales);
select sum(TotalBilling)  from Billing;
select PaymentMethod , sum(TotalBilling) from Billing group by PaymentMethod;

select Products.ProductName , sum(TotalSaleAmount) as TotalRevenue, rank() over(order by sum(TotalSaleAmount) Desc) as Rankrevenue
from Sales join Products on Products.ProductID = Sales.ProductID group by Products.ProductName;
select Employees.EmployeeName , sum(TotalSaleAmount) as TotalRevenue, dense_rank() over(order by sum(TotalSaleAmount) Desc) as SalesRank
from Sales join Employees on Employees.EmployeeID = Sales.EmployeeID group by Employees.EmployeeName;
SELECT 
    ROW_NUMBER() OVER (ORDER BY s.SaleDate DESC) AS RowNum,
    s.SaleID,
    s.SaleDate,
    p.ProductName,
    s.TotalSaleAmount
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID;
select month(SaleDate)  as SalesMonth, year(SaleDate) as SaleYear , sum(TotalSaleAmount) as SalesAmount from Sales group  by month(SaleDate) ,year(SaleDate)  order by sum(TotalSaleAmount) desc;
select Customers.CustomerName , Customers.ContactNumber , Products.ProductName , Sales.QuantitySold , Sales.SaleDate , Sales.TotalSaleAmount 
from Customers join Sales on Sales.CustomerID = Customers.CustomerID join Products on Products.ProductID = Sales.ProductID;

select Products.ProductName , sum(Sales.QuantitySold) as TotalUnitSold from Sales  join Products on Products.ProductID = Sales.ProductID  group by Products.ProductName having sum(Sales.QuantitySold) >
(select avg(Sales.QuantitySold) from Sales);

SELECT ProductName, Category, TotalProfit
FROM (
    SELECT 
        p.ProductName,
        p.Category,
        SUM(s.ProfitLoss) AS TotalProfit,
        RANK() OVER (PARTITION BY p.Category ORDER BY SUM(s.ProfitLoss) DESC) AS CategoryRank
    FROM Sales s
    JOIN Products p ON s.ProductID = p.ProductID
    GROUP BY p.ProductName, p.Category
) ranked
WHERE CategoryRank = 1;
SELECT 
    PaymentMethod,
    COUNT(*) AS Transactions,
    SUM(TotalBilling) AS TotalAmount
FROM Billing
GROUP BY PaymentMethod
ORDER BY TotalAmount DESC;






