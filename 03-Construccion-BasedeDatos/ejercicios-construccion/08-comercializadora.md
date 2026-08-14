```SQL
CREATE DATABASE comercializacion;
GO
USE comercializacion;
GO

-- =========================================================
-- 1. TABLA: producto
-- =========================================================
CREATE TABLE producto (
    numero_producto CHAR(3) NOT NULL,
    numero_fab CHAR(5) NOT NULL,
    descripcion VARCHAR(50) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    existencia INT NOT NULL,
    
    CONSTRAINT pk_producto 
    PRIMARY KEY (numero_producto, numero_fab),
    CONSTRAINT uq_producto_descripcion 
    UNIQUE (descripcion),
    CONSTRAINT ck_producto_precio_unitario 
    CHECK (precio_unitario > 0.0),
    CONSTRAINT ck_producto_existencia 
    CHECK (existencia BETWEEN 1 AND 1000)
);
GO

-- =========================================================
-- 2. TABLA: oficina
-- =========================================================
CREATE TABLE oficina (
    numero_oficina INT NOT NULL,
    ciudad VARCHAR(30) NOT NULL,
    region VARCHAR(20),
    objetivo DECIMAL(10,2) NOT NULL,
    ventas DECIMAL(10,2) NOT NULL,
    numero_empl INT NOT NULL,
    
    CONSTRAINT pk_oficina
    PRIMARY KEY (numero_oficina),
    CONSTRAINT ck_oficina_region 
    CHECK (region IN ('ESTE', 'OESTE'))
);
GO

/* Se corrigió "ALERT" por "ALTER" y se agregó la coma que faltaba arriba */
ALTER TABLE oficina
ADD CONSTRAINT uq_oficina_ciudad UNIQUE (ciudad);
GO

-- =========================================================
-- 3. TABLA: representante
-- (Se movió hacia arriba porque 'cliente' y 'pedido' dependen de ella)
-- =========================================================
CREATE TABLE representante (
    representante_id INT NOT NULL IDENTITY (1,1),
    nombre VARCHAR(20) NOT NULL,
    apellido_paterno VARCHAR(18) NOT NULL,
    apellido_materno VARCHAR(18) NULL,
    cuota DECIMAL(10,2) NOT NULL,
    ventas DECIMAL(10,2),
    fecha_nacimiento DATE NOT NULL,
    puesto VARCHAR(30) NOT NULL,
    representante_id_jefe INT, 
    numero_oficina INT NOT NULL, 
    
    CONSTRAINT pk_representante 
    PRIMARY KEY (representante_id),
    CONSTRAINT ck_representantecuota 
    CHECK (cuota > 0.0),
    -- Corrección: Se cambió 'venta' por 'ventas' (como se declaró arriba)
    CONSTRAINT ck_representante_venta 
    CHECK (ventas > 0.0), 
    -- Corrección: Se quitó el espacio en blanco de 'representante_id _jefe'
    CONSTRAINT fk_representante_representante 
    FOREIGN KEY (representante_id_jefe) 
    REFERENCES representante (representante_id),
    CONSTRAINT fk_representante_oficina 
    FOREIGN KEY (numero_oficina) 
    REFERENCES oficina (numero_oficina)
);
GO

-- =========================================================
-- 4. TABLA: cliente
-- =========================================================
/* Corrección: Se arregló "TABLLE crliente" por "TABLE cliente" */
CREATE TABLE cliente (
    cliente_id INT NOT NULL 
    IDENTITY (1,1) CONSTRAINT 
    pk_cliente PRIMARY KEY,
    empresa VARCHAR(30) NOT NULL 
    CONSTRAINT uq_cliente_empresa UNIQUE,
    limite_credito DECIMAL(10,2) NOT NULL 
    CONSTRAINT ck_cliente_limite_credito 
    CHECK (limite_credito BETWEEN 1000 AND 10000),
    representante_id INT,
    
    -- Se añade la llave foránea hacia representante
    CONSTRAINT fk_cliente_representante 
    FOREIGN KEY (representante_id) 
    REFERENCES representante (representante_id)
);
GO

-- =========================================================
-- 5. TABLA: pedido
-- =========================================================
CREATE TABLE pedido (
    pedido_id INT NOT NULL IDENTITY (1,1) 
    CONSTRAINT pk_pedido 
    PRIMARY KEY (pedido_id),
    fecha_pedido DATETIME2 NOT NULL
    CONSTRAINT df_fecha_pedido 
    DEFAULT SYSDATETIME(),
    representante_id INT NOT NULL 
    CONSTRAINT fk_pedido_representante 
    FOREIGN KEY (representante_id) 
    REFERENCES representante (representante_id),
    cliente_id INT NOT NULL 
    CONSTRAINT fk_pedido_cliente 
    FOREIGN KEY (cliente_id) 
    REFERENCES cliente (cliente_id)
);
GO

-- =========================================================
-- 6. TABLA: detalle_pedido
-- =========================================================
CREATE TABLE detalle_pedido (
    pedido_id INT NOT NULL,
    numero_producto CHAR(3) NOT NULL,
    numero_fab CHAR(5) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    cantidad INT NOT NULL,
    
    -- Corrección: Se ordenaron y separaron adecuadamente los constraints con comas
    CONSTRAINT ck_detalle_pedido_precio 
    CHECK (precio > 0.0),
    CONSTRAINT ck_detalle_pedido_cantidad 
    CHECK (cantidad > 0),
    CONSTRAINT pk_detalle_pedido 
    PRIMARY KEY (pedido_id, numero_producto, numero_fab),
    
    -- Corrección: Hacía referencia a la tabla 'pedido_id' en lugar de 'pedido'
    CONSTRAINT fk_detalle_pedido_pedido 
    FOREIGN KEY (pedido_id) 
    REFERENCES pedido (pedido_id),
    
    -- Corrección: Se quitó el espacio en 'numero fab' por 'numero_fab'
    CONSTRAINT fk_detalle_pedido_producto 
    FOREIGN KEY (numero_producto, numero_fab)
    REFERENCES producto (numero_producto, numero_fab)
);
GO


//* Se ejecuta aquí abajo porque 'representante' ya existe en este punto del script */
ALTER TABLE oficina 
ADD CONSTRAINT fk_oficina_representante 
FOREIGN KEY (numero_empl) REFERENCES representante (representante_id);
GO

/* Se removió de la creación de la tabla cliente y se aplica aquí mediante ALTER */
ALTER TABLE cliente 
ADD CONSTRAINT fk_cliente_representante 
FOREIGN KEY (representante_id) REFERENCES representante (representante_id);
GO

```
![Ejercicio8 Construccion](../../img/costruccion/comercializadora.png)