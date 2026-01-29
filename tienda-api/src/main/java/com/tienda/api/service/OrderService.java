package com.tienda.api.service;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Service;

import com.tienda.api.repository.OrderRepository;
import com.tienda.api.repository.OrderRepository.OrderLine;
import com.tienda.api.repository.OrderRepository.OrderSummary;

@Service
public class OrderService {

  private final OrderRepository repo;

  public OrderService(OrderRepository repo) {
    this.repo = repo;
  }

  // =========================================================
  // GET ALL
  // =========================================================
  public List<OrderSummary> getAll() {
    return repo.findAll();
  }

  // =========================================================
  // GET BY ID
  // =========================================================
  public OrderSummary getById(UUID orderId) {
    return repo.findById(orderId);
  }

  // =========================================================
  // GET BY CUSTOMER
  // =========================================================
  public List<OrderSummary> getByCustomer(UUID customerId) {
    return repo.findByCustomer(customerId);
  }

  // =========================================================
  // GET BY CUSTOMER ORDERED BY DATE (DESC)
  // =========================================================
  public List<OrderSummary> getByCustomerOrderByDate(UUID customerId) {
    return repo.findByCustomerOrderedByDate(customerId);
  }

  // =========================================================
  // GET LINES BY ORDER ID
  // =========================================================
  public List<OrderLine> getLinesByOrderId(UUID orderId) {
    return repo.findLinesByOrderId(orderId);
  }

  // =========================================================
  // POST ORDER
  // =========================================================
  public void create(OrderSummary order, List<OrderLine> lines) {
    // validaciones mínimas (igual filosofía que en ProductService)
    if (order == null) {
      throw new IllegalArgumentException("El pedido no puede ser null");
    }
    if (order.getOrderId() == null) {
      throw new IllegalArgumentException("El orderId es obligatorio");
    }
    if (order.getCustomerId() == null) {
      throw new IllegalArgumentException("El customerId es obligatorio");
    }
    if (order.getOrderDate() == null) {
      throw new IllegalArgumentException("La fecha del pedido es obligatoria");
    }
    if (order.getTotal() == null || order.getTotal().signum() < 0) {
      throw new IllegalArgumentException("El total no puede ser nulo ni negativo");
    }

    repo.create(order, lines);
  }

  // =========================================================
  // PUT FECHA DE PEDIDO
  // =========================================================
  public boolean updateOrderDate(UUID orderId, Instant newDate) {
    if (newDate == null) {
      throw new IllegalArgumentException("La nueva fecha no puede ser null");
    }
    return repo.updateOrderDate(orderId, newDate);
  }

  // =========================================================
  // DELETE ORDER
  // =========================================================
  public boolean delete(UUID orderId) {
    return repo.deleteById(orderId);
  }
}
