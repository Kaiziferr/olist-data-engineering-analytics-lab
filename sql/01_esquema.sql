-- Esquema del dataset Olist.
-- Notación de relaciones: 1 : 1 uno a uno, 1 : N uno a muchos, N : M muchos a muchos.
-- Orden: primero las tablas sin claves foráneas, después las que dependen de ellas.

-- 1. Tablas sin dependencias

-- product_category_name_translation
--   PK: product_category_name (simple)
--   FK: ninguna
--   Relación: product_category_name_translation 1 : N products
CREATE TABLE IF NOT EXISTS product_category_name_translation (
    product_category_name         TEXT NOT NULL,
    product_category_name_english TEXT NOT NULL,

    CONSTRAINT pk_product_category_name_translation PRIMARY KEY (product_category_name)
);

-- customers
--   PK: customer_id (simple)
--   FK: ninguna
--   Relación: customers 1 : 1 orders (Olist crea un customer_id por pedido)
CREATE TABLE IF NOT EXISTS customers (
    customer_id              TEXT NOT NULL,
    customer_unique_id       TEXT NOT NULL,
    customer_zip_code_prefix TEXT NOT NULL,
    customer_city            TEXT NOT NULL,
    customer_state           TEXT NOT NULL,

    CONSTRAINT pk_customers PRIMARY KEY (customer_id)
);

-- sellers
--   PK: seller_id (simple)
--   FK: ninguna
--   Relación: sellers 1 : N order_items
CREATE TABLE IF NOT EXISTS sellers (
    seller_id              TEXT NOT NULL,
    seller_zip_code_prefix TEXT NOT NULL,
    seller_city            TEXT NOT NULL,
    seller_state           TEXT NOT NULL,

    CONSTRAINT pk_sellers PRIMARY KEY (seller_id)
);

-- products
--   PK: product_id (simple)
--   FK: product_category_name -> product_category_name_translation (product_category_name)
--   Relaciones: product_category_name_translation 1 : N products
--               products 1 : N order_items
--   Dos categorías de los datos ('pc_gamer' y 'portateis_cozinha_e_preparadores_de_alimentos')
--   no existen en la traducción: la carga debe añadirlas antes de cargar los productos.
CREATE TABLE IF NOT EXISTS products (
    product_id                 TEXT NOT NULL,
    product_category_name      TEXT NULL,
    product_name_lenght        INTEGER NULL,
    product_description_lenght INTEGER NULL,
    product_photos_qty         INTEGER NULL,
    product_weight_g           INTEGER NULL,
    product_length_cm          INTEGER NULL,
    product_height_cm          INTEGER NULL,
    product_width_cm           INTEGER NULL,

    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT fk_products_category FOREIGN KEY (product_category_name)
        REFERENCES product_category_name_translation (product_category_name)
);

-- geolocation
--   PK: ninguna
--   FK: ninguna
--   Relación: ninguna declarada (tabla aislada)
--   Sin PK: cada prefijo postal se repite en muchas filas.
--   Se puede unir con customers y sellers por prefijo postal en consultas.
CREATE TABLE IF NOT EXISTS geolocation (
    geolocation_zip_code_prefix TEXT NOT NULL,
    geolocation_lat             DOUBLE PRECISION NOT NULL,
    geolocation_lng             DOUBLE PRECISION NOT NULL,
    geolocation_city            TEXT NOT NULL,
    geolocation_state           TEXT NOT NULL
);

-- 2. Pedidos

-- orders
--   PK: order_id (simple)
--   FK: customer_id -> customers (customer_id), con UNIQUE para garantizar el 1 : 1
--   Relaciones: customers 1 : 1 orders (Olist crea un customer_id por pedido)
--               orders 1 : N order_items
--               orders 1 : N order_payments
--               orders 1 : N order_reviews
CREATE TABLE IF NOT EXISTS orders (
    order_id                      TEXT NOT NULL,
    customer_id                   TEXT NOT NULL,
    order_status                  TEXT NOT NULL,
    order_purchase_timestamp      TIMESTAMP NOT NULL,
    order_approved_at             TIMESTAMP NULL,
    order_delivered_carrier_date  TIMESTAMP NULL,
    order_delivered_customer_date TIMESTAMP NULL,
    order_estimated_delivery_date TIMESTAMP NOT NULL,

    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT uq_orders_customer UNIQUE (customer_id),
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

-- 3. Tablas que dependen de orders

-- order_items
--   PK: (order_id, order_item_id) (compuesta)
--   FK: order_id   -> orders (order_id)
--       product_id -> products (product_id)
--       seller_id  -> sellers (seller_id)
--   Relaciones: orders 1 : N order_items
--               products 1 : N order_items
--               sellers 1 : N order_items
--   Tabla intermedia: resuelve los N : M entre pedidos, productos y vendedores.
CREATE TABLE IF NOT EXISTS order_items (
    order_id            TEXT NOT NULL,
    order_item_id       INTEGER NOT NULL,
    product_id          TEXT NOT NULL,
    seller_id           TEXT NOT NULL,
    shipping_limit_date TIMESTAMP NOT NULL,
    price               NUMERIC(10,2) NOT NULL,
    freight_value       NUMERIC(10,2) NOT NULL,

    CONSTRAINT pk_order_items PRIMARY KEY (order_id, order_item_id),
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT fk_order_items_sellers FOREIGN KEY (seller_id) REFERENCES sellers (seller_id)
);

-- order_payments
--   PK: (order_id, payment_sequential) (compuesta)
--   FK: order_id -> orders (order_id)
--   Relación: orders 1 : N order_payments (un pedido puede pagarse en varias partes)
CREATE TABLE IF NOT EXISTS order_payments (
    order_id             TEXT NOT NULL,
    payment_sequential   INTEGER NOT NULL,
    payment_type         TEXT NOT NULL,
    payment_installments INTEGER NOT NULL,
    payment_value        NUMERIC(10,2) NOT NULL,

    CONSTRAINT pk_order_payments PRIMARY KEY (order_id, payment_sequential),
    CONSTRAINT fk_order_payments_orders FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

-- order_reviews
--   PK: (review_id, order_id) (compuesta)
--   FK: order_id -> orders (order_id)
--   Relación: orders 1 : N order_reviews; en la práctica N : M, porque un review_id
--             también se repite en varios pedidos
--   Clave compuesta: ni review_id ni order_id son únicos por sí solos.
CREATE TABLE IF NOT EXISTS order_reviews (
    review_id               TEXT NOT NULL,
    order_id                TEXT NOT NULL,
    review_score            SMALLINT NOT NULL,
    review_comment_title    TEXT NULL,
    review_comment_message  TEXT NULL,
    review_creation_date    TIMESTAMP NOT NULL,
    review_answer_timestamp TIMESTAMP NOT NULL,

    CONSTRAINT pk_order_reviews PRIMARY KEY (review_id, order_id),
    CONSTRAINT fk_order_reviews_orders FOREIGN KEY (order_id) REFERENCES orders (order_id)
);
