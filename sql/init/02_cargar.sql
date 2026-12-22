BEGIN;

-- Tabla padre (catálogo) de products
COPY product_category_name_translation FROM '/data/product_category_name_translation.csv' WITH (FORMAT csv, HEADER);

-- Categorías que usan los productos pero no vienen en la traducción.
-- El nombre en inglés no está en el dataset: lo asignamos nosotros.
INSERT INTO product_category_name_translation (product_category_name, product_category_name_english) VALUES
    ('pc_gamer', 'pc_gamer'),
    ('portateis_cozinha_e_preparadores_de_alimentos', 'portable_kitchen_and_food_preparers');

-- Tabla padre de orders
COPY customers FROM '/data/olist_customers_dataset.csv' WITH (FORMAT csv, HEADER);

-- Tabla padre de order_items
COPY sellers FROM '/data/olist_sellers_dataset.csv' WITH (FORMAT csv, HEADER);

-- Tabla hija de product_category_name_translation y padre de order_items
COPY products FROM '/data/olist_products_dataset.csv' WITH (FORMAT csv, HEADER);

-- Tabla aislada: sin claves foráneas
COPY geolocation FROM '/data/olist_geolocation_dataset.csv' WITH (FORMAT csv, HEADER);

-- Tabla hija de customers y padre de order_items, order_payments y order_reviews
COPY orders FROM '/data/olist_orders_dataset.csv' WITH (FORMAT csv, HEADER);

-- Tabla intermedia entre orders, products y sellers
COPY order_items FROM '/data/olist_order_items_dataset.csv' WITH (FORMAT csv, HEADER);

-- Tabla hija de orders
COPY order_payments FROM '/data/olist_order_payments_dataset.csv' WITH (FORMAT csv, HEADER);

-- Tabla hija de orders
COPY order_reviews FROM '/data/olist_order_reviews_dataset.csv' WITH (FORMAT csv, HEADER);

COMMIT;
