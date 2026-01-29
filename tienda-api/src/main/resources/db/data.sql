USE tienda;

-- =========================================================
-- LIMPIEZA
-- =========================================================
TRUNCATE products_all;
TRUNCATE products_by_id;
TRUNCATE products_by_category;
TRUNCATE products_by_category_price;

TRUNCATE customers_by_id;
TRUNCATE customers_all;

TRUNCATE orders_by_id;
TRUNCATE orders_by_customer;
TRUNCATE orders_by_customer_date;
TRUNCATE orders_all;

TRUNCATE order_lines_by_order;

-- =========================================================
-- CLIENTES (10)
-- =========================================================
INSERT INTO customers_by_id (id, name, email) VALUES (11111111-1111-1111-1111-111111111111, 'Ana',   'ana@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (22222222-2222-2222-2222-222222222222, 'Luis',  'luis@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (33333333-3333-3333-3333-333333333333, 'Marta', 'marta@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (44444444-4444-4444-4444-444444444444, 'Pablo', 'pablo@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (55555555-5555-5555-5555-555555555555, 'Sara',  'sara@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (66666666-6666-6666-6666-666666666666, 'Diego', 'diego@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (77777777-7777-7777-7777-777777777777, 'Lucia', 'lucia@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (88888888-8888-8888-8888-888888888888, 'Hugo',  'hugo@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (99999999-9999-9999-9999-999999999999, 'Nora',  'nora@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (aaaaaaaa-1111-1111-1111-111111111111, 'Ivan',  'ivan@mail.com');

INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 11111111-1111-1111-1111-111111111111, 'Ana',   'ana@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 22222222-2222-2222-2222-222222222222, 'Luis',  'luis@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 33333333-3333-3333-3333-333333333333, 'Marta', 'marta@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 44444444-4444-4444-4444-444444444444, 'Pablo', 'pablo@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 55555555-5555-5555-5555-555555555555, 'Sara',  'sara@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 66666666-6666-6666-6666-666666666666, 'Diego', 'diego@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 77777777-7777-7777-7777-777777777777, 'Lucia', 'lucia@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 88888888-8888-8888-8888-888888888888, 'Hugo',  'hugo@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', 99999999-9999-9999-9999-999999999999, 'Nora',  'nora@mail.com');
INSERT INTO customers_all (bucket, id, name, email) VALUES ('all', aaaaaaaa-1111-1111-1111-111111111111, 'Ivan',  'ivan@mail.com');

-- =========================================================
-- PRODUCTOS (20) / 10 CATEGORÍAS
-- Categorías: electronica, hogar, deporte, ropa, libros,
--            salud, belleza, juguetes, oficina, cocina
-- =========================================================

-- products_by_id (20)
INSERT INTO products_by_id (id, name, category, price) VALUES (aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares',   'electronica', 29.99);
INSERT INTO products_by_id (id, name, category, price) VALUES (aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado',       'electronica', 49.90);

INSERT INTO products_by_id (id, name, category, price) VALUES (bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara',       'hogar', 15.00);
INSERT INTO products_by_id (id, name, category, price) VALUES (bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla',        'hogar', 9.99);

INSERT INTO products_by_id (id, name, category, price) VALUES (cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 'deporte', 35.00);
INSERT INTO products_by_id (id, name, category, price) VALUES (cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba',         'deporte', 7.50);

INSERT INTO products_by_id (id, name, category, price) VALUES (dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta',      'ropa', 12.99);
INSERT INTO products_by_id (id, name, category, price) VALUES (dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon',      'ropa', 24.50);

INSERT INTO products_by_id (id, name, category, price) VALUES (eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java',    'libros', 31.00);
INSERT INTO products_by_id (id, name, category, price) VALUES (eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Libro Python',  'libros', 28.00);

INSERT INTO products_by_id (id, name, category, price) VALUES (ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas',     'salud', 14.20);
INSERT INTO products_by_id (id, name, category, price) VALUES (ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro',    'salud', 11.80);

INSERT INTO products_by_id (id, name, category, price) VALUES (11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial',  'belleza', 16.99);
INSERT INTO products_by_id (id, name, category, price) VALUES (11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume',       'belleza', 39.90);

INSERT INTO products_by_id (id, name, category, price) VALUES (22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle',        'juguetes', 9.50);
INSERT INTO products_by_id (id, name, category, price) VALUES (22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini',     'juguetes', 19.99);

INSERT INTO products_by_id (id, name, category, price) VALUES (33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno',      'oficina', 4.20);
INSERT INTO products_by_id (id, name, category, price) VALUES (33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo',     'oficina', 1.50);

INSERT INTO products_by_id (id, name, category, price) VALUES (44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten',        'cocina', 22.75);
INSERT INTO products_by_id (id, name, category, price) VALUES (44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 'cocina', 17.40);

-- products_all (20)
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares',   'electronica', 29.99);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado',       'electronica', 49.90);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara',       'hogar', 15.00);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla',        'hogar', 9.99);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 'deporte', 35.00);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba',         'deporte', 7.50);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta',      'ropa', 12.99);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon',      'ropa', 24.50);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java',    'libros', 31.00);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Libro Python',  'libros', 28.00);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas',     'salud', 14.20);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro',    'salud', 11.80);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial',  'belleza', 16.99);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume',       'belleza', 39.90);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle',        'juguetes', 9.50);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini',     'juguetes', 19.99);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno',      'oficina', 4.20);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo',     'oficina', 1.50);

INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten',        'cocina', 22.75);
INSERT INTO products_all (bucket, id, name, category, price) VALUES ('all', 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 'cocina', 17.40);

-- products_by_category + products_by_category_price (20)
INSERT INTO products_by_category (category, id, name, price) VALUES ('electronica', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99);
INSERT INTO products_by_category (category, id, name, price) VALUES ('electronica', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado',     49.90);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('electronica', 29.99, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('electronica', 49.90, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado');

INSERT INTO products_by_category (category, id, name, price) VALUES ('hogar', bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00);
INSERT INTO products_by_category (category, id, name, price) VALUES ('hogar', bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla',  9.99);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('hogar', 15.00, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('hogar',  9.99, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla');

INSERT INTO products_by_category (category, id, name, price) VALUES ('deporte', cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 35.00);
INSERT INTO products_by_category (category, id, name, price) VALUES ('deporte', cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba',         7.50);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('deporte', 35.00, cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('deporte',  7.50, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba');

INSERT INTO products_by_category (category, id, name, price) VALUES ('ropa', dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta', 12.99);
INSERT INTO products_by_category (category, id, name, price) VALUES ('ropa', dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon', 24.50);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('ropa', 12.99, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('ropa', 24.50, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon');

INSERT INTO products_by_category (category, id, name, price) VALUES ('libros', eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java',   31.00);
INSERT INTO products_by_category (category, id, name, price) VALUES ('libros', eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Libro Python', 28.00);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('libros', 31.00, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('libros', 28.00, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Libro Python');

INSERT INTO products_by_category (category, id, name, price) VALUES ('salud', ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas', 14.20);
INSERT INTO products_by_category (category, id, name, price) VALUES ('salud', ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro', 11.80);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('salud', 14.20, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('salud', 11.80, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro');

INSERT INTO products_by_category (category, id, name, price) VALUES ('belleza', 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial', 16.99);
INSERT INTO products_by_category (category, id, name, price) VALUES ('belleza', 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume',      39.90);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('belleza', 16.99, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('belleza', 39.90, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume');

INSERT INTO products_by_category (category, id, name, price) VALUES ('juguetes', 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle',    9.50);
INSERT INTO products_by_category (category, id, name, price) VALUES ('juguetes', 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini', 19.99);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('juguetes',  9.50, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('juguetes', 19.99, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini');

INSERT INTO products_by_category (category, id, name, price) VALUES ('oficina', 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno', 4.20);
INSERT INTO products_by_category (category, id, name, price) VALUES ('oficina', 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo', 1.50);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('oficina', 4.20, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('oficina', 1.50, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo');

INSERT INTO products_by_category (category, id, name, price) VALUES ('cocina', 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten',        22.75);
INSERT INTO products_by_category (category, id, name, price) VALUES ('cocina', 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40);
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('cocina', 22.75, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('cocina', 17.40, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef');

-- =========================================================
-- PEDIDOS (15) + LÍNEAS (variando entre 5,6,7,8)
-- Regla: cada pedido se inserta en:
--   orders_by_id, orders_by_customer, orders_by_customer_date, orders_all
-- y sus líneas en order_lines_by_order
-- =========================================================

-- O01 (Ana) 2026-01-01 -> 6 líneas, total 147.38

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, 11111111-1111-1111-1111-111111111111, '2026-01-01 10:00:00+0000', 147.38);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (11111111-1111-1111-1111-111111111111, dddddddd-dddd-dddd-dddd-dddddddddd01, '2026-01-01 10:00:00+0000', 147.38);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (11111111-1111-1111-1111-111111111111, '2026-01-01 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd01, 147.38);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd01, 11111111-1111-1111-1111-111111111111, '2026-01-01 10:00:00+0000', 147.38);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 49.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla', 9.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 35.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 1);

-- O02 (Luis) 2026-01-02 -> 5 líneas, total 75.18

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, 22222222-2222-2222-2222-222222222222, '2026-01-02 10:00:00+0000', 75.18);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (22222222-2222-2222-2222-222222222222, dddddddd-dddd-dddd-dddd-dddddddddd02, '2026-01-02 10:00:00+0000', 75.18);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (22222222-2222-2222-2222-222222222222, '2026-01-02 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd02, 75.18);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd02, 22222222-2222-2222-2222-222222222222, '2026-01-02 10:00:00+0000', 75.18);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta', 12.99, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon', 24.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo', 1.50, 3);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno', 4.20, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro', 11.80, 1);

-- O03 (Marta) 2026-01-03 -> 7 líneas, total 171.19

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, 33333333-3333-3333-3333-333333333333, '2026-01-03 10:00:00+0000', 171.19);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (33333333-3333-3333-3333-333333333333, dddddddd-dddd-dddd-dddd-dddddddddd03, '2026-01-03 10:00:00+0000', 171.19);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (33333333-3333-3333-3333-333333333333, '2026-01-03 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd03, 171.19);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd03, 33333333-3333-3333-3333-333333333333, '2026-01-03 10:00:00+0000', 171.19);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java', 31.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Libro Python', 28.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume', 39.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial', 16.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas', 14.20, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle', 9.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40, 1);

-- O04 (Pablo) 2026-01-04 -> 8 líneas, total 181.82

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, 44444444-4444-4444-4444-444444444444, '2026-01-04 10:00:00+0000', 181.82);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (44444444-4444-4444-4444-444444444444, dddddddd-dddd-dddd-dddd-dddddddddd04, '2026-01-04 10:00:00+0000', 181.82);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (44444444-4444-4444-4444-444444444444, '2026-01-04 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd04, 181.82);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd04, 44444444-4444-4444-4444-444444444444, '2026-01-04 10:00:00+0000', 181.82);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten', 22.75, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla', 9.99, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 3);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 35.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno', 4.20, 1);

-- O05 (Sara) 2026-01-05 -> 6 líneas, total 121.09

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, 55555555-5555-5555-5555-555555555555, '2026-01-05 10:00:00+0000', 121.09);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (55555555-5555-5555-5555-555555555555, dddddddd-dddd-dddd-dddd-dddddddddd05, '2026-01-05 10:00:00+0000', 121.09);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (55555555-5555-5555-5555-555555555555, '2026-01-05 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd05, 121.09);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd05, 55555555-5555-5555-5555-555555555555, '2026-01-05 10:00:00+0000', 121.09);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 49.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon', 24.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini', 19.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle', 9.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas', 14.20, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo', 1.50, 2);

-- O06 (Diego) 2026-01-06 -> 5 líneas, total 105.14

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, 66666666-6666-6666-6666-666666666666, '2026-01-06 10:00:00+0000', 105.14);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (66666666-6666-6666-6666-666666666666, dddddddd-dddd-dddd-dddd-dddddddddd06, '2026-01-06 10:00:00+0000', 105.14);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (66666666-6666-6666-6666-666666666666, '2026-01-06 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd06, 105.14);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd06, 66666666-6666-6666-6666-666666666666, '2026-01-06 10:00:00+0000', 105.14);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten', 22.75, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Libro Python', 28.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro', 11.80, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno', 4.20, 3);

-- O07 (Lucia) 2026-01-07 -> 7 líneas, total 137.78

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, 77777777-7777-7777-7777-777777777777, '2026-01-07 10:00:00+0000', 137.78);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (77777777-7777-7777-7777-777777777777, dddddddd-dddd-dddd-dddd-dddddddddd07, '2026-01-07 10:00:00+0000', 137.78);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (77777777-7777-7777-7777-777777777777, '2026-01-07 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd07, 137.78);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd07, 77777777-7777-7777-7777-777777777777, '2026-01-07 10:00:00+0000', 137.78);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta', 12.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 35.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume', 39.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla', 9.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00, 1);

-- O08 (Hugo) 2026-01-08 -> 8 líneas, total 177.97

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, 88888888-8888-8888-8888-888888888888, '2026-01-08 10:00:00+0000', 177.97);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (88888888-8888-8888-8888-888888888888, dddddddd-dddd-dddd-dddd-dddddddddd08, '2026-01-08 10:00:00+0000', 177.97);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (88888888-8888-8888-8888-888888888888, '2026-01-08 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd08, 177.97);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd08, 88888888-8888-8888-8888-888888888888, '2026-01-08 10:00:00+0000', 177.97);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 49.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo', 1.50, 5);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno', 4.20, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java', 31.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas', 14.20, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial', 16.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini', 19.99, 1);

-- O09 (Nora) 2026-01-09 -> 6 líneas, total 111.93

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, 99999999-9999-9999-9999-999999999999, '2026-01-09 10:00:00+0000', 111.93);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (99999999-9999-9999-9999-999999999999, dddddddd-dddd-dddd-dddd-dddddddddd09, '2026-01-09 10:00:00+0000', 111.93);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (99999999-9999-9999-9999-999999999999, '2026-01-09 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd09, 111.93);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd09, 99999999-9999-9999-9999-999999999999, '2026-01-09 10:00:00+0000', 111.93);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten', 22.75, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon', 24.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta', 12.99, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle', 9.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro', 11.80, 1);

-- O10 (Ivan) 2026-01-10 -> 5 líneas, total 92.98

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, aaaaaaaa-1111-1111-1111-111111111111, '2026-01-10 10:00:00+0000', 92.98);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (aaaaaaaa-1111-1111-1111-111111111111, dddddddd-dddd-dddd-dddd-dddddddddd10, '2026-01-10 10:00:00+0000', 92.98);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (aaaaaaaa-1111-1111-1111-111111111111, '2026-01-10 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd10, 92.98);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd10, aaaaaaaa-1111-1111-1111-111111111111, '2026-01-10 10:00:00+0000', 92.98);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 35.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla', 9.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo', 1.50, 2);

-- O11 (Ana) 2026-01-11 -> 7 líneas, total 174.50

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, 11111111-1111-1111-1111-111111111111, '2026-01-11 10:00:00+0000', 174.50);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (11111111-1111-1111-1111-111111111111, dddddddd-dddd-dddd-dddd-dddddddddd11, '2026-01-11 10:00:00+0000', 174.50);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (11111111-1111-1111-1111-111111111111, '2026-01-11 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd11, 174.50);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd11, 11111111-1111-1111-1111-111111111111, '2026-01-11 10:00:00+0000', 174.50);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Libro Python', 28.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java', 31.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 49.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas', 14.20, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle', 9.50, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd11, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40, 1);

-- O12 (Luis) 2026-01-12 -> 8 líneas, total 163.43

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 22222222-2222-2222-2222-222222222222, '2026-01-12 10:00:00+0000', 163.43);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (22222222-2222-2222-2222-222222222222, dddddddd-dddd-dddd-dddd-dddddddddd12, '2026-01-12 10:00:00+0000', 163.43);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (22222222-2222-2222-2222-222222222222, '2026-01-12 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd12, 163.43);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd12, 22222222-2222-2222-2222-222222222222, '2026-01-12 10:00:00+0000', 163.43);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume', 39.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial', 16.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro', 11.80, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten', 22.75, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno', 4.20, 4);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo', 1.50, 4);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd12, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini', 19.99, 1);

-- O13 (Marta) 2026-01-13 -> 6 líneas, total 128.62

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd13, 33333333-3333-3333-3333-333333333333, '2026-01-13 10:00:00+0000', 128.62);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (33333333-3333-3333-3333-333333333333, dddddddd-dddd-dddd-dddd-dddddddddd13, '2026-01-13 10:00:00+0000', 128.62);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (33333333-3333-3333-3333-333333333333, '2026-01-13 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd13, 128.62);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd13, 33333333-3333-3333-3333-333333333333, '2026-01-13 10:00:00+0000', 128.62);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd13, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd13, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Camiseta', 12.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd13, dddddddd-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Pantalon', 24.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd13, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Vitaminas', 14.20, 2);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd13, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Toalla', 9.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd13, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten', 22.75, 1);

-- O14 (Pablo) 2026-01-14 -> 5 líneas, total 128.00

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd14, 44444444-4444-4444-4444-444444444444, '2026-01-14 10:00:00+0000', 128.00);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (44444444-4444-4444-4444-444444444444, dddddddd-dddd-dddd-dddd-dddddddddd14, '2026-01-14 10:00:00+0000', 128.00);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (44444444-4444-4444-4444-444444444444, '2026-01-14 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd14, 128.00);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd14, 44444444-4444-4444-4444-444444444444, '2026-01-14 10:00:00+0000', 128.00);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd14, eeeeeeee-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Libro Java', 31.00, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd14, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Perfume', 39.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd14, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 49.90, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd14, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Cuaderno', 4.20, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd14, 33333333-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Boligrafo', 1.50, 2);

-- O15 (Sara) 2026-01-15 -> 7 líneas, total 120.93

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, 55555555-5555-5555-5555-555555555555, '2026-01-15 10:00:00+0000', 120.93);
INSERT INTO orders_by_customer (customer_id, order_id, order_date, total)
VALUES (55555555-5555-5555-5555-555555555555, dddddddd-dddd-dddd-dddd-dddddddddd15, '2026-01-15 10:00:00+0000', 120.93);
INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total)
VALUES (55555555-5555-5555-5555-555555555555, '2026-01-15 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd15, 120.93);
INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total)
VALUES ('all', dddddddd-dddd-dddd-dddd-dddddddddd15, 55555555-5555-5555-5555-555555555555, '2026-01-15 10:00:00+0000', 120.93);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Cuchillo chef', 17.40, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, 44444444-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Sarten', 22.75, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 3);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Puzzle', 9.50, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, 22222222-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Lego mini', 19.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, 11111111-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Crema facial', 16.99, 1);
INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd15, ffffffff-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Termometro', 11.80, 1);
