-- B01. ¿Cuántos pedidos hay en total?
SELECT COUNT(*) AS numero_ordenes
FROM orders;

-- B02. ¿Cuántos clientes, vendedores y productos hay registrados?
SELECT
    (SELECT COUNT(*) FROM customers) AS numero_clientes,
    (SELECT COUNT(*) FROM sellers)   AS numero_vendedores,
    (SELECT COUNT(*) FROM products)  AS numero_productos;

-- B03. Muestra los primeros 10 pedidos con su identificador, su estado y su fecha de compra.
SELECT order_id, order_status, order_purchase_timestamp
FROM orders
ORDER BY order_purchase_timestamp
LIMIT 10;

-- B04. ¿Qué estados puede tener un pedido?
SELECT DISTINCT order_status
FROM orders;

-- B05. ¿Qué medios de pago existen?
SELECT DISTINCT payment_type
FROM order_payments;

-- B06. ¿Cuántos pedidos fueron cancelados?
SELECT COUNT(*) AS pedidos_cancelados
FROM orders
WHERE order_status = 'canceled';

-- B07. ¿Cuántos pedidos no se han entregado al cliente?
SELECT COUNT(*) AS pedidos_no_entregados
FROM orders
WHERE order_status <> 'delivered';

-- B08. ¿Cuáles son los 10 productos más pesados?
SELECT *
FROM products
WHERE product_weight_g IS NOT NULL
ORDER BY product_weight_g DESC
LIMIT 10;

-- B09. ¿Cuál es el precio más alto, el más bajo y el promedio de los artículos vendidos?
SELECT
    MAX(price) AS precio_mas_alto,
    MIN(price) AS precio_mas_bajo,
    AVG(price) AS promedio
FROM order_items;

-- B10. ¿Cuántos vendedores hay en el estado de São Paulo (SP)?
SELECT COUNT(*) AS numero_vendedores_sp
FROM sellers
WHERE seller_state = 'SP';
