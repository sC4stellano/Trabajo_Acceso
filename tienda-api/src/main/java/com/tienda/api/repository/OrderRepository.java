package com.tienda.api.repository;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Repository;

import com.datastax.oss.driver.api.core.CqlSession;
import com.datastax.oss.driver.api.core.cql.*;

@Repository
public class OrderRepository {

  private static final String BUCKET_ALL = "all";

  private final CqlSession session;

  // =========================
  // SELECTS
  // =========================
  private final PreparedStatement psSelectAll;                 // orders_all (bucket)
  private final PreparedStatement psSelectById;                // orders_by_id (order_id)
  private final PreparedStatement psSelectByCustomer;          // orders_by_customer (customer_id)
  private final PreparedStatement psSelectByCustomerDate;      // orders_by_customer_date (customer_id)
  private final PreparedStatement psSelectLinesByOrder;        // order_lines_by_order (order_id)

  // =========================
  // INSERTS (POST)
  // =========================
  private final PreparedStatement psInsertById;
  private final PreparedStatement psInsertByCustomer;
  private final PreparedStatement psInsertByCustomerDate;
  private final PreparedStatement psInsertAll;
  private final PreparedStatement psInsertLine;

  // =========================
  // UPDATES (PUT fecha)
  // =========================
  private final PreparedStatement psUpdateDateById;            // order_id
  private final PreparedStatement psUpdateDateByCustomer;      // customer_id + order_id
  private final PreparedStatement psUpdateDateAll;             // bucket + order_id

  // Para orders_by_customer_date (order_date es clustering => delete+insert)
  private final PreparedStatement psDeleteByCustomerDateOld;   // customer_id + old_date + order_id
  private final PreparedStatement psInsertByCustomerDateNew;   // customer_id + new_date + order_id + total

  // =========================
  // UPDATES extra (opcional)
  // =========================
  private final PreparedStatement psUpdateTotalById;           // si algún día quieres cambiar total también

  // =========================
  // DELETES (DELETE pedido)
  // =========================
  private final PreparedStatement psDeleteById;
  private final PreparedStatement psDeleteByCustomer;
  private final PreparedStatement psDeleteByCustomerDate;
  private final PreparedStatement psDeleteAll;
  private final PreparedStatement psDeleteLinesByOrder;        // borrar todas las líneas de un pedido

  public OrderRepository(CqlSession session) {
    this.session = session;

    // =========================
    // SELECTS
    // =========================
    this.psSelectAll = session.prepare(
        "SELECT order_id, customer_id, order_date, total FROM orders_all WHERE bucket = ?");

    this.psSelectById = session.prepare(
        "SELECT order_id, customer_id, order_date, total FROM orders_by_id WHERE order_id = ?");

    this.psSelectByCustomer = session.prepare(
        "SELECT order_id, order_date, total FROM orders_by_customer WHERE customer_id = ?");

    this.psSelectByCustomerDate = session.prepare(
        "SELECT order_id, order_date, total FROM orders_by_customer_date WHERE customer_id = ?");

    this.psSelectLinesByOrder = session.prepare(
        "SELECT product_id, product_name, unit_price, quantity FROM order_lines_by_order WHERE order_id = ?");

    // =========================
    // INSERTS (POST)
    // =========================
    this.psInsertById = session.prepare(
        "INSERT INTO orders_by_id (order_id, customer_id, order_date, total) VALUES (?, ?, ?, ?)");

    this.psInsertByCustomer = session.prepare(
        "INSERT INTO orders_by_customer (customer_id, order_id, order_date, total) VALUES (?, ?, ?, ?)");

    this.psInsertByCustomerDate = session.prepare(
        "INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total) VALUES (?, ?, ?, ?)");

    this.psInsertAll = session.prepare(
        "INSERT INTO orders_all (bucket, order_id, customer_id, order_date, total) VALUES (?, ?, ?, ?, ?)");

    this.psInsertLine = session.prepare(
        "INSERT INTO order_lines_by_order (order_id, product_id, product_name, unit_price, quantity) VALUES (?, ?, ?, ?, ?)");

    // =========================
    // UPDATES (PUT fecha)
    // =========================
    this.psUpdateDateById = session.prepare(
        "UPDATE orders_by_id SET order_date = ? WHERE order_id = ?");

    this.psUpdateDateByCustomer = session.prepare(
        "UPDATE orders_by_customer SET order_date = ? WHERE customer_id = ? AND order_id = ?");

    this.psUpdateDateAll = session.prepare(
        "UPDATE orders_all SET order_date = ? WHERE bucket = ? AND order_id = ?");

    this.psDeleteByCustomerDateOld = session.prepare(
        "DELETE FROM orders_by_customer_date WHERE customer_id = ? AND order_date = ? AND order_id = ?");

    this.psInsertByCustomerDateNew = session.prepare(
        "INSERT INTO orders_by_customer_date (customer_id, order_date, order_id, total) VALUES (?, ?, ?, ?)");

    // (opcional)
    this.psUpdateTotalById = session.prepare(
        "UPDATE orders_by_id SET total = ? WHERE order_id = ?");

    // =========================
    // DELETES
    // =========================
    this.psDeleteById = session.prepare(
        "DELETE FROM orders_by_id WHERE order_id = ?");

    this.psDeleteByCustomer = session.prepare(
        "DELETE FROM orders_by_customer WHERE customer_id = ? AND order_id = ?");

    this.psDeleteByCustomerDate = session.prepare(
        "DELETE FROM orders_by_customer_date WHERE customer_id = ? AND order_date = ? AND order_id = ?");

    this.psDeleteAll = session.prepare(
        "DELETE FROM orders_all WHERE bucket = ? AND order_id = ?");

    this.psDeleteLinesByOrder = session.prepare(
        "DELETE FROM order_lines_by_order WHERE order_id = ?");
  }

  // =========================================================
  // DTOs simples
  // =========================================================
  public static class OrderSummary {
    private UUID orderId;
    private UUID customerId;
    private Instant orderDate;
    private BigDecimal total;

    public OrderSummary(UUID orderId, UUID customerId, Instant orderDate, BigDecimal total) {
      this.orderId = orderId;
      this.customerId = customerId;
      this.orderDate = orderDate;
      this.total = total;
    }

    public UUID getOrderId() { return orderId; }
    public UUID getCustomerId() { return customerId; }
    public Instant getOrderDate() { return orderDate; }
    public BigDecimal getTotal() { return total; }
  }

  public static class OrderLine {
    private UUID productId;
    private String productName;
    private BigDecimal unitPrice;
    private int quantity;

    public OrderLine(UUID productId, String productName, BigDecimal unitPrice, int quantity) {
      this.productId = productId;
      this.productName = productName;
      this.unitPrice = unitPrice;
      this.quantity = quantity;
    }

    public UUID getProductId() { return productId; }
    public String getProductName() { return productName; }
    public BigDecimal getUnitPrice() { return unitPrice; }
    public int getQuantity() { return quantity; }
  }

  // =========================================================
  // GET ALL (orders_all)
  // =========================================================
  public List<OrderSummary> findAll() {
    BoundStatement bs = psSelectAll.bind(BUCKET_ALL);
    ResultSet rs = session.execute(bs);

    List<OrderSummary> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new OrderSummary(
          row.getUuid("order_id"),
          row.getUuid("customer_id"),
          row.getInstant("order_date"),
          row.getBigDecimal("total")
      ));
    }
    return out;
  }

  // =========================================================
  // GET by id (orders_by_id)
  // =========================================================
  public OrderSummary findById(UUID orderId) {
    BoundStatement bs = psSelectById.bind(orderId);
    Row row = session.execute(bs).one();
    if (row == null) return null;

    return new OrderSummary(
        row.getUuid("order_id"),
        row.getUuid("customer_id"),
        row.getInstant("order_date"),
        row.getBigDecimal("total")
    );
  }

  // =========================================================
  // GET by customer (orders_by_customer)
  // =========================================================
  public List<OrderSummary> findByCustomer(UUID customerId) {
    BoundStatement bs = psSelectByCustomer.bind(customerId);
    ResultSet rs = session.execute(bs);

    List<OrderSummary> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new OrderSummary(
          row.getUuid("order_id"),
          customerId,
          row.getInstant("order_date"),
          row.getBigDecimal("total")
      ));
    }
    return out;
  }

  // =========================================================
  // GET by customer ordered by date DESC (orders_by_customer_date)
  // =========================================================
  public List<OrderSummary> findByCustomerOrderedByDate(UUID customerId) {
    BoundStatement bs = psSelectByCustomerDate.bind(customerId);
    ResultSet rs = session.execute(bs);

    List<OrderSummary> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new OrderSummary(
          row.getUuid("order_id"),
          customerId,
          row.getInstant("order_date"),
          row.getBigDecimal("total")
      ));
    }
    return out;
  }

  // =========================================================
  // GET líneas por order_id (order_lines_by_order)
  // =========================================================
  public List<OrderLine> findLinesByOrderId(UUID orderId) {
    BoundStatement bs = psSelectLinesByOrder.bind(orderId);
    ResultSet rs = session.execute(bs);

    List<OrderLine> out = new ArrayList<>();
    for (Row row : rs) {
      out.add(new OrderLine(
          row.getUuid("product_id"),
          row.getString("product_name"),
          row.getBigDecimal("unit_price"),
          row.getInt("quantity")
      ));
    }
    return out;
  }

  // =========================================================
  // POST pedido (inserta en 4 tablas + líneas)
  // =========================================================
  public void create(OrderSummary order, List<OrderLine> lines) {
    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    UUID orderId = order.getOrderId();
    UUID customerId = order.getCustomerId();
    Instant orderDate = order.getOrderDate();
    BigDecimal total = order.getTotal();

    batch.addStatement(psInsertById.bind(orderId, customerId, orderDate, total));
    batch.addStatement(psInsertByCustomer.bind(customerId, orderId, orderDate, total));
    batch.addStatement(psInsertByCustomerDate.bind(customerId, orderDate, orderId, total));
    batch.addStatement(psInsertAll.bind(BUCKET_ALL, orderId, customerId, orderDate, total));

    if (lines != null) {
      for (OrderLine l : lines) {
        batch.addStatement(psInsertLine.bind(
            orderId,
            l.getProductId(),
            l.getProductName(),
            l.getUnitPrice(),
            l.getQuantity()
        ));
      }
    }

    session.execute(batch.build());
  }

  // =========================================================
  // PUT fecha por order_id
  // - UPDATE en orders_by_id, orders_by_customer, orders_all
  // - DELETE+INSERT en orders_by_customer_date (porque order_date es clustering key)
  // =========================================================
  public boolean updateOrderDate(UUID orderId, Instant newDate) {
    OrderSummary existing = findById(orderId);
    if (existing == null) return false;

    UUID customerId = existing.getCustomerId();
    Instant oldDate = existing.getOrderDate();
    BigDecimal total = existing.getTotal();

    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    // 1) Tablas donde order_date NO es clave => UPDATE directo
    batch.addStatement(psUpdateDateById.bind(newDate, orderId));
    batch.addStatement(psUpdateDateByCustomer.bind(newDate, customerId, orderId));
    batch.addStatement(psUpdateDateAll.bind(newDate, BUCKET_ALL, orderId));

    // 2) Tabla donde order_date ES clustering => delete old + insert new
    batch.addStatement(psDeleteByCustomerDateOld.bind(customerId, oldDate, orderId));
    batch.addStatement(psInsertByCustomerDateNew.bind(customerId, newDate, orderId, total));

    session.execute(batch.build());
    return true;
  }

  // =========================================================
  // DELETE pedido por order_id
  // (necesita customer_id + order_date para las tablas denormalizadas)
  // =========================================================
  public boolean deleteById(UUID orderId) {
    OrderSummary existing = findById(orderId);
    if (existing == null) return false;

    UUID customerId = existing.getCustomerId();
    Instant orderDate = existing.getOrderDate();

    BatchStatementBuilder batch = BatchStatement.builder(DefaultBatchType.LOGGED);

    batch.addStatement(psDeleteById.bind(orderId));
    batch.addStatement(psDeleteAll.bind(BUCKET_ALL, orderId));
    batch.addStatement(psDeleteByCustomer.bind(customerId, orderId));
    batch.addStatement(psDeleteByCustomerDate.bind(customerId, orderDate, orderId));

    // borrar TODAS las líneas del pedido (partition key only)
    batch.addStatement(psDeleteLinesByOrder.bind(orderId));

    session.execute(batch.build());
    return true;
  }
}
