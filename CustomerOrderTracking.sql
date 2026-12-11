/*
    Module 5: SQL & Database
    Use Case: Customer Order Tracking System
    SQL dialect: Microsoft SQL Server (T-SQL)
*/

IF DB_ID(N'CustomerOrderTrackingDB') IS NULL
BEGIN
    CREATE DATABASE CustomerOrderTrackingDB;
END;
GO

USE CustomerOrderTrackingDB;
GO

IF OBJECT_ID(N'dbo.Orders', N'U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID(N'dbo.Customers', N'U') IS NOT NULL DROP TABLE dbo.Customers;
GO

CREATE TABLE dbo.Customers
(
    CustomerID   INT           NOT NULL PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    City         NVARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Orders
(
    OrderID    INT           NOT NULL PRIMARY KEY,
    CustomerID INT           NOT NULL,
    OrderDate  DATE          NOT NULL,
    Amount     DECIMAL(12,2) NOT NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID)
);
GO

INSERT INTO dbo.Customers (CustomerID, CustomerName, City)
VALUES
    (1, N'Arjun', N'Salem'),
    (2, N'Priya', N'Erode'),
    (3, N'Karthik', N'Salem'),
    (4, N'Divya', N'Rasipuram');

INSERT INTO dbo.Orders (OrderID, CustomerID, OrderDate, Amount)
VALUES
    (101, 1, '2026-11-10', 2500.00),
    (102, 1, '2026-11-15', 1200.00),
    (103, 2, '2026-11-18', 4500.00),
    (104, 4, '2026-12-01', 800.00);
GO

-- Task 1: Active Orders (INNER JOIN)
SELECT
    o.OrderID,
    c.CustomerName,
    c.City,
    o.Amount
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;
GO

-- Task 2: Inactive Customers (LEFT JOIN)
SELECT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL
ORDER BY c.CustomerID;
GO

-- Task 3: Customer Spending Summary (LEFT JOIN + GROUP BY)
SELECT
    c.CustomerID,
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    COALESCE(SUM(o.Amount), 0.00) AS TotalAmountSpent
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY c.CustomerID;
GO
