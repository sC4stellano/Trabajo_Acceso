-- KEYSPACE
CREATE KEYSPACE IF NOT EXISTS tienda
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE tienda;

-- PRODUCTOS
CREATE TABLE IF NOT EXISTS products_by_id (
  id uuid PRIMARY KEY,
  name text,
  category text,
  price decimal
);

CREATE TABLE IF NOT EXISTS products_by_category (
  category text,
  id uuid,
  name text,
  price decimal,
  PRIMARY KEY (category, id)
);

CREATE TABLE IF NOT EXISTS products_by_category_price (
  category text,
  price decimal,
  id uuid,
  name text,
  PRIMARY KEY (category, price, id)
) WITH CLUSTERING ORDER BY (price ASC, id ASC);

-- CLIENTES
CREATE TABLE IF NOT EXISTS customers_by_id (
  id uuid PRIMARY KEY,
  name text,
  email text
);

-- PEDIDOS
CREATE TABLE IF NOT EXISTS orders_by_id (
  order_id uuid PRIMARY KEY,
  customer_id uuid,
  order_date timestamp,
  total decimal
);

CREATE TABLE IF NOT EXISTS orders_by_customer (
  customer_id uuid,
  order_date timestamp,
  order_id uuid,
  total decimal,
  PRIMARY KEY (customer_id, order_date, order_id)
) WITH CLUSTERING ORDER BY (order_date DESC, order_id ASC);

-- LINEAS
CREATE TABLE IF NOT EXISTS order_lines_by_order (
  order_id uuid,
  product_id uuid,
  product_name text,
  unit_price decimal,
  quantity int,
  PRIMARY KEY (order_id, product_id)
);
