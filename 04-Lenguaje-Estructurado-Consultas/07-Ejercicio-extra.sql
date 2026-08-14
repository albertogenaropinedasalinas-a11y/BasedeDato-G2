--SELECCIONAR LA BASE DE DATOSS
USE NORTHWND;
GO


--MOSTRAR LOS CLIENTES DE MXICO O DE ALEMANIA Y QUE SEAN DE STUTTGRART
SELECT
	c. CustomerID,
	c.CompanyName,
	c.Region,
	c.City,
	c.Country

FROM Customers AS c
WHERE c.Country = 'Mexico'
OR (c.Country = 'Germany'
AND
c.City= 'Stuttgart')
;



--MOSTRAR LOS CLIENTES DE MXICO O DE ALEMANIA Y QUE SEAN DE STUTTGRART usando int
SELECT
	c. CustomerID,
	c.CompanyName,
	c.Region,
	c.City,
	c.Country

FROM Customers AS c
WHERE c.Country 
IN ( 'Mexico', 'Germany'
) OR c.City='Stuttgart'
;


SELECT *

FROM Orders AS o;

----------------------------
-- MOSTRAR LAS VENTAS REALIZADAS EN FRANCIA, BRAZIL Y BELGICA
-- del 10 de julio de 1996 al 31 de diciembre de 1998* 
-- pero que tengan region de envio para los clientes
-- VICIE, HANAR, SUPRD, Y ordenados por fechas de pedidos mas antigua

SELECT 
	o.OrderID AS [numero_orden	],
	o.CustomerID AS [cliente],
	o.ShipCountry AS [pais_envio],
	o.OrderDate AS [fecha_pedido],
	UPPER(FORMAT(o.OrderDate, 'MMM', 'es-ES')) AS [mes_pedido],
	UPPER(FORMAT(o.OrderDate, 'ddd', 'es-ES')) AS [dia_pedido],
	DATEPART(YEAR, o.OrderDate) AS [año_pedido]
FROM Orders AS o
WHERE o.ShipCountry IN ('France','Brazil','Belgium')
AND 
o.OrderDate BETWEEN '1996-07-10' AND '1998-12-31'
AND o.ShipRegion IS NOT NULL
AND 
o.CustomerID IN ('VICTE','HANAR','SUPRD')
ORDER BY o.OrderDate DESC;
