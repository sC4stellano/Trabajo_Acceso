USE tienda;

// Get all de products
SELECT * FROM products_all WHERE bucket = 'all';

// Obtener un producto por su ID
SELECT * FROM products_by_id
WHERE id = aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1;

// Listar todos los productos de una categoría
SELECT * FROM products_by_category
WHERE category = 'electronica';

// Listar los productos de una categoría ordenados por precio
SELECT * FROM products_by_category_price
WHERE category = 'electronica';

// Obtener un pedido por su ID
SELECT * FROM orders_by_id
WHERE order_id = dddddddd-dddd-dddd-dddd-dddddddddd01;


// Listar todos los pedidos de un cliente y tambien lista pedidos de un cliente ordenados por fecha más reciente 
SELECT * FROM orders_by_customer
WHERE customer_id = 11111111-1111-1111-1111-111111111111;

SELECT * FROM orders_by_customer_date
WHERE customer_id = 11111111-1111-1111-1111-111111111111;


// Obtener todas las líneas de un pedido
SELECT * FROM order_lines_by_order
WHERE order_id = dddddddd-dddd-dddd-dddd-dddddddddd01;

INSERT INTO orders_by_id (order_id, customer_id, order_date, total)
VALUES (
  eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee,
  11111111-1111-1111-1111-111111111111,
  '2026-01-18 16:20:00+0000',
  67.48
);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (
  11111111-1111-1111-1111-111111111111,
  '2026-01-18 16:20:00+0000',
  eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee,
  67.48
);

INSERT INTO order_lines_by_order (
  order_id,
  product_id,
  product_name,
  unit_price,
  quantity
)
VALUES (
  eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee,
  aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1,
  'Auriculares',
  29.99,
  2
);

INSERT INTO order_lines_by_order (
  order_id,
  product_id,
  product_name,
  unit_price,
  quantity
)
VALUES (
  eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee,
  cccccccc-cccc-cccc-cccc-ccccccccccc2,
  'Comba',
  7.50,
  1
);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (
  11111111-1111-1111-1111-111111111111,
  '2025-06-15 14:30:00+0000',
  ffffffff-ffff-ffff-ffff-fffffffffff2,
  42.50
);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (
  11111111-1111-1111-1111-111111111111,
  '2026-01-18 16:20:00+0000',
  ffffffff-ffff-ffff-ffff-fffffffffff3,
  67.48
);

INSERT INTO orders_by_customer (customer_id, order_date, order_id, total)
VALUES (
  11111111-1111-1111-1111-111111111111,
  '2024-03-10 09:00:00+0000',
  ffffffff-ffff-ffff-ffff-fffffffffff1,
  25.00
);