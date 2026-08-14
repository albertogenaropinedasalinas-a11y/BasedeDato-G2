/*==================================================

INNER JOIN
¿QUE ES UN INNER JOIN?

UN JOIN PERMITE COMBINAR DOS TABLAS UTILIZANDO UNA 
RELACION ENTRE ELLAS
==================================================*/

SELECT 
ProductID AS [NUMERO_PRODUCTO],
ProductName AS [NOMBRE_PRODUCTO],
UnitPrice AS [PRECIO],
UnitsInStock AS [EXISTENCIA],
(p.UnitPrice * p.UnitsInStock) AS [VALOR_INVENTARIO],
c.CategoryID AS [NUMERO_CATEGORIA],
CategoryName AS [NOMBRE_CATEGORIA],
s.CompanyName AS [NOMBRE_PROVEDOR]
FROM Products AS p
INNER JOIN 
Categories AS c
ON c.CategoryID =  p.CategoryID
inner join Suppliers AS s
ON s.SupplierID= p.SupplierID
WHERE p.UnitsInStock<>0
AND 
c.CategoryName IN ('Seafood', 'Confections', 'Beverages')
AND 
p.ProductName LIKE 'C%'
ORDER BY [VALOR_INVENTARIO] ASC;

-- SELECCIONAR LOS DATOS DE LOS CLIENTES QUE HAN ECHO PEDIDOS (ORDERS)
-- MOSTRANDO EL NUMERO DE CLIENTE, EL NOMBRE DEL CLLIENTE (COMPANY NAME)
-- NUMERO DE ORDEN Y LA FECHA DE ORDEN 

SELECT
	o.OrderID AS [numero_orden],
	o.OrderDate AS [fecha_orden],
	UPPER (FORMAT (o.OrderDate, 'MMMM', 'es-ES')) AS [mes_orden],
	UPPER (FORMAT (o.OrderDate, 'dddd', 'es-ES' )) AS [dia_orden],
	DATEPART(YEAR, o.OrderDate) AS [año_orden],
	o.CustomerID AS [nombre_cliente],
	UPPER(c.CompanyName) AS [nombre_cliente]
FROM Orders AS o
INNER JOIN 
Customers AS c
ON c.CustomerID = o.CustomerID;

-- SLECCIONAR ADEMAS DEL CLIENTE QUE LE VENDIERON EL PRODUCTO,
-- QUEREMOS SABER EL NOMBRE DEL EMPLEADO EN FORMATO FULLNAM QUE ATENDIO
--EL PEDIDO 

SELECT
    o.OrderID AS [numero_orden],
    o.OrderDate AS [fecha_orden],
    UPPER(FORMAT(o.OrderDate, 'MMMM', 'es-ES')) AS [mes_orden],
    UPPER(FORMAT(o.OrderDate, 'dddd', 'es-ES')) AS [dia_orden],
    DATEPART(YEAR, o.OrderDate) AS [año_orden],
    o.CustomerID AS [codigo_cliente],
    UPPER(c.CompanyName) AS [nombre_cliente],

    UPPER(CONCAT(e.FirstName, ' ', e.LastName)) AS [nombre_completo]
FROM Orders AS o
INNER JOIN Customers AS c 
    ON c.CustomerID = o.CustomerID
INNER JOIN Employees AS e 
    ON e.EmployeeID = o.EmployeeID;


