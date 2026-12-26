IF DB_ID('ProductInfoDB') IS NULL CREATE DATABASE [ProductInfoDB]
GO
USE [ProductInfoDB]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF OBJECT_ID('dbo.Products', 'U') IS NULL
CREATE TABLE dbo.Products
(
    Id          NVARCHAR(20)  NOT NULL PRIMARY KEY,
    Name        NVARCHAR(100) NOT NULL,
    Price       DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    Quantity    INT           NOT NULL CHECK (Quantity >= 0),
    ProductType NVARCHAR(20)  NOT NULL,
    ExpiryDate  DATE          NULL
);
GO

-- Refresh the sample products (other products are not touched)
DELETE FROM dbo.Products
WHERE Id IN ('B101', 'B102', 'B107', 'B201', 'B202', 'B203');

INSERT INTO dbo.Products (Id, Name, Price, Quantity, ProductType, ExpiryDate)
VALUES
    ('B101', 'Rice 5kg',    450, 30,  'General',    NULL),
    ('B102', 'Soybean Oil', 380, 18,  'General',    NULL),
    ('B107', 'Rice',        90,  10,  'General',    NULL),
    ('B201', 'Fresh Milk',  95,  40,  'Perishable', DATEADD(DAY, 2,  CAST(GETDATE() AS DATE))),
    ('B202', 'Bread',       60,  25,  'Perishable', DATEADD(DAY, 10, CAST(GETDATE() AS DATE))),
    ('B203', 'Chips',       100, 100, 'General',    NULL);
GO

SELECT * FROM dbo.Products;
GO