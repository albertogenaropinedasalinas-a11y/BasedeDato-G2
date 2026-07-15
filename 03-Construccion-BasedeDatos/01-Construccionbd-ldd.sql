-- Crea una base de datos
CREATE DATABASE universidad;
GO

-- Utilizar la base de datos
USE universidad;
GO

-- crear una tabla
CREATE TABLE alumno (
alumno_id INT,
nombre VARCHAR (100),
edad INT
);
GO

CREATE TABLE alumno_2(
	alumno_id INT,
	nombre VARCHAR (100),
	apellido_paterno VARCHAR (50),
	apellido_meterno VARCHAR (50),
	fecha_nacimiento DATE,
	correo VARCHAR (45)
);
GO

-- Restricciones

CREATE TABLE alumno_3(
	alumno_id INT PRIMARY KEY,
	nombre VARCHAR(100),
	correo VARCHAR (40),
);
GO

CREATE TABLE alumno_4(
	alumno_id INT NOT NULL,
	nombre VARCHAR(100),
	correo VARCHAR (40),
	CONSTRAINT pk_alumno_4
	PRIMARY KEY (alumno_id)
);
GO

INSERT INTO alumno_4
VALUES (1, 'PANFILO', 'correo1@correo.com');

INSERT INTO alumno_4
VALUES (2, 'monico', 'correo1@correo.com');

-- primari key con idenity

CREATE TABLE profesor (
	profesor_id INT NOT NULL IDENTITY (1, 1),
	nombre VARCHAR(50) NOT NULL,
	edad INT NULL,
	CONSTRAINT pk_profesor
	PRIMARY KEY (profesor_id)
);
GO

INSERT INTO profesor
VALUES ('GERMAN', 29),
		('MARICHA', 22);

SELECT *
FROM profesor;

-- restriccion UNIQUE
CREATE TABLE materia(
	materia_id INT NOT NULL IDENTITY(1,1),
	correo VARCHAR (50) NOT NULL UNIQUE

);

CREATE TABLE materia_2(
	materia_id INT NOT NULL IDENTITY(1,1),
	correo VARCHAR (50) NOT NULL UNIQUE,
	CONSTRAINT pk_materia_2
	PRIMARY KEY (materia_id),
	CONSTRAINT uq_materia_2_correo
	UNIQUE (correo)

);
GO

INSERT INTO materia_2
VALUES('correo@correo.com');


INSERT INTO materia_2
VALUES('correo3@correo.com');

-- comentario

CREATE TABLE categoria(
categoria_id INT NOT NULL IDENTITY(1,1),
nombre VARCHAR(30) NOT NULL,
activo BIT 
CONSTRAINT df_categoria_activo
DEFAULT 1,
CONSTRAINT pk_categoria
PRIMARY KEY (categoria_id),
CONSTRAINT uq_categoria_nombre
UNIQUE (nombre)

);
GO


DROP TABLE categoria;

INSERT INTO categoria
VALUES ('Carnes Frias',1);

INSERT INTO categoria
VALUES ('Carnes calientes',DEFAULT);

INSERT INTO categoria (nombre)
VALUES ('Chochos');


--Restriccion check
-- Opcion de construccion 1

CREATE TABLE producto (
	producto_id INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(20) NOT NULL UNIQUE,
	precio DECIMAL (10, 2) NOT NULL CHECK (precio >0),
	existencia INT NOT NULL CHECK (existencia>0 AND existencia<=100), 
	activo BIT NOT NULL DEFAULT 1,
	
);
GO

DROP TABLE producto;


INSERT INTO producto 
VALUES ('Pitufo ', -200,99,0 );


INSERT INTO producto 
VALUES ('Pitufo ', 200,99,0 );


INSERT INTO producto 
VALUES ('Quemadita ', 200,100,DEFAULT );



INSERT INTO producto (nombre, existencia, precio)
VALUES ('Pantera Rosa ', 47,80);


SELECT *
FROM producto;
-- Opcion de construccion 2

CREATE TABLE producto (
	producto_id INT IDENTITY(1,1) 
	CONSTRAINT pk_producto
	PRIMARY KEY,
	nombre VARCHAR(20) NOT NULL 
	UNIQUE,
	precio DECIMAL (10, 2) NOT NULL
	CONSTRAINT ck_producto_precio
	CHECK (precio >0),
	existencia INT NOT NULL 
	CONSTRAINT ck_producto_existencia
	CHECK (existencia>0 AND existencia<=100), 
	activo BIT NOT NULL 
	CONSTRAINT df_producto_activo
	DEFAULT 1
	);
	GO

	DROP TABLE producto;
	GO


	--Opcioon de construcccion 3
	CREATE TABLE producto (
		 producto_id INT NOT NULL,
		 nombre VARCHAR(20) NOT NULL,
		 descripcion VARCHAR(80) NULL,
		 precio DECIMAL(10,2) NOT  NULL,
		 existencia INT NOT NULL,
		 activo BIT NOT NULL 
		CONSTRAINT df_producto_activo
		DEFAULT 1
		-- RESTRICCION PK
		CONSTRAINT pk_producto
		PRIMARY KEY (producto_id),
		-- RESTRICCION UNICA
		CONSTRAINT uq_producto_nombre
		UNIQUE (nombre),
		-- RESTRICCION CHECK PRECIO
		CONSTRAINT ck_producto_precio
		CHECK (precio>0.0), 
		-- RESTRICCION CHECK PARA EXISTENCIA
		CONSTRAINT ck_producto_existencia
		CHECK (existencia BETWEEN 1 AND 100)
	
	);
	GO
		DROP TABLE producto;
	GO
	

	
INSERT INTO producto 
VALUES (1,'Pitufo ',NULL, 200,99,0 );


INSERT INTO producto 
VALUES (2,'Quemadita ',NULL, 200,100,DEFAULT );



INSERT INTO producto (producto_id, nombre, existencia, precio)
VALUES (3,'Pantera Rosa ',NULL, 47,80);


SELECT *
FROM producto;

-- CREA  UNA BASE DE DATOS PARA EMPRESA PATITO

--CREAR LA BD
CREATE DATABASE empresa_patito;
GO

--USAR  BASE DE DATOS
USE empresa_patito;
GO

-- RESTRICCION DE FOREN KEY

CREATE TABLE provedor (
	provedor_id INT NOT NULL IDENTITY(1,1),
	empresa VARCHAR(35) NOT NULL,
	direccion VARCHAR(80) NULL,
	limite_credito DECIMAL(10,2) NOT NULL,
	--PRIMARY KEY
	CONSTRAINT pk_provedor
	PRIMARY KEY (provedor_id),
	--UNIQUE
	CONSTRAINT uq_provedor_empresa
	UNIQUE (empresa),
	--CHECK PARA LIMITE DE CREDITO
	CONSTRAINT ck_provedor_limite_credito 
	CHECK (limite_credito>0.0 AND limite_credito<=100000)
);
GO

CREATE TABLE producto (
	fabricante_id CHAR(3) NOT NULL,
	producto_id INT NOT NULL,
	nombre VARCHAR(20) NOT NULL
	CONSTRAINT uq_producto_nombre
	UNIQUE,
	stock INT NOT NULL
	CONSTRAINT ck_producto_stock
	CHECK (stock BETWEEN 1 AND 100),
	precio DECIMAL(10,2) NOT NULL
	CONSTRAINT ck_producto_precio
	CHECK (precio >0.0),
	activo BIT NOT NULL
	CONSTRAINT df_producto_activo
	DEFAULT 1,
	provedor_id INT NOT NULL,
	CONSTRAINT pk_prioducto
	PRIMARY KEY (fabricante_id, producto_id),
	CONSTRAINT fk_producto_provedor
	FOREIGN KEY (provedor_id)
	REFERENCES provedor (provedor_id)
);
GO
--INTEGRIDADES REFERENCIALES ON DELETE Y ONE UPDATE 
--NO ACTION,ASCADE SET NULL SET DEFAULT
CREATE DATABASE construccion;
GO
USE construccion;
GO
-- NO ACTION

CREATE TABLE cliente (
cliente_id INT 
CONSTRAINT pk_cliente
PRIMARY KEY,
empresa VARCHAR (20)
CONSTRAINT uq_cliente_empresa
UNIQUE,
direccion VARCHAR(50),
tel VARCHAR (15) NOT NULL,
activo BIT NOT NULL,
created_at DATETIME2 NOT NULL
CONSTRAINT df_cliente_created_at
DEFAULT SYSDATETIME (),
updated_at DATETIME NOT NULL
DEFAULT SYSDATETIME ()
);
GO

CREATE TABLE telefono (
	telefono_id INT IDENTITY (1,1),
	numero_telefono VARCHAR(15) NOT NULL,
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_telefono_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_telefono_updated_at
	DEFAULT SYSDATETIME(),
	cliente_id INT,
	CONSTRAINT pk_telefono
	PRIMARY KEY (telefono_id),
	CONSTRAINT uq_telefono_numero_telefono
	UNIQUE (numero_telefono),
	CONSTRAINT ck_telefono_numero_telefono
	CHECK (numero_telefono LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]'),
	CONSTRAINT fk_telefono_cliente
	FOREIGN KEY (cliente_id)
	REFERENCES cliente (cliente_id)
	ON DELETE NO ACTION
	ON UPDATE NO ACTION

);
GO

INSERT INTO cliente
VALUES (1,'Patito de Hule',NULL,'773-NUL-658',1,DEFAULT,DEFAULT);

INSERT INTO cliente (cliente_id, empresa, tel, activo)
VALUES (2,'Taqueria Mr.Linux','7731234567',1);

INSERT INTO telefono (numero_telefono, cliente_id)
VALUES ('551-234-5678',1);

INSERT INTO telefono (numero_telefono, cliente_id)
VALUES ('551-234-5653',1),
	   ('145-132-1255',1),
	   ('773-132-1255',1),
	   ('773-101-1255',1),
	   ('775-132-1277',2);

SELECT * FROM cliente
SELECT * FROM telefono
DROP TABLE telefono


-- Elimina al hijo
DELETE FROM telefono
WHERE (cliente_id = 1);

-- Elimina al padre
DELETE FROM cliente
WHERE (cliente_id = 1);

-- actualizar en on update en no action 

-- Actaliza el hijo (poniendolo en nulo)
UPDATE telefono
SET cliente_id =null
WHERE cliente_id = 2;
-- Actualiza el padre
UPDATE cliente 
SET cliente_id = 3
WHERE cliente_id = 2;
-- ACTUALIZA EL IDE DEL HIJO CON EL DEL PADRE 
UPDATE telefono
SET cliente_id = 3
WHERE cliente_id IS NULL;

SELECT * FROM cliente
SELECT * FROM telefono

-- INTEGRIFDAD REFERENCIAL ON DELETE ON UPDATE CASCADE 
CREATE TABLE cliente (
cliente_id INT 
CONSTRAINT pk_cliente
PRIMARY KEY,
empresa VARCHAR (20)
CONSTRAINT uq_cliente_empresa
UNIQUE,
direccion VARCHAR(50),
tel VARCHAR (15) NOT NULL,
activo BIT NOT NULL,
created_at DATETIME2 NOT NULL
CONSTRAINT df_cliente_created_at
DEFAULT SYSDATETIME (),
updated_at DATETIME NOT NULL
DEFAULT SYSDATETIME ()
);
GO

CREATE TABLE telefono (
	telefono_id INT IDENTITY (1,1),
	numero_telefono VARCHAR(15) NOT NULL,
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_telefono_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_telefono_updated_at
	DEFAULT SYSDATETIME(),
	cliente_id INT,
	CONSTRAINT pk_telefono
	PRIMARY KEY (telefono_id),
	CONSTRAINT uq_telefono_numero_telefono
	UNIQUE (numero_telefono),
	CONSTRAINT ck_telefono_numero_telefono
	CHECK (numero_telefono LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]'),
	CONSTRAINT fk_telefono_cliente
	FOREIGN KEY (cliente_id)
	REFERENCES cliente (cliente_id)
	ON DELETE CASCADE
	ON UPDATE CASCADE

);
GO

DROP TABLE telefono;
SELECT * FROM cliente
SELECT * FROM telefono

INSERT INTO cliente
VALUES (1,'Patito de Hule',NULL,'773-NUL-658',1,DEFAULT,DEFAULT);

INSERT INTO telefono (numero_telefono, cliente_id)
VALUES ('551-234-5653',1),
	   ('145-132-1255',1),
	   ('773-132-1255',1);

	   --ELIMINAR EN CASCADA 
	   -- ELIMINAR EL PADRE 

	   DELETE FROM cliente 
	   WHERE cliente_id =1;

	   --Actualizar een on update
		UPDATE cliente
		SET cliente_id =10
		WHERE cliente_id =1;

	   DROP TABLE telefono;
	   -- insertar de nuevo 
	   INSERT INTO cliente

INSERT INTO cliente
VALUES (1,'Patito de Hule',NULL,'773-NUL-658',1,DEFAULT,DEFAULT);

INSERT INTO telefono (numero_telefono, cliente_id)
VALUES ('551-234-5653',1),
	   ('145-132-1255',1),
	   ('773-132-1255',1);
