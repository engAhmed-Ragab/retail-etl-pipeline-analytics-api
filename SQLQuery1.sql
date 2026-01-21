CREATE DATABASE RetailDB;
GO
USE RetailDB;

CREATE TABLE dbo.Customers (
  CustomerID INT PRIMARY KEY,
  Name NVARCHAR(100) NOT NULL,
  Gender NVARCHAR(10),
  BirthDate DATE,
  Phone NVARCHAR(30),
  Email NVARCHAR(100),
  City NVARCHAR(100)
);

CREATE TABLE dbo.Branches (
  BranchID INT PRIMARY KEY,
  BranchName NVARCHAR(100),
  City NVARCHAR(100),
  Address NVARCHAR(200)
);

CREATE TABLE dbo.Products (
  ProductID INT PRIMARY KEY,
  ProductName NVARCHAR(120),
  Category NVARCHAR(80),
  Price DECIMAL(12,2),
  Supplier NVARCHAR(120)
);

CREATE TABLE dbo.Sales (
  SaleID INT IDENTITY(1,1) PRIMARY KEY,
  CustomerID INT FOREIGN KEY REFERENCES dbo.Customers(CustomerID),
  BranchID INT FOREIGN KEY REFERENCES dbo.Branches(BranchID),
  SaleDate DATE,
  TotalAmount DECIMAL(12,2)
);
CREATE TABLE dbo.SaleDetails (
  SaleID INT FOREIGN KEY REFERENCES dbo.Sales(SaleID),
  ProductID INT FOREIGN KEY REFERENCES dbo.Products(ProductID),
  Quantity INT,
  UnitPrice DECIMAL(12,2),
  TotalPrice AS (Quantity * UnitPrice) PERSISTED,
  CONSTRAINT PK_SaleDetails PRIMARY KEY (SaleID, ProductID)
);







