USE ventas_tech_db;

--Consulta 1: Consolidar la información fundamental en una unica tabla
Select fecha_venta as fecha, clientes.nombre as Cliente, ventas.id_cliente, cantidad, precio_unitario, nombre_producto as Producto, nombre_categoria as Categoria, ciudad, cantidad*precio_unitario as total_venta from ventas
inner join clientes on ventas.id_cliente=clientes.id_cliente
inner join productos on ventas.id_producto=productos.id_producto
inner join categorias on productos.id_categoria=categorias.id_categoria
order by ventas.id_cliente
-- Hallazgo: El cliente 1 es el cliente con más dinero invertido, segido del cliente 5.

INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (6, 'Julián Ortiz', 'julian@mail.com', 'Salta',   '2024-03-20'),
  (7, 'Sofía Paz',    'sofia@mail.com',  'Neuquén', '2024-03-22');

INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
 (7, 'Webcam HD', 2, 65.00, 25, 1);

-- Consulta 2: Visualización de clientes sin ventas asociadas
Select nombre, email, fecha_registro from clientes
left join ventas on clientes.id_cliente=ventas.id_cliente
where ventas.id_venta is null;
-- Hallazgo: Se identificaron 2 clientes sin compras registradas. Los clientes Julian Ortiz y Sofia Paz no registran ventas asociadas
-- CRM puede utilizar esta información para desarrollar acciones de captación y seguimiento.

-- Consulta 3: Visualización de productos sin ventas
Select nombre_producto, nombre_categoria, precio from productos
left join ventas on productos.id_producto=ventas.id_producto
join categorias on productos.id_categoria=categorias.id_categoria
where id_venta is null;
-- Hallazgo: Se identificó 1 producto sin ventas registradas: Webcam HD.
-- El área de producto puede evaluar su comercialización, posicionamiento y demanda.

--Consulta 4: Resumir las ventas presenciales y online en una tabla
SELECT canal, SUM(total) AS total_canal
FROM (
select fecha_venta, id_cliente, id_venta, cantidad * precio_unitario as Total, 'Online' as canal from ventas
where fecha_venta<= '2024-03-10'
union all 
select fecha_venta, id_cliente, id_venta, cantidad * precio_unitario as Total, 'Presencial' as canal from ventas
where fecha_venta> '2024-03-10'
) AS consolidado
GROUP BY canal;
--Hallazgo: Las ventas online superan a las ventas presenciales 
