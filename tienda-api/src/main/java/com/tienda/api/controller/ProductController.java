package com.tienda.api.controller;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.tienda.api.repository.ProductRepository.Product;
import com.tienda.api.service.ProductService;

@RestController
@RequestMapping("/productos")
public class ProductController {

  private final ProductService service;

  public ProductController(ProductService service) {
    this.service = service;
  }

  // =========================================================
  // GET ALL
  // GET /productos
  // =========================================================
  @GetMapping
  public ResponseEntity<List<Product>> getAll() {
    return ResponseEntity.ok(service.getAll());
  }

  // =========================================================
  // GET BY ID
  // GET /productos/{id}
  // =========================================================
  @GetMapping("/{id}")
  public ResponseEntity<Product> getById(@PathVariable UUID id) {
    Product p = service.getById(id);
    if (p == null) return ResponseEntity.notFound().build();
    return ResponseEntity.ok(p);
  }

  // =========================================================
  // GET BY CATEGORY
  // GET /productos/categoria/{category}
  // =========================================================
  @GetMapping("/categoria/{category}")
  public ResponseEntity<List<Product>> getByCategory(@PathVariable String category) {
    return ResponseEntity.ok(service.getByCategory(category));
  }

  // =========================================================
  // GET BY CATEGORY ORDERED BY PRICE
  // GET /productos/categoria/{category}/precio
  // =========================================================
  @GetMapping("/categoria/{category}/precio")
  public ResponseEntity<List<Product>> getByCategoryOrderByPrice(@PathVariable String category) {
    return ResponseEntity.ok(service.getByCategoryOrderByPrice(category));
  }

  // =========================================================
  // POST PRODUCT
  // POST /productos
  // body: { "id": "...", "name": "...", "category": "...", "price": 12.34 }
  // =========================================================
  @PostMapping
  public ResponseEntity<Void> create(@RequestBody Product p) {
    if (p == null || p.getId() == null) {
      return ResponseEntity.badRequest().build();
    }
    service.create(p);
    return ResponseEntity.status(HttpStatus.CREATED).build();
  }

  // =========================================================
  // PUT PRICE ONLY
  // PUT /productos/{id}/precio
  // body: { "price": 12.34 }
  // =========================================================
  @PutMapping("/{id}/precio")
  public ResponseEntity<Void> updatePrice(@PathVariable UUID id, @RequestBody UpdatePriceRequest body) {
    if (body == null || body.price == null) {
      return ResponseEntity.badRequest().build();
    }

    boolean updated;
    try {
      updated = service.updatePrice(id, body.price);
    } catch (IllegalArgumentException e) {
      return ResponseEntity.badRequest().build();
    }

    if (!updated) return ResponseEntity.notFound().build();
    return ResponseEntity.noContent().build();
  }

  // =========================================================
  // DELETE PRODUCT
  // DELETE /productos/{id}
  // =========================================================
  @DeleteMapping("/{id}")
  public ResponseEntity<Void> delete(@PathVariable UUID id) {
    boolean deleted = service.delete(id);
    if (!deleted) return ResponseEntity.notFound().build();
    return ResponseEntity.noContent().build();
  }

  // DTO para el PUT de precio
  public static class UpdatePriceRequest {
    public BigDecimal price;
  }
}
