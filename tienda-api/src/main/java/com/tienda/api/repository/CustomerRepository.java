package com.tienda.api.repository;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Repository;

import com.datastax.oss.driver.api.core.CqlSession;
import com.datastax.oss.driver.api.core.cql.*;

@Repository
public class CustomerRepository {

  private static final String BUCKET_ALL = "all";

  private final CqlSession session;

  // --- SELECTS ---
  private final PreparedStatement psSelectById;
  private final PreparedStatement psSelectAll;

  // --- INSERTS (POST) ---
  private final PreparedStatement psInsertById;
  private final PreparedStatement psInsertAll;

  // --- UPDATES (PUT name) ---
  private final PreparedStatement psUpdateNameById;
  private final PreparedStatement psUpdateNameAll;

  // --- DELETES (DELETE customer) ---
  private final PreparedStatement psDeleteById;
  private final PreparedStatement psDeleteAll;

  public CustomerRepository(CqlSession session) {
    this.session = session;

    // =========================
    // SELECTS
    // =========================
    this.psSelectById = session.prepare(
        "SELECT id, name, email FROM customers_by_id WHERE id = ?");

    this.psSelectAll = session.prepare(
        "SELECT id, name, email FROM customers_all WHERE bucket = ?");

    // =========================
    // INSERTS (POST)
    // =========================
    this.psInsertById = session.prepare(
        "INSERT INTO customers_by_id (id, name, email) VALUES (?, ?, ?)");

    this.psInsertAll = session.prepare(
        "INSERT INTO customers_all (bucket, id, name, email) VALUES (?, ?, ?, ?)");

    // =========================
    // UPDATES (PUT name)
    // =========================
    this.psUpdateNameById = session.prepare(
        "UPDATE customers_by_id SET name = ? WHERE id = ?");

    this.psUpdateNameAll = session.prepare(
        "UPDATE customers_all SET name = ? WHERE bucket = ? AND id = ?");

    // =========================
    // DELETES
    // =========================
    this.psDeleteById = session.prepare(
        "DELETE FROM customers_by_id WHERE id = ?");

    this.psDeleteAll = session.prepare(
        "DELETE FROM customers_all WHERE bucket = ? AND id = ?");
  }

  // =========================================================
  // DTO simple (sin ORM)
  // =========================================================
  public static class Customer {
    private UUID id;
    private String name;
    private String email;

    public Customer() {}

    public Customer(UUID id, String name, String email) {
      this.id = id;
      this.name = name;
      this.email = email;
    }

    public UUID getId() { return id; }
    public String getName() { return name; }
    public String getEmail() { return email; }

    public void setId(UUID id) { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setEmail(String email) { this.email = email; }
  }

  // =========================================================
  // GET by id
  // =========================================================
  public Customer findById(UUID id) {
    BoundStatement bs = psSelectById.bind(id);
    Row row = session.execute(bs).one();
    if (row == null) return null;

    return new Customer(
        row.getUuid("id"),
        row.getString("name"),
        row.getString("email")
    );
  }

  // =========================================================
  // GET all
  // =========================================================
  public List<Customer> findAll() {
    BoundStatement bs = psSelectAll.bind(BUCKET_ALL);
    ResultSet rs = session.execute(bs);

    List<Customer> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new Customer(
          row.getUuid("id"),
          row.getString("name"),
          row.getString("email")
      ));
    }
    return out;
  }

  // =========================================================
  // POST customer (inserta en 2 tablas)
  // Nota: INSERT en Cassandra es UPSERT
  // =========================================================
  public void create(Customer c) {
    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    batch.addStatement(psInsertById.bind(c.getId(), c.getName(), c.getEmail()));
    batch.addStatement(psInsertAll.bind(BUCKET_ALL, c.getId(), c.getName(), c.getEmail()));

    session.execute(batch.build());
  }

  // =========================================================
  // PUT name only (actualiza en 2 tablas)
  // =========================================================
  public boolean updateName(UUID customerId, String newName) {
    Customer existing = findById(customerId);
    if (existing == null) return false;

    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    batch.addStatement(psUpdateNameById.bind(newName, customerId));
    batch.addStatement(psUpdateNameAll.bind(newName, BUCKET_ALL, customerId));

    session.execute(batch.build());
    return true;
  }

  // =========================================================
  // DELETE customer (borra en 2 tablas)
  // =========================================================
  public boolean deleteById(UUID customerId) {
    Customer existing = findById(customerId);
    if (existing == null) return false;

    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    batch.addStatement(psDeleteById.bind(customerId));
    batch.addStatement(psDeleteAll.bind(BUCKET_ALL, customerId));

    session.execute(batch.build());
    return true;
  }
}
