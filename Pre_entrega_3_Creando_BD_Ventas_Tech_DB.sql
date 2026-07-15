-- ══════════════════════════════════════════
-- Pre-entrega N°3
-- Autor: Carmen Atauchi
-- ══════════════════════════════════════════
-- ── SECCIÓN DDL ──────────────────────────

CREATE DATABASE Ventas_Tech_DB; -- Crea la base de datos

USE Ventas_Tech_DB; -- Selecciona la base de datos donde se ejecutará el script

-- Elimina la tabla existente antes de crear una nueva
-- Cada registro hace referencia a una tabla
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

-- Creación de tablas 

CREATE TABLE categorias ( -- Creación de tabla categoría
id_categoria INT NOT NULL IDENTITY(1,1) PRIMARY KEY, -- Identificador único (PK)
nombre_categoria VARCHAR(50) NOT NULL, -- Nombre de la categoría
descripcion VARCHAR(200) -- Descripción de la categoría
);

CREATE TABLE clientes ( -- Creación de tabla clientes
id_cliente INT NOT NULL IDENTITY(1,1) PRIMARY KEY, -- Identificador único (PK)
nombre VARCHAR(100) NOT NULL, -- Nombre del cliente
correo VARCHAR(100) NOT NULL UNIQUE, -- Correo único del cliente 
ciudad VARCHAR(50), -- Ciudad del cliente 
fecha_registro DATE NOT NULL -- Fecha de registro del cliente
);

CREATE TABLE productos ( -- Creación de tabla productos
id_producto INT NOT NULL IDENTITY(1,1) PRIMARY KEY, -- Identificador único (PK)
nombre_producto VARCHAR(100) NOT NULL, -- Nombre del producto
id_categoria INT NOT NULL, -- Identificador de la categoría (FK)
precio DECIMAL(10,2) NOT NULL, -- Precio del producto
stock INT NOT NULL DEFAULT 0, -- Stock disponible (valor inicial: 0)
activo BIT NOT NULL DEFAULT 1, -- 1 = Disponible, 0 = Descontinuado

CONSTRAINT FK_productos_categorias
FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE ventas ( -- Creación de tabla ventas
id_venta INT NOT NULL IDENTITY(1,1) PRIMARY KEY, -- Identificador único (PK)
id_cliente INT NOT NULL, -- Identificador del cliente (FK)
id_producto INT NOT NULL, -- Identificador del producto (fk)
cantidad INT NOT NULL, -- Cantidad de unidades vendidas
precio_unitario DECIMAL(10,2) NOT NULL, -- Precio unitario generado por la venta
fecha_venta DATE NOT NULL, -- fecha de registro de venta

CONSTRAINT FK_ventas_clientes
FOREIGN KEY (id_cliente) 
REFERENCES clientes(id_cliente),

CONSTRAINT FK_ventas_productos
FOREIGN KEY (id_producto) 
REFERENCES productos(id_producto)
);


-- ── SECCIÓN DML ──────────────────────────

-- INSERT INTO
-- Inserción de datos iniciales de la tabla categorias.
-- Cada registro representa una categoria.

INSERT INTO categorias 
(nombre_categoria, descripcion)
VALUES ('Computación','Laptops, PCs y monitores');

INSERT INTO categorias 
(nombre_categoria, descripcion)
VALUES ('Accesorios','Periféricos y complementos');

INSERT INTO categorias 
(nombre_categoria, descripcion)
VALUES ('Audio','Auriculares y parlantes');

INSERT INTO categorias 
(nombre_categoria, descripcion)
VALUES ('Almacenamiento','Discos y memorias');

-- Inserción de datos iniciales de la tabla clientes.
-- Cada registro representa un cliente registrado.

INSERT INTO clientes 
(nombre, correo, ciudad, fecha_registro)
VALUES ('María López','maria@mail.com','Buenos Aires','2024-01-05');

INSERT INTO clientes 
(nombre, correo, ciudad, fecha_registro)
VALUES ('Carlos Ruiz','carlos@mail.com','Córdoba','2024-01-10');

INSERT INTO clientes 
(nombre, correo, ciudad, fecha_registro)
VALUES ('Ana Gómez','ana@mail.com','Rosario','2024-02-01');

INSERT INTO clientes 
(nombre, correo, ciudad, fecha_registro)
VALUES ('Pedro Sanz','pedro@mail.com','Mendoza','2024-02-15');

INSERT INTO clientes 
(nombre, correo, ciudad, fecha_registro)
VALUES ('Laura Torres','laura@mail.com','Tucumán','2024-03-01');

-- Inserción de datos iniciales de la tabla productos.
-- Cada registro representa un producto.

INSERT INTO productos 
(nombre_producto, id_categoria, precio, stock, activo)
VALUES ('Laptop Pro 15',1,1200.00,15,1);

INSERT INTO productos
(nombre_producto, id_categoria, precio, stock, activo)
VALUES ('Mouse Inalámbrico',2,28.00,80,1);

INSERT INTO productos 
(nombre_producto, id_categoria, precio, stock, activo)
VALUES ('Monitor 4K 27"',1,450.00,12, 1);

INSERT INTO productos
(nombre_producto, id_categoria, precio, stock, activo)
VALUES ('Auriculares BT Pro',3,120.00, 35, 1);

INSERT INTO productos 
(nombre_producto, id_categoria, precio, stock, activo)
VALUES ('SSD Externo 1TB',4,130.00,18, 1);

INSERT INTO productos 
(nombre_producto, id_categoria, precio, stock, activo)
VALUES ('Teclado Mecánico',2,95.00, 40, 1);

-- Inserción de datos iniciales de la tabla ventas.
-- Cada registro representa una venta generada.


INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (1,1,2,1200.00,'2024-03-05');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (2,2,5,28.00,'2024-03-06');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (3,3,1,450.00,'2024-03-07');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (1,4,2,120.00,'2024-03-08');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (4,5,3,130.00,'2024-03-10');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (2,6,4,95.00,'2024-03-11');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (5,1,1,1200.00,'2024-03-12');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (3,2,8,28.00,'2024-03-13');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (4,4,1,120.00,'2024-03-14');

INSERT INTO ventas 
(id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES (5,3,2,450.00,'2024-03-15');

-- SELECT validaciones
-- Validación de los datos registrados en las tablas.
SELECT * FROM categorias;
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;
