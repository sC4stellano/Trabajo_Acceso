package com.tienda.api.controller;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.tienda.api.repository.OrderRepository.OrderLine;
import com.tienda.api.repository.OrderRepository.OrderSummary;
import com.tienda.api.service.OrderService;

@RestController
@RequestMapping("/pedidos")
public class OrderController {

  private final OrderService service;

  public OrderController(OrderService service) {
    this.service = service;
  }

  // =========================================================
  // GET ALL
  // GET /pedidos
  // =========================================================
  @GetMapping
  public ResponseEntity<List<OrderSummary>> getAll() {
    return ResponseEntity.ok(service.getAll());
  }

  // =========================================================
  // GET BY ID
  // GET /pedidos/{id}
  // =========================================================
  @GetMapping("/{id}")
  public ResponseEntity<OrderSummary> getById(@PathVariable UUID id) {
    OrderSummary o = service.getById(id);
    if (o == null) return ResponseEntity.notFound().build();
    return ResponseEntity.ok(o);
  }

  // =========================================================
  // GET BY CUSTOMER
  // GET /pedidos/cliente/{customerId}
  // =========================================================
  @GetMapping("/cliente/{customerId}")
  public ResponseEntity<List<OrderSummary>> getByCustomer(@PathVariable UUID customerId) {
    return ResponseEntity.ok(service.getByCustomer(customerId));
  }

  // =========================================================
  // GET BY CUSTOMER ORDERED BY DATE (DESC)
  // GET /pedidos/cliente/{customerId}/fecha
  // =========================================================
  @GetMapping("/cliente/{customerId}/fecha")
  public ResponseEntity<List<OrderSummary>> getByCustomerOrderByDate(@PathVariable UUID customerId) {
    return ResponseEntity.ok(service.getByCustomerOrderByDate(customerId));
  }

  // =========================================================
  // GET ORDER LINES
  // GET /pedidos/{id}/lineas
  // =========================================================
  @GetMapping("/{id}/lineas")
  public ResponseEntity<List<OrderLine>> getLines(@PathVariable UUID id) {
    return ResponseEntity.ok(service.getLinesByOrderId(id));
  }

  // =========================================================
  // POST ORDER
  // POST /pedidos
  // body:
  // {
  //   "order": { ... },
  //   "lines": [ ... ]
  // }
  // =========================================================
  @PostMapping
  public ResponseEntity<Void> create(@RequestBody CreateOrderRequest body) {
    if (body == null || body.order == null) {
      return ResponseEntity.badRequest().build();
    }
    service.create(body.order, body.lines);
    return ResponseEntity.status(HttpStatus.CREATED).build();
  }

  // =========================================================
  // PUT DATE ONLY
  // PUT /pedidos/{id}/fecha
  // body: { "orderDate": "2026-01-20T10:00:00Z" }
  // =========================================================
  @PutMapping("/{id}/fecha")
  public ResponseEntity<Void> updateDate(
      @PathVariable UUID id,
      @RequestBody UpdateOrderDateRequest body) {

    if (body == null || body.orderDate == null) {
      return ResponseEntity.badRequest().build();
    }

    boolean updated;
    try {
      updated = service.updateOrderDate(id, body.orderDate);
    } catch (IllegalArgumentException e) {
      return ResponseEntity.badRequest().build();
    }

    if (!updated) return ResponseEntity.notFound().build();
    return ResponseEntity.noContent().build();
  }

  // =========================================================
  // DELETE ORDER
  // DELETE /pedidos/{id}
  // =========================================================
  @DeleteMapping("/{id}")
  public ResponseEntity<Void> delete(@PathVariable UUID id) {
    boolean deleted = service.delete(id);
    if (!deleted) return ResponseEntity.notFound().build();
    return ResponseEntity.noContent().build();
  }

  // =========================================================
  // DTOs
  // =========================================================

  public static class UpdateOrderDateRequest {
    public Instant orderDate;
  }

  public static class CreateOrderRequest {
    public OrderSummary order;
    public List<OrderLine> lines;
  }
}
