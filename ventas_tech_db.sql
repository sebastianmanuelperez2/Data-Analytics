CREATE DATABASE ventas_tech_db;

USE ventas_tech_db;

-- DROP

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

-- CREATE

CREATE TABLE categorias (
id_categoria INT PRIMARY KEY,
nombre_categoria VARCHAR(50) NOT NULL,
descripcion VARCHAR(200) NOT NULL
);

CREATE TABLE clientes (
id_cliente INT PRIMARY KEY,
nombre VARCHAR (100) NOT NULL,
email VARCHAR (100) NOT NULL,
ciudad VARCHAR (50),
fecha_registro DATE NOT NULL
);

CREATE TABLE productos (
id_producto INT PRIMARY KEY,
nombre_producto VARCHAR (100) NOT NULL,
id_categoria INT,
precio DECIMAL (10,2) NOT NULL,
stock INT DEFAULT (0),
activo BIT DEFAULT (1)
FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE ventas (
id_venta INT PRIMARY KEY,
id_cliente INT,
id_producto INT,
cantidad INT NOT NULL,
precio_unitario DECIMAL (10,2) NOT NULL,
fecha_venta DATE NOT NULL
FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- INSERT

INSERT INTO categorias (id_categoria, nombre_categoria, descripcion) VALUES
  (1, 'Computación',    'Laptops, PCs y monitores'),
  (2, 'Accesorios',     'Periféricos y complementos'),
  (3, 'Audio',          'Auriculares y parlantes'),
  (4, 'Almacenamiento', 'Discos y memorias');


  INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  (2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  (3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  (4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  (5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

  INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
  (1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
  (2, 'Mouse Inalámbrico',  2,   28.00, 80, 1),
  (3, 'Monitor 4K 27',      1,  450.00, 12, 1),
  (4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
  (5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
  (6, 'Teclado Mecánico',   2,   95.00, 40, 1);

  INSERT INTO ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 2, 5,   28.00, '2024-03-06'),
  ( 3, 3, 3, 1,  450.00, '2024-03-07'),
  ( 4, 1, 4, 2,  120.00, '2024-03-08'),
  ( 5, 4, 5, 3,  130.00, '2024-03-10'),
  ( 6, 2, 6, 4,   95.00, '2024-03-11'),
  ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
  ( 8, 3, 2, 8,   28.00, '2024-03-13'),
  ( 9, 4, 4, 1,  120.00, '2024-03-14'),
  (10, 5, 3, 2,  450.00, '2024-03-15');

  -- VALIDACIÓN

SELECT * FROM categorias;   -- esperado: 4 filas
SELECT * FROM clientes;     -- esperado: 5 filas
SELECT * FROM productos;    -- esperado: 6 filas
SELECT * FROM ventas;       -- esperado: 10 filas

-- CONSULTA 1
-- Total Facturado
select sum(precio_unitario*cantidad) as Total_Facturado from ventas;

--Cantidad de Pedidos 
select count(*) as Numero_de_Pedidos from ventas;

-- Ticket promedio
select avg(precio_unitario*cantidad) as Ticket_Promedio from ventas;

-- Agrupar
select month (fecha_venta) as Mes,sum(precio_unitario*cantidad) as Total_Facturado, count(*) as Numero_de_Pedidos, avg(precio_unitario*cantidad) as Ticket_Promedio from ventas group by month(fecha_venta);

-- CONSULTA 2
select top 5 id_producto,sum (cantidad*precio_unitario) as Facturado, sum(cantidad) as Unidades_Totales_Vendidas from ventas group by id_producto order by Facturado desc;

-- CONSULTA 3
select id_cliente, sum(precio_unitario*cantidad) as Total_Gastado, count(*) as Pedidos from ventas group by id_cliente having count(*)>1;

--CONSULTA 4
with factura_producto as ( select id_producto, sum(precio_unitario*cantidad) as Factura_id_producto from ventas group by id_producto)
select id_producto, Factura_id_producto, case when Factura_id_producto> (select  avg(Factura_id_producto) from factura_producto) then 'Por encima' else 'Por debajo' end as Por_encima_o_debajo_del_promedio from factura_producto order by id_producto;

--Analisis:
-- El producto 1 representa más del 55% de lo facturado, sin embrago, el producto con mayor rotación es el 2, con el 50% de ventas en unidades.
-- Las ventas realizadas al cliente 1 y 5, representan más del 70% de las ventas totales.
-- Unicamente dos productos facturan más de la media el 1 y el 3.
