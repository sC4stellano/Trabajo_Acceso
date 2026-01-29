package com.tienda.api.service;

import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Service;

import com.tienda.api.repository.CustomerRepository;
import com.tienda.api.repository.CustomerRepository.Customer;

@Service
public class CustomerService {

  private final CustomerRepository repo;

  public CustomerService(CustomerRepository repo) {
    this.repo = repo;
  }

  public List<Customer> getAll() {
    return repo.findAll();
  }

  public Customer getById(UUID id) {
    return repo.findById(id);
  }

  public void create(Customer c) {
    repo.create(c);
  }

  public boolean updateName(UUID id, String newName) {
    if (newName == null || newName.trim().isEmpty()) {
      throw new IllegalArgumentException("El nombre no puede ser nulo ni vacío.");
    }
    return repo.updateName(id, newName.trim());
  }

  public boolean delete(UUID id) {
    return repo.deleteById(id);
  }
}
