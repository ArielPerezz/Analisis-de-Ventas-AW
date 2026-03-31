USE	AdventureWorks2022;

/*Que aspectos del proyecto vamos a realizar con SQL?
Vamos a mirar ventas por fecha, producto y pais.
La tabla principal a la hora de mirar ventas es Sales.SalesorderHeader, entonces vamos a analizar la tabla en detalle.*/


EXEC sp_help 'Sales.SalesOrderheader';
/*Que información nos da este comando? Primero nos da información general del objeto, en este caso una tabla.
Su nombre, el propietario del objeto, el tipo de objeto que es, cuando se creó.
Luego nos muestra distintas tablas que nos informan sobre muchos aspectos de la tabla.
Veamos una por una que nos muestran:

Primero tenemos las columnas que tenemos en la tabla, el tipo, si son calculadas o no,
longitud del campo, precisión numérica, cantidad de decimales, si la columna puede ser null o no,
si SQL puede recortar espacios en al columna, permisos de importaciones, reglas de texto.
Son relevantes para nuestro análisis las columnas de tipo, si la columna es calculada, si puede ser null y la precisión de montos.

En el punto siguiente nos muestra las columnas identity, que SQL rellena automaticamente teniendo el valor inicial(Seed) y el incremento(Increment).
El dato de not for replication = 1 no nos afecta en nada para este análisis.
Indica que al copiar los datos entre servidores, para esta columna se conserva en valor del servidor de origen.

A continuacion nos dice que la columna rowguid es un identificador global de cada una de las filas.
Esto tampoco se usa para análisis sino para integración de datos entre servidores, por lo que no vamos a usarlo.

A continuación nos dice que los datos estan ubicados en el filegroup llamado PRIMARY, un dato que tampoco vamos a utilizar.

El dato siguiente nos indica los indices que hay en esta tabla.
Los indices una especia de marcador que permite encontrar los datos mas rapido.
Esto es util porque haciendo consultas utilizando estos indices vamos a obtener un rendimiento mas rapido.
No significa que haya que limitarse a solo usar las columnas indexadas, pero es información a tener en cuenta.
Esta tabla nos dice cual es el indice clustered(Osea que ordena físicamente las filas de la tabla) y cuales no.
Nos dice tambien cual es la primary key(PK), las claves alternativas(AK) y los índices(IX)

Despues de esto, vemos los constraints que tiene nuestra tabla.
Los constraints son la lógica que la tabla debe seguir, SQL revisa que todos los registros cumplan con los constraints para agregarlos a la tabla.
Revisarlos y entenderlos es importante para comprender la lógica y los procesos detras de cada tabla.
Tambien para ahorrarnos controles innecesarios, ya que si estan en los constraints ya los esta revisando SQL, entonces nosotros no tenemos que hacerlo.

Por último nos muestra que tablas hacen referencia a esta tabla.*/


/*Vemos que muchos de los controles que podemos poner en cuanto a datos inconsistentes ya estan siendo controlados en las constraints y los requerimientos de cada columna.
Uno que podemos hacer y no esta constempladom es ver si hay algún registro en el que la fecha de modificación es anterior a la fecha de la orden, en principio no debería ocurrir*/

SELECT	count(*) as control
FROM	sales.SalesOrderHeader
WHERE	ModifiedDate <	OrderDate;


/*Este control da bien, entonces podemos avanzar con el análisis de la información en SQL*/
