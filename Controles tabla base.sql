USE	AdventureWorks2022;

/*
Ahora vamos a hacer algunos controles sobre la tabla base de ventas para comprobar que sus datos sean lógicos y no tengan valores claramente incorrectos.
*/

/*Claves nulas en columnas importantes*/
SELECT	*
FROM	analytics.tabla_base
WHERE	SalesOrderID IS NULL
		OR	ProductID IS NULL
		OR	TerritoryID IS NULL
		OR	OrderDate IS NULL;

/*Duplicados de ID producto, ID venta*/
SELECT	SalesOrderID,
		ProductID,
		count(*)	AS	cantidad
FROM	analytics.tabla_base
GROUP BY	SalesOrderID,
			ProductID
HAVING	count(*) > 1;

/*Precios o unidades por debajo o iguales a 0 */
SELECT	*
FROM	analytics.tabla_base
WHERE	UnitPrice <= 0
		OR	OrderQty <= 0;

/*Ventas con territorio inexistente*/
SELECT	*
FROM	analytics.tabla_base t
LEFT JOIN	sales.SalesTerritory st
ON		t.TerritoryID = st.TerritoryID
WHERE	st.TerritoryID IS NULL;

/*Fechas ilógicas*/
SELECT	MAX(OrderDate),
		MIN(OrderDate)
FROM	analytics.tabla_base;

/*Tengo cortes de información? Esto se refiere a si hay meses con 0 ventas en la base*/
SELECT	YEAR(OrderDate) AS año,
		MONTH(OrderDate) AS mes,
		COUNT(*) AS cantidad
FROM	analytics.tabla_base
GROUP BY	YEAR(OrderDate),
			MONTH(OrderDate)
ORDER BY	año,mes;

/*La suma del monto de ventas de la tabla que creamos, coincide con el monto de ventas de la base original? Y la cantidad de ventas? y las unidades vendidas totales?*/
SELECT	SUM(LineTotal) -
	(SELECT	SUM(linetotal)
	FROM	analytics.tabla_base)
FROM	sales.SalesOrderDetail;

SELECT	COUNT (DISTINCT SalesOrderID) -
	(SELECT	COUNT (DISTINCT SalesOrderID)
	FROM	analytics.tabla_base)
FROM	sales.SalesOrderDetail;

SELECT	SUM(OrderQty) -
	(SELECT	SUM(OrderQty)
	FROM	analytics.tabla_base)
FROM	sales.SalesOrderDetail;