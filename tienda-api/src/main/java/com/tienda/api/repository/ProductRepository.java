package com.tienda.api.repository;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Repository;

import com.datastax.oss.driver.api.core.CqlSession;
import com.datastax.oss.driver.api.core.cql.*;

@Repository
public class ProductRepository {

  private static final String BUCKET_ALL = "all";

  private final CqlSession session;

  // --- SELECTS ---
  private final PreparedStatement psSelectById;
  private final PreparedStatement psSelectAll;
  private final PreparedStatement psSelectByCategory;
  private final PreparedStatement psSelectByCategoryPrice;

  // --- INSERTS (POST) ---
  private final PreparedStatement psInsertById;
  private final PreparedStatement psInsertAll;
  private final PreparedStatement psInsertByCategory;
  private final PreparedStatement psInsertByCategoryPrice;

  // --- UPDATES (PUT precio) ---
  private final PreparedStatement psUpdatePriceById;
  private final PreparedStatement psUpdatePriceAll;              // bucket + id
  private final PreparedStatement psUpdatePriceByCategory;       // category + id
  private final PreparedStatement psDeleteByCategoryPrice;       // category + oldPrice + id
  private final PreparedStatement psInsertByCategoryPriceNew;    // category + newPrice + id + name

  // --- DELETES (DELETE producto) ---
  private final PreparedStatement psDeleteById;
  private final PreparedStatement psDeleteAll;
  private final PreparedStatement psDeleteByCategory;
  // (products_by_category_price ya lo tenemos como delete por (category, price, id))

  public ProductRepository(CqlSession session) {
    this.session = session;

    // =========================
    // SELECTS
    // =========================
    this.psSelectById = session.prepare(
        "SELECT id, name, category, price FROM products_by_id WHERE id = ?");

    this.psSelectAll = session.prepare(
        "SELECT id, name, category, price FROM products_all WHERE bucket = ?");

    this.psSelectByCategory = session.prepare(
        "SELECT id, name, price FROM products_by_category WHERE category = ?");

    this.psSelectByCategoryPrice = session.prepare(
        "SELECT id, name, price FROM products_by_category_price WHERE category = ?");

    // =========================
    // INSERTS (POST)
    // =========================
    this.psInsertById = session.prepare(
        "INSERT INTO products_by_id (id, name, category, price) VALUES (?, ?, ?, ?)");

    this.psInsertAll = session.prepare(
        "INSERT INTO products_all (bucket, id, name, category, price) VALUES (?, ?, ?, ?, ?)");

    this.psInsertByCategory = session.prepare(
        "INSERT INTO products_by_category (category, id, name, price) VALUES (?, ?, ?, ?)");

    this.psInsertByCategoryPrice = session.prepare(
        "INSERT INTO products_by_category_price (category, price, id, name) VALUES (?, ?, ?, ?)");

    // =========================
    // UPDATES (PUT precio)
    // =========================
    this.psUpdatePriceById = session.prepare(
        "UPDATE products_by_id SET price = ? WHERE id = ?");

    this.psUpdatePriceAll = session.prepare(
        "UPDATE products_all SET price = ? WHERE bucket = ? AND id = ?");

    this.psUpdatePriceByCategory = session.prepare(
        "UPDATE products_by_category SET price = ? WHERE category = ? AND id = ?");

    // para cambiar clustering key (price) en products_by_category_price:
    // hay que borrar la fila vieja e insertar la nueva.
    this.psDeleteByCategoryPrice = session.prepare(
        "DELETE FROM products_by_category_price WHERE category = ? AND price = ? AND id = ?");

    this.psInsertByCategoryPriceNew = session.prepare(
        "INSERT INTO products_by_category_price (category, price, id, name) VALUES (?, ?, ?, ?)");

    // =========================
    // DELETES
    // =========================
    this.psDeleteById = session.prepare(
        "DELETE FROM products_by_id WHERE id = ?");

    this.psDeleteAll = session.prepare(
        "DELETE FROM products_all WHERE bucket = ? AND id = ?");

    this.psDeleteByCategory = session.prepare(
        "DELETE FROM products_by_category WHERE category = ? AND id = ?");
  }

  // =========================================================
  // DTO simple para no depender de entidades/ORM
  // =========================================================
  public static class Product {
    private UUID id;
    private String name;
    private String category;
    private BigDecimal price;

    public Product(UUID id, String name, String category, BigDecimal price) {
      this.id = id;
      this.name = name;
      this.category = category;
      this.price = price;
    }

    public UUID getId() { return id; }
    public String getName() { return name; }
    public String getCategory() { return category; }
    public BigDecimal getPrice() { return price; }
  }

  // =========================================================
  // GET by id
  // =========================================================
  public Product findById(UUID id) {
    BoundStatement bs = psSelectById.bind(id);
    Row row = session.execute(bs).one();
    if (row == null) return null;

    return new Product(
        row.getUuid("id"),
        row.getString("name"),
        row.getString("category"),
        row.getBigDecimal("price")
    );
  }

  // =========================================================
  // GET all
  // =========================================================
  public List<Product> findAll() {
    BoundStatement bs = psSelectAll.bind(BUCKET_ALL);
    ResultSet rs = session.execute(bs);

    List<Product> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new Product(
          row.getUuid("id"),
          row.getString("name"),
          row.getString("category"),
          row.getBigDecimal("price")
      ));
    }
    return out;
  }

  // =========================================================
  // GET by category
  // (nota: esta tabla no trae category en columnas, ya la sabes por el WHERE)
  // =========================================================
  public List<Product> findByCategory(String category) {
    BoundStatement bs = psSelectByCategory.bind(category);
    ResultSet rs = session.execute(bs);

    List<Product> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new Product(
          row.getUuid("id"),
          row.getString("name"),
          category,
          row.getBigDecimal("price")
      ));
    }
    return out;
  }

  // =========================================================
  // GET by category ordered by price (ASC)
  // (ya viene ordenado por clustering)
  // =========================================================
  public List<Product> findByCategoryOrderByPrice(String category) {
    BoundStatement bs = psSelectByCategoryPrice.bind(category);
    ResultSet rs = session.execute(bs);

    List<Product> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new Product(
          row.getUuid("id"),
          row.getString("name"),
          category,
          row.getBigDecimal("price")
      ));
    }
    return out;
  }

  // =========================================================
  // POST producto (inserta en 4 tablas)
  // Nota Cassandra: INSERT es UPSERT. Aquí asumimos que quieres "crear".
  // =========================================================
  public void create(Product p) {
    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    batch.addStatement(psInsertById.bind(p.getId(), p.getName(), p.getCategory(), p.getPrice()));
    batch.addStatement(psInsertAll.bind(BUCKET_ALL, p.getId(), p.getName(), p.getCategory(), p.getPrice()));
    batch.addStatement(psInsertByCategory.bind(p.getCategory(), p.getId(), p.getName(), p.getPrice()));
    batch.addStatement(psInsertByCategoryPrice.bind(p.getCategory(), p.getPrice(), p.getId(), p.getName()));

    session.execute(batch.build());
  }

  // =========================================================
  // PUT precio por id (actualiza 4 tablas)
  // OJO: products_by_category_price cambia clustering key => delete+insert
  // =========================================================
  public boolean updatePrice(UUID productId, BigDecimal newPrice) {
    // 1) necesitamos category, name y oldPrice
    Product existing = findById(productId);
    if (existing == null) return false;

    BigDecimal oldPrice = existing.getPrice();
    String category = existing.getCategory();
    String name = existing.getName();

    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    // by_id
    batch.addStatement(psUpdatePriceById.bind(newPrice, productId));

    // all
    batch.addStatement(psUpdatePriceAll.bind(newPrice, BUCKET_ALL, productId));

    // by_category
    batch.addStatement(psUpdatePriceByCategory.bind(newPrice, category, productId));

    // by_category_price (clustering)
    batch.addStatement(psDeleteByCategoryPrice.bind(category, oldPrice, productId));
    batch.addStatement(psInsertByCategoryPriceNew.bind(category, newPrice, productId, name));

    session.execute(batch.build());
    return true;
  }

  // =========================================================
  // DELETE producto por id (borra en 4 tablas)
  // (necesita category y price para borrar en las denormalizadas)
  // =========================================================
  public boolean deleteById(UUID productId) {
    Product existing = findById(productId);
    if (existing == null) return false;

    String category = existing.getCategory();
    BigDecimal price = existing.getPrice();

    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    batch.addStatement(psDeleteById.bind(productId));
    batch.addStatement(psDeleteAll.bind(BUCKET_ALL, productId));
    batch.addStatement(psDeleteByCategory.bind(category, productId));
    batch.addStatement(psDeleteByCategoryPrice.bind(category, price, productId));

    session.execute(batch.build());
    return true;
  }
}
