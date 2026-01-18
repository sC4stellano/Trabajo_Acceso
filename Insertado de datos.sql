USE tienda;

-- CLIENTES (5)
INSERT INTO customers_by_id (id, name, email) VALUES (11111111-1111-1111-1111-111111111111, 'Ana', 'ana@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (22222222-2222-2222-2222-222222222222, 'Luis', 'luis@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (33333333-3333-3333-3333-333333333333, 'Marta', 'marta@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (44444444-4444-4444-4444-444444444444, 'Pablo', 'pablo@mail.com');
INSERT INTO customers_by_id (id, name, email) VALUES (55555555-5555-5555-5555-555555555555, 'Sara', 'sara@mail.com');

-- PRODUCTOS (10) y 3 categorías: 'electronica', 'hogar', 'deporte'
-- IDs fijos:
-- E1..E4
INSERT INTO products_by_id (id, name, category, price) VALUES (aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 'electronica', 29.99);
INSERT INTO products_by_id (id, name, category, price) VALUES (aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 'electronica', 49.90);
INSERT INTO products_by_id (id, name, category, price) VALUES (aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa3, 'Raton', 'electronica', 19.50);
INSERT INTO products_by_id (id, name, category, price) VALUES (aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa4, 'Webcam', 'electronica', 39.00);

-- H1..H3
INSERT INTO products_by_id (id, name, category, price) VALUES (bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 'hogar', 15.00);
INSERT INTO products_by_id (id, name, category, price) VALUES (bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Sarten', 'hogar', 22.75);
INSERT INTO products_by_id (id, name, category, price) VALUES (bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb3, 'Toalla', 'hogar', 9.99);

-- D1..D3
INSERT INTO products_by_id (id, name, category, price) VALUES (cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 'deporte', 35.00);
INSERT INTO products_by_id (id, name, category, price) VALUES (cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 'deporte', 7.50);
INSERT INTO products_by_id (id, name, category, price) VALUES (cccccccc-cccc-cccc-cccc-ccccccccccc3, 'Esterilla', 'deporte', 18.00);

-- Poblar tablas denormalizadas por categoría (mismos datos)
-- electronica
INSERT INTO products_by_category (category, id, name, price) VALUES ('electronica', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99);
INSERT INTO products_by_category (category, id, name, price) VALUES ('electronica', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 49.90);
INSERT INTO products_by_category (category, id, name, price) VALUES ('electronica', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa3, 'Raton', 19.50);
INSERT INTO products_by_category (category, id, name, price) VALUES ('electronica', aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa4, 'Webcam', 39.00);

INSERT INTO products_by_category_price (category, price, id, name) VALUES ('electronica', 29.99, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('electronica', 49.90, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('electronica', 19.50, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa3, 'Raton');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('electronica', 39.00, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa4, 'Webcam');

-- hogar
INSERT INTO products_by_category (category, id, name, price) VALUES ('hogar', bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00);
INSERT INTO products_by_category (category, id, name, price) VALUES ('hogar', bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Sarten', 22.75);
INSERT INTO products_by_category (category, id, name, price) VALUES ('hogar', bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb3, 'Toalla', 9.99);

INSERT INTO products_by_category_price (category, price, id, name) VALUES ('hogar', 15.00, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('hogar', 22.75, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Sarten');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('hogar', 9.99, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb3, 'Toalla');

-- deporte
INSERT INTO products_by_category (category, id, name, price) VALUES ('deporte', cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 35.00);
INSERT INTO products_by_category (category, id, name, price) VALUES ('deporte', cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50);
INSERT INTO products_by_category (category, id, name, price) VALUES ('deporte', cccccccc-cccc-cccc-cccc-ccccccccccc3, 'Esterilla', 18.00);

INSERT INTO products_by_category_price (category, price, id, name) VALUES ('deporte', 35.00, cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('deporte', 7.50, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba');
INSERT INTO products_by_category_price (category, price, id, name) VALUES ('deporte', 18.00, cccccccc-cccc-cccc-cccc-ccccccccccc3, 'Esterilla');


-- PEDIDOS (10) + LINEAS
-- Orders IDs fijos: o1..o10
-- Fechas escalonadas para probar "más recientes primero"
-- O1
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, 11111111-1111-1111-1111-111111111111, '2026-01-10 10:00:00+0000', 59.49);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (11111111-1111-1111-1111-111111111111, '2026-01-10 10:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd01, 59.49);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa3, 'Raton', 19.50, 1);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd01, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb3, 'Toalla', 9.99, 1);


-- O2
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, 22222222-2222-2222-2222-222222222222, '2026-01-11 12:00:00+0000', 22.50);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (22222222-2222-2222-2222-222222222222, '2026-01-11 12:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd02, 22.50);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd02, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 3);


-- O3
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, 33333333-3333-3333-3333-333333333333, '2026-01-12 09:15:00+0000', 35.00);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (33333333-3333-3333-3333-333333333333, '2026-01-12 09:15:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd03, 35.00);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd03, cccccccc-cccc-cccc-cccc-ccccccccccc1, 'Guantes boxeo', 35.00, 1);


-- O4
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, 44444444-4444-4444-4444-444444444444, '2026-01-13 18:30:00+0000', 22.75);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (44444444-4444-4444-4444-444444444444, '2026-01-13 18:30:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd04, 22.75);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd04, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2, 'Sarten', 22.75, 1);


-- O5
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, 55555555-5555-5555-5555-555555555555, '2026-01-14 08:00:00+0000', 54.00);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (55555555-5555-5555-5555-555555555555, '2026-01-14 08:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd05, 54.00);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa4, 'Webcam', 39.00, 1);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd05, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00, 1);


-- O6
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, 11111111-1111-1111-1111-111111111111, '2026-01-15 11:00:00+0000', 49.90);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (11111111-1111-1111-1111-111111111111, '2026-01-15 11:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd06, 49.90);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd06, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2, 'Teclado', 49.90, 1);


-- O7
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, 22222222-2222-2222-2222-222222222222, '2026-01-16 14:45:00+0000', 18.00);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (22222222-2222-2222-2222-222222222222, '2026-01-16 14:45:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd07, 18.00);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd07, cccccccc-cccc-cccc-cccc-ccccccccccc3, 'Esterilla', 18.00, 1);


-- O8
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, 33333333-3333-3333-3333-333333333333, '2026-01-17 10:30:00+0000', 44.99);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (33333333-3333-3333-3333-333333333333, '2026-01-17 10:30:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd08, 44.99);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb3, 'Toalla', 9.99, 1);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1, 'Auriculares', 29.99, 1);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd08, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 1);


-- O9
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, 44444444-4444-4444-4444-444444444444, '2026-01-18 09:00:00+0000', 15.00);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (44444444-4444-4444-4444-444444444444, '2026-01-18 09:00:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd09, 15.00);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd09, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1, 'Lampara', 15.00, 1);


-- O10
INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, 55555555-5555-5555-5555-555555555555, '2026-01-18 16:20:00+0000', 27.00);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (55555555-5555-5555-5555-555555555555, '2026-01-18 16:20:00+0000', dddddddd-dddd-dddd-dddd-dddddddddd10, 27.00);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, cccccccc-cccc-cccc-cccc-ccccccccccc2, 'Comba', 7.50, 2);

INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity)
VALUES (dddddddd-dddd-dddd-dddd-dddddddddd10, bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb3, 'Toalla', 9.99, 1);
