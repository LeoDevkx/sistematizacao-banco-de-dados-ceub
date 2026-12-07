-- Curso: Ciencia da Computacao
-- Aluno: Leandro Macedo Guedes
-- Data: 06/12/2026

-- ============================================================================
-- 1) CRIACAO E POPULACAO DO BANCO NORTHWIND
-- ============================================================================

USE master;
GO

IF DB_ID('Northwind') IS NULL
    CREATE DATABASE Northwind;
GO

USE Northwind;
GO

IF OBJECT_ID('dbo.Categories', 'U') IS NULL
CREATE TABLE dbo.Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(15) NOT NULL,
    Description NVARCHAR(MAX) NULL
);
GO

IF OBJECT_ID('dbo.Suppliers', 'U') IS NULL
CREATE TABLE dbo.Suppliers (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName NVARCHAR(40) NOT NULL,
    ContactName NVARCHAR(30) NULL,
    City NVARCHAR(15) NULL,
    Country NVARCHAR(15) NULL
);
GO

IF OBJECT_ID('dbo.Shippers', 'U') IS NULL
CREATE TABLE dbo.Shippers (
    ShipperID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName NVARCHAR(40) NOT NULL,
    Phone NVARCHAR(24) NULL
);
GO

IF OBJECT_ID('dbo.Employees', 'U') IS NULL
CREATE TABLE dbo.Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    LastName NVARCHAR(20) NOT NULL,
    FirstName NVARCHAR(10) NOT NULL,
    Title NVARCHAR(30) NULL,
    BirthDate DATETIME NULL,
    City NVARCHAR(15) NULL,
    Country NVARCHAR(15) NULL
);
GO

IF OBJECT_ID('dbo.Customers', 'U') IS NULL
CREATE TABLE dbo.Customers (
    CustomerID NCHAR(5) PRIMARY KEY,
    CompanyName NVARCHAR(40) NOT NULL,
    ContactName NVARCHAR(30) NULL,
    City NVARCHAR(15) NULL,
    Country NVARCHAR(15) NULL
);
GO

IF OBJECT_ID('dbo.Products', 'U') IS NULL
CREATE TABLE dbo.Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(40) NOT NULL,
    SupplierID INT NULL,
    CategoryID INT NULL,
    QuantityPerUnit NVARCHAR(20) NULL,
    UnitPrice MONEY NULL DEFAULT 0,
    UnitsInStock SMALLINT NULL DEFAULT 0,
    Discontinued BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID) REFERENCES dbo.Categories(CategoryID),
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (SupplierID) REFERENCES dbo.Suppliers(SupplierID)
);
GO

IF OBJECT_ID('dbo.Orders', 'U') IS NULL
CREATE TABLE dbo.Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID NCHAR(5) NULL,
    EmployeeID INT NULL,
    OrderDate DATETIME NULL,
    ShipVia INT NULL,
    Freight MONEY NULL DEFAULT 0,
    ShipCity NVARCHAR(15) NULL,
    ShipCountry NVARCHAR(15) NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT FK_Orders_Employees FOREIGN KEY (EmployeeID) REFERENCES dbo.Employees(EmployeeID),
    CONSTRAINT FK_Orders_Shippers FOREIGN KEY (ShipVia) REFERENCES dbo.Shippers(ShipperID)
);
GO

IF OBJECT_ID('dbo.[Order Details]', 'U') IS NULL
CREATE TABLE dbo.[Order Details] (
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    UnitPrice MONEY NOT NULL DEFAULT 0,
    Quantity SMALLINT NOT NULL DEFAULT 1,
    Discount REAL NOT NULL DEFAULT 0,
    CONSTRAINT PK_Order_Details PRIMARY KEY (OrderID, ProductID),
    CONSTRAINT FK_Order_Details_Orders FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_Order_Details_Products FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID)
);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Categories)
INSERT INTO dbo.Categories (CategoryName, Description) VALUES
('Beverages', 'Soft drinks, coffees, teas, beers, and ales'),
('Condiments', 'Sweet and savory sauces, relishes, spreads, and seasonings'),
('Confections', 'Desserts, candies, and sweet breads'),
('Dairy Products', 'Cheeses'),
('Grains/Cereals', 'Breads, crackers, pasta, and cereal');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Suppliers)
INSERT INTO dbo.Suppliers (CompanyName, ContactName, City, Country) VALUES
('Exotic Liquids', 'Charlotte Cooper', 'London', 'UK'),
('Pavlova, Ltd.', 'Ian Devling', 'Melbourne', 'Australia'),
('Refrescos Americanas LTDA', 'Carlos Diaz', 'Sao Paulo', 'Brazil'),
('Tokyo Traders', 'Yoshi Nagase', 'Tokyo', 'Japan');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Shippers)
INSERT INTO dbo.Shippers (CompanyName, Phone) VALUES
('Speedy Express', '(503) 555-9831'),
('United Package', '(503) 555-3199'),
('Federal Shipping', '(503) 555-9931');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Employees)
INSERT INTO dbo.Employees (LastName, FirstName, Title, BirthDate, City, Country) VALUES
('Davolio', 'Nancy', 'Sales Representative', '1968-12-08', 'Seattle', 'USA'),
('Fuller', 'Andrew', 'Vice President, Sales', '1952-02-19', 'Tacoma', 'USA'),
('Buchanan', 'Steven', 'Sales Manager', '1955-03-04', 'London', 'UK');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Customers)
INSERT INTO dbo.Customers (CustomerID, CompanyName, ContactName, City, Country) VALUES
('ALFKI', 'Alfreds Futterkiste', 'Maria Anders', 'Berlin', 'Germany'),
('ANATR', 'Ana Trujillo Emparedados', 'Ana Trujillo', 'Mexico D.F.', 'Mexico'),
('ANTON', 'Antonio Moreno Taqueria', 'Antonio Moreno', 'Mexico D.F.', 'Mexico'),
('AROUT', 'Around the Horn', 'Thomas Hardy', 'London', 'UK');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Products)
INSERT INTO dbo.Products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, Discontinued) VALUES
('Chai', 1, 1, '10 boxes x 20 bags', 18.00, 39, 0),
('Chang', 1, 1, '24 - 12 oz bottles', 19.00, 17, 0),
('Aniseed Syrup', 1, 2, '12 - 550 ml bottles', 10.00, 13, 0),
('Pavlova', 2, 3, '32 - 500 g boxes', 17.45, 29, 0),
('Guarana Fantastica', 3, 1, '12 - 355 ml cans', 4.50, 20, 0),
('Cote de Blaye', 4, 1, '12 - 75 cl bottles', 263.50, 17, 0);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Orders)
INSERT INTO dbo.Orders (CustomerID, EmployeeID, OrderDate, ShipVia, Freight, ShipCity, ShipCountry) VALUES
('ALFKI', 1, '2026-07-04', 1, 32.38, 'Berlin', 'Germany'),
('ALFKI', 2, '2026-07-15', 2, 18.50, 'Berlin', 'Germany'),
('ANATR', 2, '2026-07-05', 2, 11.61, 'Mexico D.F.', 'Mexico'),
('ANTON', 3, '2026-07-08', 3, 65.83, 'Mexico D.F.', 'Mexico');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.[Order Details])
INSERT INTO dbo.[Order Details] (OrderID, ProductID, UnitPrice, Quantity, Discount) VALUES
(1, 1, 18.00, 12, 0),
(1, 5, 4.50, 10, 0),
(2, 2, 19.00, 8, 0),
(3, 3, 10.00, 5, 0),
(4, 4, 17.45, 20, 0.05);
GO

-- ============================================================================
-- 2) PARTE 2: CONSULTAS NO BANCO NORTHWIND
-- ============================================================================

USE Northwind;
GO

-- 1) Qual o nome e a descricao das categorias (category) existem no banco de dados?
SELECT CategoryName AS NomeCategoria, Description AS Descricao
FROM dbo.Categories;

-- 2) Quantos produtos (products) existem por categoria (category)?
SELECT c.CategoryName AS NomeCategoria, COUNT(p.ProductID) AS TotalProdutos
FROM dbo.Categories c
LEFT JOIN dbo.Products p ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.CategoryName
ORDER BY TotalProdutos DESC;

-- 3) Qual o produto cadastrado possui o preco (unitprice) mais elevado?
SELECT TOP 1 WITH TIES ProductID, ProductName AS NomeProduto, UnitPrice AS PrecoUnitario
FROM dbo.Products
ORDER BY UnitPrice DESC;

-- 4) Quantos fornecedores (Suppliers) existem na Australia?
SELECT COUNT(*) AS TotalFornecedoresAustralia
FROM dbo.Suppliers
WHERE Country = 'Australia';

-- 5) Qual(is) fornecedor(es) (Suppliers) existe(m) no Brasil?
SELECT SupplierID, CompanyName AS Empresa, ContactName AS Contato, City AS Cidade, Country AS Pais
FROM dbo.Suppliers
WHERE Country = 'Brazil';

-- 6) Quais sao os expedidores (shippers)?
SELECT ShipperID, CompanyName AS Expedidor, Phone AS Telefone
FROM dbo.Shippers;

-- 7) Quais sao os empregados (employees)?
SELECT EmployeeID, FirstName AS Nome, LastName AS Sobrenome, Title AS Cargo, City AS Cidade, Country AS Pais
FROM dbo.Employees;

-- 8) Qual(is) o empregado (employees) mais velho? Qual a idade?
SELECT TOP 1 WITH TIES
    EmployeeID,
    FirstName + ' ' + LastName AS NomeCompleto,
    BirthDate AS DataNascimento,
    DATEDIFF(YEAR, BirthDate, GETDATE())
        - CASE
            WHEN DATEADD(YEAR, DATEDIFF(YEAR, BirthDate, GETDATE()), BirthDate) > GETDATE()
            THEN 1 ELSE 0
          END AS IdadeAnos
FROM dbo.Employees
ORDER BY BirthDate ASC;

-- 9) Qual(is) os empregados (employees) que residem na cidade (city) de London?
SELECT EmployeeID, FirstName AS Nome, LastName AS Sobrenome, Title AS Cargo, City AS Cidade, Country AS Pais
FROM dbo.Employees
WHERE City = 'London';

-- 10) Qual(is) clientes (customers) realizaram mais compras?
-- Liste os pedidos, seus detalhes, o nome, cidade e pais do expedidor desses pedidos.
WITH TopClientes AS (
    SELECT TOP 1 WITH TIES CustomerID
    FROM dbo.Orders
    GROUP BY CustomerID
    ORDER BY COUNT(OrderID) DESC
)
SELECT
    c.CustomerID,
    c.CompanyName AS Cliente,
    o.OrderID AS NumeroPedido,
    o.OrderDate AS DataPedido,
    od.ProductID,
    p.ProductName AS Produto,
    od.UnitPrice AS PrecoUnitario,
    od.Quantity AS Quantidade,
    od.Discount AS Desconto,
    s.CompanyName AS NomeExpedidor,
    sup.City AS CidadeExpedidor,
    sup.Country AS PaisExpedidor
FROM dbo.Orders o
INNER JOIN TopClientes tc ON tc.CustomerID = o.CustomerID
INNER JOIN dbo.Customers c ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] od ON od.OrderID = o.OrderID
INNER JOIN dbo.Products p ON p.ProductID = od.ProductID
INNER JOIN dbo.Shippers s ON s.ShipperID = o.ShipVia
LEFT JOIN dbo.Suppliers sup ON sup.SupplierID = p.SupplierID
ORDER BY o.OrderID, od.ProductID;
GO

-- ============================================================================
-- 3) PARTE 3: BACKUP FULL DO BANCO NORTHWIND
-- ============================================================================

USE master;
GO

BACKUP DATABASE Northwind
TO DISK = 'C:\BACKUP SQL\Northwind_FULL.bak'
WITH FORMAT,
     INIT,
     NAME = 'Northwind-Full Database Backup',
     SKIP,
     NOREWIND,
     NOUNLOAD,
     STATS = 10;
GO