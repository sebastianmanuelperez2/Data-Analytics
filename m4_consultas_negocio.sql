USE ventas_tech_db;

-- CONSULTA 1
-- Total Facturado (paso intermedio)
select 
	sum(precio_unitario*cantidad) as Total_Facturado 
from ventas;

--Cantidad de Pedidos (paso intermedio)
select 
	count(*) as Numero_de_Pedidos 
from ventas;

-- Ticket promedio (paso intermedio)
select 
	avg(precio_unitario*cantidad) as Ticket_Promedio 
from ventas;

-- Agrupar (consulta final)
select 
	month (fecha_venta) as Mes,
	sum(precio_unitario*cantidad) as Total_Facturado, 
	count(*) as Numero_de_Pedidos, 
	avg(precio_unitario*cantidad) as Ticket_Promedio 
from ventas 
group by 
	month(fecha_venta);

-- CONSULTA 2
select top 5 id_producto,
	sum (cantidad*precio_unitario) as Facturado, 
	sum(cantidad) as Unidades_Totales_Vendidas 
from ventas 
group by id_producto 
order by Facturado desc;

-- CONSULTA 3
select id_cliente, 
	sum(precio_unitario*cantidad) as Total_Gastado, 
	count(*) as Pedidos 
from ventas 
group by id_cliente 
having 
	count(*)>1;

--CONSULTA 4
with factura_producto as ( 
	select id_producto, 
		sum(precio_unitario*cantidad) as Factura_id_producto 
	from ventas 
	group by id_producto)
select id_producto, Factura_id_producto, 
case when Factura_id_producto> (
	select  
		avg(Factura_id_producto) 
	from factura_producto) 
then 'Por encima' 
else 'Por debajo' 
end as Por_encima_o_debajo_del_promedio 
from factura_producto 
order by id_producto;

--Analisis:
-- El producto 1 representa más del 55% de lo facturado, sin embrago, el producto con mayor rotación es el 2, con el 50% de ventas en unidades.
-- Las ventas realizadas al cliente 1 y 5, representan más del 70% de las ventas totales.
-- Unicamente dos productos facturan más de la media el 1 y el 3.
