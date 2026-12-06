-- Curso: Ciencia da Computacao
-- Aluno: Leandro Macedo Guedes
-- Data: 04/12/2026

USE Northwind;
GO

-- 1) Qual o nome e a descrição das categorias (category) existem no banco de dados?
SELECT CategoryName AS NomeCategoria, Description AS Descricao
FROM dbo.Categories;

-- 2) Quantos produtos (products) existem por categoria (category)?
SELECT c.CategoryName AS NomeCategoria, COUNT(p.ProductID) AS TotalProdutos
FROM dbo.Categories c
LEFT JOIN dbo.Products p ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.CategoryName
ORDER BY TotalProdutos DESC;

-- 3) Qual o produto cadastrado possui o preço (unitprice) mais elevado?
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

-- 6) Quais são os expedidores (shippers)?
SELECT ShipperID, CompanyName AS Expedidor, Phone AS Telefone
FROM dbo.Shippers;

-- 7) Quais são os empregados (employees)?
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
-- Liste os pedidos, seus detalhes, o nome, cidade e país do expedidor desses pedidos.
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
LEFT JOIN dbo.Products p2 ON p2.ProductID = od.ProductID
LEFT JOIN dbo.Suppliers sup ON sup.SupplierID = p2.SupplierID
ORDER BY o.OrderID, od.ProductID;