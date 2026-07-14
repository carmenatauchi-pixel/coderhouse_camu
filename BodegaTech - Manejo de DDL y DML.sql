-- ══════════════════════════════════════════
-- BodegaTech — Script de Inventario
-- Autor: Carmen Atauchi
-- Fecha: 14/07/2026
-- ══════════════════════════════════════════
-- ── SECCIÓN DDL ──────────────────────────

CREATE DATABASE BodegaTech; -- Crea la base de datos del sistema de inventario

USE BodegaTech; -- Selecciona la base de datos donde se ejecutará el script

DROP TABLE IF EXISTS inventario; -- Elimina la tabla existente antes de crear una nueva

CREATE TABLE inventario ( -- Creación de tabla inventario
id_producto INT NOT NULL IDENTITY(1,1) PRIMARY KEY, -- Identificador único (PK)
nombre_producto VARCHAR(100) NOT NULL, -- Nombre del producto
categoria VARCHAR(50) NOT NULL, -- Categoría del producto
precio_unitario DECIMAL(10,2) NOT NULL, -- Precio por unidad USD
stock_actual INT NOT NULL, -- Unidades disponibles
stock_minimo INT NOT NULL, -- Unidad mínima de reposición
fecha_ingreso DATE NOT NULL, -- Fecha de ingreso al inventario
activo BIT NOT NULL -- 1 = Disponible, 0 = Descontinuado
);

-- ── SECCIÓN DML ──────────────────────────

-- INSERT INTO
-- Inserción de datos iniciales del inventario.
-- Cada registro representa un producto disponible para la venta.

INSERT INTO inventario 
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Laptop Pro 15','Computación',1200.00,15,3,'2024-01-10',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Mouse Inalámbrico','Accesorios',28.00,80,10,'2024-01-10',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Monitor 4K27"','Computación',450.00,12,2,'2024-01-15',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Teclado Mecánico','Accesorios',95.00,40,5,'2024-01-15',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Laptop Basic 14','Computación',650.00,20,3,'2024-02-01',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Auriculares BT Pro','Audio',120.00,35,5,'2024-02-01',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Hub USB-C7 puertos','Accesorios',45.00,60,10,'2024-02-10',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Webcam HD 1080p','Accesorios',85.00,25,5,'2024-02-10',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('SSD Externo 1TB','Almacenamiento',130.00,18,3,'2024-03-01',1);

INSERT INTO inventario
(nombre_producto,categoria,precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES ('Parlantes Bluetooth','Audio',60.00,45,8,'2024-03-01',1);

-- UPDATE ventas del día
-- Registro de ventas del día
-- Actualiza el stock disponible de los productos vendidos

UPDATE inventario SET stock_actual=stock_actual-3
WHERE nombre_producto = 'Laptop Pro 15' 
AND id_producto=1

UPDATE inventario SET stock_actual=stock_actual-12
WHERE nombre_producto = 'Mouse Inalámbrico' 
AND id_producto=2

UPDATE inventario SET stock_actual=stock_actual-5
WHERE nombre_producto = 'Auriculares BT Pro' 
AND id_producto=6

-- UPDATE producto descontinuado
-- Marca un producto como descontinuado cambiando su estado a inactivo

UPDATE inventario SET activo=0
WHERE nombre_producto ='Webcam HD 1080p'
AND id_producto=8

-- SELECT validaciones
-- Validación de los datos registrados en el inventario.
SELECT * FROM inventario
