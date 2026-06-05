CREATE DATABASE bdejemplo;

USE dbejemplo;

CREATE TABLE categoria(
	id INT NOT NULL,
	nombre VARCHAR(50) NOT NULL,
	CONSTRAINT pk_categoria
	PRIMARY KEY (id)
);


INSERT INTO categoria
VALUES(1, 'CARNES fRIAS'),
	(2, 'VINOS Y LICORES');	
	
SELECT * FROM categoria;


--MANEJO DE ERRORES NULOS
USE bdejemplo;
GO

CREATE TABLE alumno(
    idAlumno INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL,
    apellidoPaterno VARCHAR(20) NOT NULL,
    apellidoMaterno VARCHAR(20) NULL,
    fechaNaci DATE NOT NULL,
    calle VARCHAR(50) NOT NULL,
    numeroInt INT,
    numeroExt INT
);


INSERT INTO alumno
VALUES (1, 'Monserrath', 'Muñoz', NULL, '2007-07-17', 'Calle del infierno', NULL, 666);


INSERT INTO alumno
VALUES (2, 'andablo', 'Muñoz', NULL, '2007-06-16', 'Calle del infierno', NULL, 666);

INSERT INTO alumno (idAlumno, nombre, apellidoPaterno, fechaNaci, calle)
VALUES (3, 'cristofer', 'Garcia', 'Luna', '2007-11-03', 'conocida');

SELECT *
FROM alumno;

--Razon de cardinalidad 1:N

CREATE TABLE categoria2(
    categoriaId INT NOT NULL,
    nombre VARCHAR(20) NOT NULL,
    CONSTRAINT pk_categoria2
    PRIMARY KEY (categoriaId)

);

CREATE TABLE producto2(
    producto INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(35) NOT NULL,
    exustencia INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    categoriaId INT,
    CONSTRAINT fk_producto2_categoria2
    FOREIGN KEY (categoriaId)
    REFERENCES categoria2(categoriaId)

);
