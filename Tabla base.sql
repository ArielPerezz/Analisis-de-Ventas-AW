USE	AdventureWorks2022;

/*
A la hora de crear la tabla de ventas, vemos que nuestra base de datos viene con 2 tablas de hechos sobre ventas.
Una tabla nos cuenta el total del monto en cada Order ID y otros datos generales.
La otra tabla nos muestra el detalle de que productos se vendieron en cada ORder ID.
Vamos a combinar estas dos tablas en una, conservando el detalle de productos vendidos en cada OrderId, y trayendonos de la otra tabla los datos de la venta.
De este modo tenemos la posibilidad de analizar las ventas por producto, que es una variable muy importante.
*/


CREATE OR ALTER VIEW	analytics.tabla_base AS(
	SELECT	
		d.SalesOrderID,
		d.SalesOrderDetailID,
		d.OrderQty,
		d.ProductID,
		d.UnitPrice,
		d.LineTotal,
		h.OrderDate,
		h.TerritoryID,
		c.StandardCost
	FROM	sales.SalesOrderDetail d
	LEFT JOIN
	sales.SalesOrderHeader h
	ON	d.SalesOrderID = h.SalesOrderID
	OUTER APPLY (
	SELECT TOP 1 StandardCost
	FROM	production.ProductCostHistory ch
	WHERE	ch.ProductID = d.ProductID
	AND	ch.StartDate <= h.OrderDate
	ORDER BY	ch.StartDate DESC) c);

/*
El cruce usando OUTER APPLY se hace porque hay productos que se ordenaron en una fecha para la cual la tabla de costos no indica el costo de ese producto.
Para evitar tener un valor nulo en esos casos, se utiliza el último valor anterior registrado apra ese producto.
Aunque las fechas no coincidan, asumo que el costo del producto no cambió hasta que no se actualizó en la tabla.
*/
