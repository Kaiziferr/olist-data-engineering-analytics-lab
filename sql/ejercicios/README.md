# Ejercicios SQL sobre el dataset Olist

Preguntas de negocio en lenguaje natural, ordenadas de la más fácil a la más difícil. Ninguna dice qué sentencia usar: elegirla es parte del ejercicio.

Cada respuesta va en la carpeta de su nivel, en un archivo con el código de la pregunta (por ejemplo, `01_basico/B01.sql`).

| Nivel | Carpeta | Código |
|---|---|---|
| Básico | `01_basico/` | B |
| Intermedio | `02_intermedio/` | I |
| Avanzado | `03_avanzado/` | A |
| Mega difícil | `03_avanzado/` | X |
| Modificación de datos | `04_modificacion/` | M |
| Optimización | `05_optimizacion/` | O |

> Los ejercicios de modificación cambian los datos cargados. Resuélvelos dentro de una transacción que se deshaga al final, salvo que la pregunta diga lo contrario.

---

## Básico

Una sola tabla: filtrar, ordenar, contar.

- **B01.** ¿Cuántos pedidos hay en total?
- **B02.** ¿Cuántos clientes, vendedores y productos hay registrados?
- **B03.** Muestra los primeros 10 pedidos con su identificador, su estado y su fecha de compra.
- **B04.** ¿Qué estados puede tener un pedido?
- **B05.** ¿Qué medios de pago existen?
- **B06.** ¿Cuántos pedidos fueron cancelados?
- **B07.** ¿Cuántos pedidos no se han entregado al cliente?
- **B08.** ¿Cuáles son los 10 productos más pesados?
- **B09.** ¿Cuál es el precio más alto, el más bajo y el promedio de los artículos vendidos?
- **B10.** ¿Cuántos vendedores hay en el estado de São Paulo (SP)?
- **B11.** Lista los clientes de la ciudad de Curitiba.
- **B12.** ¿Cuántos clientes viven en Río de Janeiro (RJ), Minas Gerais (MG) o Bahía (BA)?
- **B13.** ¿Cuántos artículos se vendieron con un precio entre 50 y 100?
- **B14.** ¿Cuántos productos no tienen categoría?
- **B15.** ¿Cuántas reseñas tienen un comentario escrito?
- **B16.** ¿Cuántas reseñas tienen la nota mínima y cuántas la máxima?
- **B17.** ¿Qué categorías tienen la palabra "moveis" en su nombre?
- **B18.** ¿Cuántos pagos se hicieron en más de 10 cuotas?
- **B19.** ¿Cuál es el pago individual más alto registrado?
- **B20.** Muestra las ciudades distintas donde hay vendedores, ordenadas alfabéticamente.
- **B21.** ¿Cuántos pedidos se compraron en el año 2017?
- **B22.** ¿Cuál fue el primer pedido del dataset y cuál el último, según la fecha de compra?
- **B23.** ¿Cuántos productos tienen más de 5 fotos?
- **B24.** ¿Cuántos artículos se enviaron gratis, es decir, sin costo de flete?
- **B25.** ¿Cuál es la primera palabra del nombre de cada categoría (lo que va antes del primer guion bajo)? ¿Cuántas categorías comparten cada una?
- **B26.** ¿Cuántos clientes hay por región postal, tomando como región los dos primeros dígitos del código postal?

## Intermedio

Varias tablas, agrupaciones, fechas y textos.

- **I01.** ¿Cuántos pedidos hay en cada estado del pedido, de mayor a menor?
- **I02.** ¿Cuántos clientes hay por estado de Brasil? Muestra solo los estados con más de 1 000 clientes.
- **I03.** ¿Cuánto dinero se ha pagado con cada medio de pago?
- **I04.** ¿Cuál es el valor promedio de un pago según el número de cuotas?
- **I05.** Para cada pedido, muestra su identificador, la ciudad y el estado del cliente que lo hizo.
- **I06.** Muestra cada artículo vendido con el nombre de su categoría en inglés.
- **I07.** ¿Cuáles son las 10 categorías con más artículos vendidos?
- **I08.** ¿Cuáles son las 10 categorías que más dinero facturaron (precio más flete)?
- **I09.** ¿Qué vendedores han vendido más de 100 artículos?
- **I10.** ¿Cuántos pedidos se compraron cada mes?
- **I11.** ¿Qué día de la semana se hacen más compras? ¿Y a qué hora del día?
- **I12.** ¿Cuántos días tarda en promedio un pedido entregado, desde la compra hasta que llega al cliente?
- **I13.** ¿Cuántos pedidos entregados llegaron después de la fecha estimada?
- **I14.** ¿Cuál es la nota promedio de las reseñas según si el pedido llegó tarde o a tiempo?
- **I15.** Clasifica los pedidos entregados en "rápido" (hasta 7 días), "normal" (8 a 20 días) y "lento" (más de 20). ¿Cuántos hay de cada tipo?
- **I16.** ¿Qué pedidos no tienen ningún artículo registrado?
- **I17.** ¿Qué productos nunca se han vendido?
- **I18.** ¿Cuántos artículos tiene cada pedido? ¿Cuál es el pedido con más artículos?
- **I19.** ¿Qué pedidos se pagaron combinando más de un medio de pago?
- **I20.** Muestra el nombre de la ciudad y el estado de cada vendedor en una sola columna, con el formato "ciudad - ESTADO" y la ciudad en mayúsculas.
- **I21.** ¿Cuál es el costo de flete promedio por estado del vendedor?
- **I22.** ¿En cuántos pedidos el cliente y el vendedor están en el mismo estado?
- **I23.** Haz una sola lista con todas las ciudades donde hay clientes o vendedores, sin repetir.
- **I24.** ¿Qué estados tienen vendedores pero menos de 100 clientes?
- **I25.** ¿Cuánto tarda en promedio un vendedor en entregar el pedido a la transportadora, desde que se aprueba?
- **I26.** ¿Qué categorías tienen una nota promedio de reseña menor a 3,5 y más de 50 reseñas?

## Avanzado

Lógica en varios pasos: subconsultas, consultas por etapas y cálculos sobre conjuntos de filas.

- **A01.** ¿Qué pedidos tienen un valor total mayor que el promedio de todos los pedidos?
- **A02.** ¿Qué vendedores venden en más de 5 categorías distintas?
- **A03.** ¿Qué clientes (como persona) han hecho más de un pedido?
- **A04.** ¿Qué porcentaje de clientes volvió a comprar?
- **A05.** ¿Cuál es el producto más vendido dentro de cada categoría?
- **A06.** ¿Cuáles son los 3 vendedores con más facturación en cada estado?
- **A07.** ¿Cómo evolucionan las ventas mes a mes y cuánto crecen o caen respecto al mes anterior, en porcentaje?
- **A08.** Muestra la facturación acumulada a lo largo del tiempo, mes a mes.
- **A09.** Calcula el promedio móvil de 7 días del número de pedidos.
- **A10.** ¿Cuál es la mediana del tiempo de entrega por estado del cliente? ¿En qué se diferencia del promedio?
- **A11.** ¿Qué porcentaje de la facturación total aporta cada categoría?
- **A12.** Para los clientes que repitieron, ¿cuántos días pasaron entre su primera y su segunda compra, en promedio?
- **A13.** ¿Qué pedidos tienen una diferencia entre lo pagado y la suma de sus artículos más flete?
- **A14.** Para cada vendedor, ¿cuál fue su primera venta y cuál la última? ¿Cuáles llevan más de 3 meses sin vender, respecto a la última fecha del dataset?
- **A15.** ¿Qué reseñas aparecen asociadas a más de un pedido, y en qué se parecen esos pedidos?
- **A16.** Asigna a cada pedido su posición dentro de las compras del mismo cliente (primera, segunda...).
- **A17.** ¿En qué mes de cada año se facturó más?
- **A18.** Divide a los vendedores en cuatro grupos del mismo tamaño según su facturación. ¿Cuánto factura cada grupo?
- **A19.** ¿Qué categorías crecieron más entre 2017 y 2018, comparando los mismos meses?
- **A20.** Muestra todos los meses del periodo del dataset con su número de pedidos, incluidos los meses sin ningún pedido.

## Mega difícil

Retos que combinan varias técnicas. Van en `03_avanzado/`.

- **X01.** **Cohortes:** agrupa a los clientes por el mes de su primera compra y muestra qué porcentaje de cada grupo volvió a comprar en los meses siguientes.
- **X02.** **Segmentación RFM:** puntúa a cada cliente según lo reciente de su última compra, cuántas veces compró y cuánto gastó, y clasifícalos en segmentos como "campeones", "en riesgo" y "perdidos".
- **X03.** **Pareto:** ¿qué porcentaje de vendedores genera el 80 % de la facturación?
- **X04.** **Productos que se compran juntos:** ¿qué pares de categorías aparecen más veces en un mismo pedido?
- **X05.** **Distancia:** calcula la distancia aproximada en kilómetros entre cliente y vendedor de cada artículo, usando la geolocalización de sus prefijos postales. ¿Influye la distancia en el tiempo de entrega y en el flete?
- **X06.** **Vendedores problemáticos:** encuentra vendedores cuya tasa de entregas tardías y nota promedio sean significativamente peores que las de su propia categoría.
- **X07.** **Rachas:** ¿cuál es la racha más larga de días consecutivos con ventas de cada vendedor?
- **X08.** **Calidad de datos:** construye un reporte en una sola consulta con todas las inconsistencias del dataset: pedidos sin artículos, pagos que no cuadran, fechas imposibles (entrega antes que compra), prefijos sin geolocalización y productos sin categoría.
- **X09.** **Texto libre:** ¿qué palabras aparecen con más frecuencia en los comentarios de las reseñas con nota 1, comparadas con las de nota 5?
- **X10.** **Embudo:** para cada mes, ¿qué porcentaje de pedidos pasó por cada etapa (compra, aprobación, envío, entrega) y dónde se pierden más?

## Modificación de datos

Insertar, actualizar y borrar, entendiendo qué protege la base de datos.

- **M01.** Registra una categoría nueva con su traducción al inglés.
- **M02.** Registra tres categorías nuevas con una sola sentencia.
- **M03.** Cambia la traducción al inglés de la categoría `pc_gamer` por una mejor.
- **M04.** Intenta registrar un pedido para un cliente que no existe. ¿Qué pasa y por qué?
- **M05.** Registra un cliente nuevo y un pedido suyo. Luego intenta registrarle un segundo pedido con el mismo `customer_id`. ¿Qué pasa y por qué?
- **M06.** Intenta borrar un pedido que tiene artículos. ¿Qué pasa? Después bórralo correctamente, con todo lo que depende de él, en una sola transacción.
- **M07.** Pon en mayúsculas los nombres de ciudad de todos los vendedores de un estado.
- **M08.** Registra una categoría si no existe; si ya existe, actualiza su traducción. Hazlo con una sola sentencia.
- **M09.** Crea una tabla de resumen con la facturación mensual y llénala a partir de los datos existentes.
- **M10.** Agrega a los pedidos una columna que indique si llegaron tarde y llénala con los datos de entrega.
- **M11.** Marca como cancelados los pedidos que llevan más de 30 días sin aprobarse desde su compra, sin dejar el cambio aplicado.
- **M12.** Dentro de una sola transacción, haz tres cambios, deshaz solo el segundo y confirma los otros dos.
- **M13.** Borra las reseñas duplicadas de un mismo pedido, conservando solo la más reciente.
- **M14.** Abre dos sesiones a la vez y haz que ambas intenten modificar el mismo pedido. ¿Qué pasa con la segunda mientras la primera no confirma?
- **M15.** Crea una copia de la tabla de reseñas y vacíala de tres formas distintas: borrando sus filas, truncándola y eliminándola. ¿Qué diferencia hay en velocidad, en qué queda de la tabla y en si se puede deshacer dentro de una transacción?

## Optimización

Rendimiento y reutilización.

- **O01.** Guarda la consulta de "artículos con su categoría en inglés" para reutilizarla como si fuera una tabla.
- **O02.** Crea un resumen de facturación mensual que no se recalcule en cada consulta. ¿Cómo lo actualizas cuando cambian los datos?
- **O03.** Observa cómo ejecuta PostgreSQL la consulta de ventas por vendedor. ¿Recorre la tabla completa?
- **O04.** La consulta de ventas por vendedor tarda. Acelérala y compara el plan y el tiempo antes y después.
- **O05.** Buscar las reseñas de un pedido es lento. ¿Por qué, si la tabla ya tiene clave primaria?
- **O06.** Casi todas las consultas usan solo pedidos entregados. ¿Cómo acelerarías esas consultas sin indexar los demás pedidos?
- **O07.** Un índice sobre el estado del pedido, ¿ayuda o no? Explica por qué con los datos.
- **O08.** Crea una versión de la geolocalización con una sola fila por prefijo postal y compara el tiempo de unirla con clientes frente a la tabla original.
- **O09.** Encuentra una consulta de este archivo que sea lenta, reescríbela de otra forma y demuestra cuál es más eficiente.
