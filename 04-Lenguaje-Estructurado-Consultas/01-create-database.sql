/*-------------------------------------------------------------------------------------------
DQL (data ql lenguach)
Archivo: 01 create database.sql
Base de Datos: comercial_db

Descripcion : crea la base de datos para la practica del lenguaje 

---------------------------------------------------------------------------------------------*/

USE master;
GO

IF DB ID ('comercial_db') IS NOT NULL
BEGIN
    ALTER DATABASE comercial_db
    SET SINGLE Users
    WITH ROLLBACK IMMEDIATE;

    DROP DATABASE comercial_db;
    GO
    CREATE DATABASE comercial_db;

    USE comercial_db;
    GO 

    PRINT 'BASE DE DATOS COMERCIAL_DB CREADA CORRECTAMENTE' 
