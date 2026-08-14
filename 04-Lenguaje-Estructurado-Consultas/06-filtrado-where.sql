/*========================================================================

Temafiltrado de registros con WHERE

Archivo: 06-filtrado-where.sql

Descripcion:
En este tema se filtraran registros mediante condiciones,
comparaciones, operadores logicos y busqueda por patrones

=========================================================================*/

-- seleccionar columnas y filtrar filas

SELECT
	codigo,
	nombre,
	precio
FROM productos;

--mostrar�prroductos con un precio mayor a 40

SELECT
	codigo,
	nombre,
	precio
FROM productos
WHERE precio  > 400; 

-- mostrar el producto cuyo precio es exactamente $200
SELECT
	p.codigo AS [C�digo]  ,
	p.nombre,
	p.precio
FROM productos AS p
WHERE precio  = 200;

-- seleccionar los datos del cliente 25

SELECT
	c.id_cliente,
	c.nombre,
	c.apellido_paterno,
	c.correo
FROM clientes AS c
WHERE c.id_cliente = 25;

-- comparacion de cadenas de texto

-- los valores de cadena de texto deben escribirse entre comillas simples

-- seleccionar todas las categorias, donde el nombre sea computo.

SELECT
	c.id_categoria,
	c.nombre
FROM categorias AS c
WHERE c.nombre = 'C�mputo' ;

-- mostrar los datos de los empleados que no pertenezcan al 
-- departamento 1 (num empleado, nombre, salario y numero departemento)

SELECT
	e.id_empleado,
	e.nombre,
	e.salario,
	e.id_departamento
FROM empleados AS e
WHERE e.id_departamento > 1 ;
GO

-- selecionar los productos cuyo precio sea superior a 450,
-- codigo, nombre, precio, existencia, utilizar alias de columnas
-- y de la tabla

SELECT
	p.codigo AS [C�digo] ,
	p.nombre AS [Nombre Producto] ,
	p.precio,
	p.existencia
FROM productos AS p
WHERE p.precio  >= 450;
	

	
SELECT
	p.codigo AS [C�digo] ,
	p.nombre AS [Nombre Producto] ,
	p.precio,
	p.existencia
FROM productos AS p
WHERE p.precio  <> 450;

-- FILTRAR POR FECHAS
-- LAS FECHAS DEBEN ESCRIBIRSE ENTRE COMILLAS SIMPLES
-- SE RECOMIENDA UTILIZAR EL FORMATO AAAA-MM-DD

-- Seleccionar todas las ventas realiadas el 24 de diciembre de 2024,
-- mostrar numero de veta, fecha de venta, cliente al que se vendio,
-- y el empleado al que lo vendio

SELECT
	v.id_venta AS [numero de venta], 
	v. fecha AS [fecha venta],
	v.id_cliente  AS [cliente],
	v.id_empleado AS [empleado]
FROM ventas AS v
WHERE fecha = '2025-12-24' ;


SELECT
	v.id_venta AS [numero de venta], 
	v. fecha AS [fecha venta],
	c.nombre AS [cliente],
	e.nombre AS [empleado]
FROM ventas AS v
INNER JOIN 
clientes AS c
ON v.id_cliente = c.id_cliente
INNER JOIN
empleados AS e
ON v.id_empleado = e.id_empleado
WHERE fecha = '2025-12-24' ;

SELECT
	v.id_venta AS numero_venta,
	v.fecha AS [fecha de venta ],
	v.id_cliente cliente
FROM ventas AS v
WHERE v.fecha < '25-02-01';
-- seleccionar todas ls ventas desde el 1 de octubre de 2025
--en adelante 

SELECT 
	v.id_venta AS numero_venta,
	v.fecha AS [fecha de venta ],
	v.id_cliente cliente
	FROM ventas AS v
	WHERE v.fecha >= '25-02-01';

	--VALOR INVENTARIO = PRECIO * EXISTENCIA 
	SELECT 
		p.codigo,
		p.nombre,
		p.precio,
		(precio * existencia) AS valor_inventario
	FROM productos AS p
	WHERE (precio * existencia) >50000
	ORDER BY valor_inventario DESC;

	GO
	--NOTA: SQL server no reconoce el valor del alias dentro del where 
	--en el mismo nivell de consulta, esto ocurre por el orden 
	--logico en que SQL server procesa las partes de una onsulta 

	--orden de ejecucion 
	/*============================================================================
	FROM/JOIN
	WHERE 
	GROUP BY
	HAVING
	SELECT
	DISTINCT
	ORDER BY
	TOP

	==============================================================================*/

	SELECT 
		p.codigo,
		p.nombre,
		p.precio,
		p.existencia,
		(precio * existencia) AS valor_inventario
	FROM productos AS p
	WHERE (precio * existencia) >50000
	ORDER BY p.precio DESC;



	--orden de ejecucion 
	/*============================================================================
	FROM/JOIN
	WHERE 
	GROUP BY
	HAVING
	SELECT
	DISTINCT
	ORDER BY
	TOP
	==============================================================================*/
	/*==============================================================================
	--ORDEN DE ESCRITUR
	SELECT / TOP
	FROM /JOIN
	WHERE
	GROUP BY
	HAVING 
	ORDER BY
	==============================================================================*/

	/* CONSULTS CON OPERADORES LOGICOS (NOT, AND, OR )
	--OPERADOR AND 
	/*
	CONDICION 1| CONDICION 2 | RESULTADO 
	 TRUE          TRUE         TRUE 
	 TRUE          FALSE        FALSE 
	 FALSE         TRUE         FALSE 
	 FALSE         FALSE        FALSE 
	*/

	--MOSTRAR LO SPRODUCTOS CON PRECIO ENTRE $200 Y $300 QUE A DEMAS TENGAN MENOS DE 50 UNIDADES 

	*/

	
	SELECT 
		p.codigo,
		p.nombre,
		p.precio,
		p.existencia
	FROM productos AS p
	WHERE p.precio>=200
	AND p.precio <=300
	AND p.existencia <50.0;
	GO

	--seleccionar los empleados de el departamento 1 cullo salario sea 
	--superior a $25
	SELECT 
		e.id_departamento,
		e.nombre,
		e.salario
	FROM empleados AS e
	WHERE e.id_departamento>25.0
	
	GO

	--ejemplo de el profe7
	SELECT 
		e.id_empleado,
		CONCAT (e.nombre, '',
		e.apellido_paterno, '',
		e.apellido_materno) AS [Nombrecompleto],
		id_departamento AS departamento,
		e.salario
	FROM empleados AS e
	WHERE e.id_departamento=1
	AND e.salario>25
	
	GO
	--Operador logico OR

	/*===============================================

		OR requiere que almenos  una condicion sea verdaadera 

			CONDICION 1| CONDICION 2 | RESULTADO 
	 TRUE          TRUE         TRUE 
	 TRUE          FALSE        TRUE 
	 FALSE         TRUE         TRUE 
	 FALSE         FALSE        FALSE 

	==================================================*/
--Selecionar los produtos con exitencia inferior a 10 o superior 
--a 190
SELECT 
		p.existencia
	FROM productos AS p
	WHERE existencia < 10
	or  existencia>190
	
	GO

	--profe
	SELECT 
		p.codigo,
		p.nombre,
		p.precio,
		p.existencia
	FROM productos AS p
	WHERE p.existencia < 10
	or  p.precio>190
	ORDER BY nombre DESC;
	GO
	/*================================================
	NOT niega una condicion 


	-- OPERADO LOICO NOT 


	CONDICION 1| RESULTADO 
	TRUE		FALSE
	FALSE		TRUE

	=====================================================*/

	--SELECCIONAR LOS PRODUCTOS NO SEA MAYYOR A
	--
	SELECT 
		p.codigo,
		p.nombre,
		p.precio,
		p.existencia
	FROM productos AS p
	WHERE NOT p.precio>400;
	GO

	SELECT 
		p.codigo,
		p.nombre,
		p.precio,
		p.existencia
	FROM productos AS p
	WHERE p.precio<=400
	ORDER BY p.precio DESC;
	GO

	-- Mostrar lo sproductos que no se encuentran dentro del rango 
	-- de $100  a $400

		SELECT 
		p.codigo,
		p.nombre,
		p.precio,
		p.existencia
	FROM productos AS p
	WHERE NOT (p.precio>=100 AND
	 p.precio<=400);
	GO


	/*==============================






	--TODO: INSTRUCCION BETWEEN E IN, LIKE COMPARACIONES CON NULL}
	--OPERADOR BETWEEN 
	--PERMITE COMPROBAR SI UN VALOR WSE ENCUENTRA DENTRO DE UN RANGO INCLUSIVO 
	--SINTAXIS
	--WHERE columna BETWEEN limite_inferior AND limute_superior;

	--MOSTRAR EMPPLEADOS CON SALARIO ENTRE 15000 Y 20000
	*/
	SELECT 
		e.id_empleado,
		e.nombre,
		salario
	FROM empleados AS e
	WHERE e.salario BETWEEN 15000 AND  20000;



		SELECT 
		e.id_empleado,
		e.nombre,
		salario
	FROM empleados AS e
	WHERE e.salario>=15000 AND e.salario<=20000;



	--SELECCIONAR LAS VENTAS DEL PRIMERO DE ENERO DEL 2025 AL 10-01-2025

	SELECT
		v.id_venta,
		v.fecha,
		FORMAT (v.fecha,  'MM') AS [MES ENN DIJITO ],
		FORMAT (v.fecha, 'MMM') AS [NOMBRE MES ],
		FORMAT (v.fecha, 'DD') AS [DIA EN DIJITO],
		FORMAT (v.fecha, 'dddd') AS [ NOMBRE DEL DIA EN INGLES],
		FORMAT (v.fecha, 'MMMM','ES S')AS [ MES EN ESAPÑOL],
		v.id_cliente
	FROM ventas AS v;

SELECT
	v.id_venta,
	v.fecha,
	FORMAT (v.fecha, 'MM') AS [Mes EN Digito],
	FORMAT(v.fecha, 'MMM') AS [Nombre Mes],
	FORMAT (v.fecha, 'dd') AS [Dia en Digito],
	FORMAT(v.fecha, 'dddd') AS [Nombre del Dia en Ingles],
	UPPER(FORMAT(v.fecha, 'MMMM', 'es-ES')) as [Nombre del Mes Español],
	UPPER(FORMAT(v.fecha, 'dddd', 'es-ES')) as [Nombre del Dia Español],
	DATEPART (MONTH, v.fecha) AS [Mes del Año] ,
	v.id_cliente
FROM ventas AS v
WHERE v.fecha BETWEEN '2025-01-01' AND '2025-01-10';

--encontrar el rango de precios de 100 y 400

SELECT
	p.id_producto,
	p.nombre,
	p.precio

FROM productos AS p
WHERE precio NOT BETWEEN 100 and 400;

--Operador IN 
---Permote comparar una column con una lista de valores 
--Sintaxis 
--WHERE columba IN (valor_1,valor,2 valor_n),
--equivallente   a varias condiciones OR conectadas
--MOSTTRAR LOS PRODUCTOS PERTENECIENTES A LAS CATEGORIAS 1,7,12


SELECT 
	p.id_producto,
	p.nombre,
	p.precio,
	p.id_categoria
FROM productos AS p
WHERE p.id_categoria=1
	OR
	p.id_categoria=7
	OR
	p.id_categoria=12;


	--Seleccionar  losdatos de  los clientes 1,10,25,50,100
	SELECT 
		c.id_cliente,
		c.nombre,
		c.correo
	FROM clientes AS c
	WHERE c.id_cliente	IN (1,10,25,50,100);


	--SELECCIONAR LOS DATOS DE LOS DEPARTAMENTOS DE VENTAS, TI O DIRECCION 
	SELECT 
		d.id_departamento AS numero,
		d.nombre AS nombre_departamento
	FROM departamentos AS d
	WHERE d.nombre IN ('ventas', 'TI', 'Direccion');


	--SELECCIONAR TODOS LOS DEPARTAMENTOS QUE NO CORRESPONDAN AL 
	--DEPARTAMENTO 1 O 2
SELECT 
		d.id_departamento AS numero,
		d.nombre AS nombre_departamento
	FROM departamentos AS d
	WHERE d.id_departamento NOT IN (1,2);


	SELECT 
		d.id_departamento AS numero,
		d.nombre AS nombre_departamento
	FROM departamentos AS d
	WHERE NOT (d.id_departamento=1
	OR
	d.id_departamento=2);

	--PRECAUSION CON NOT IN .
	--CUANDO UNA COLUMNCONTIENE NULL, UNA COMPARACION CON (NOT)(IN) PUEDE CPMPORTARSE
	--DE MANERA DIFERENTE A LO ESPERADO 


	--SELECCIONAR TODOS LOS EMPLEADOS QUE NO TENGAN JEFE 

	SELECT 
		*
	FROM empleados AS e



	SELECT 
		e.id_empleado,
		e.nombre,
		e.id_jefe
	FROM empleados AS e
	WHERE id_jefe IS NULL;


	SELECT 
		e.id_empleado,
		e.nombre,
		e.id_jefe
	FROM empleados AS e
	WHERE id_jefe NOT IN (1,2,3);

		SELECT 
		e.id_empleado,
		e.nombre,
		e.id_jefe
	FROM empleados AS e
	WHERE id_jefe NOT IN (1,2,3)
		OR e.id_jefe is NULL;


			SELECT 
		e.id_empleado,
		e.nombre,
		e.id_jefe
	FROM empleados AS e
	WHERE id_jefe NOT IN (1,2,3);



		SELECT 
		e.id_empleado,
		e.nombre,
		e.id_jefe
	FROM empleados AS e
	WHERE 
	
	id_jefe is NULL 
	AND  
	e.id_jefe=4

	-- CUANDO UUSES NULOS NO USES EXPRECIONES TAN COMPLEJAS 
	--OPERADOR LIKE

	--PERMITE BUSCAR PATRONES DENTRO DE PATRONES DE TEXTO
	--SINTAXIS
	--WERE COLUMNA LIKE 'PATRON'
	--LOS PATRONES SON:
	--COMODIN      SIGNIFICADO
	-- %           cero, o varios caracteres
	-- _           exactamente un caracter
	-- [abc]	   un caracter incluido en la lista
	-- [a-f]       un caracter incluido en el rango
	-- [^abc]     un caracter incluido en la lista
	
	--selecciona los datos de los producto s donde el codigo de el enlace enpie ce con 
	-- P00
	SELECT 
	*
	FROM productos
	WHERE codigo LIKE 'P00%'
