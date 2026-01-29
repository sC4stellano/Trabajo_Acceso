package com.tienda.api.controller;

import java.util.List;
import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.tienda.api.repository.CustomerRepository.Customer;
import com.tienda.api.service.CustomerService;

@RestController
@RequestMapping("/clientes")
public class CustomerController {

  private final CustomerService service;

  public CustomerController(CustomerService service) {
    this.service = service;
  }

  // =========================================================
  // GET ALL
  // GET /clientes
  // =========================================================
  @GetMapping
  public ResponseEntity<List<Customer>> getAll() {
    return ResponseEntity.ok(service.getAll());
  }

  // =========================================================
  // GET BY ID
  // GET /clientes/{id}
  // =========================================================
  @GetMapping("/{id}")
  public ResponseEntity<Customer> getById(@PathVariable UUID id) {
    Customer c = service.getById(id);
    if (c == null) return ResponseEntity.notFound().build();
    return ResponseEntity.ok(c);
  }

  // =========================================================
  // POST CUSTOMER
  // POST /clientes
  // body: { "id": "...", "name": "...", "email": "..." }
  // =========================================================
  @PostMapping
  public ResponseEntity<Void> create(@RequestBody Customer c) {
    if (c == null || c.getId() == null || c.getEmail() == null || c.getName() == null) {
      return ResponseEntity.badRequest().build();
    }
    service.create(c);
    return ResponseEntity.status(HttpStatus.CREATED).build();
  }

  // =========================================================
  // PUT NAME ONLY
  // PUT /clientes/{id}/nombre
  // body: { "name": "Nuevo nombre" }
  // =========================================================
  @PutMapping("/{id}/nombre")
  public ResponseEntity<Void> updateName(@PathVariable UUID id, @RequestBody UpdateNameRequest body) {
    if (body == null || body.name == null) {
      return ResponseEntity.badRequest().build();
    }

    boolean updated;
    try {
      updated = service.updateName(id, body.name);
    } catch (IllegalArgumentException e) {
      return ResponseEntity.badRequest().build();
    }

    if (!updated) return ResponseEntity.notFound().build();
    return ResponseEntity.noContent().build();
  }

  // =========================================================
  // DELETE CUSTOMER
  // DELETE /clientes/{id}
  // =========================================================
  @DeleteMapping("/{id}")
  public ResponseEntity<Void> delete(@PathVariable UUID id) {
    boolean deleted = service.delete(id);
    if (!deleted) return ResponseEntity.notFound().build();
    return ResponseEntity.noContent().build();
  }

  // DTO para el PUT de nombre
  public static class UpdateNameRequest {
    public String name;
  }
}
