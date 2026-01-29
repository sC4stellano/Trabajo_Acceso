package com.tienda.api.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

import org.springframework.stereotype.Service;

import com.tienda.api.repository.ProductRepository;
import com.tienda.api.repository.ProductRepository.Product;

@Service
public class ProductService {

  private final ProductRepository repo;

  public ProductService(ProductRepository repo) {
    this.repo = repo;
  }

  public List<Product> getAll() {
    return repo.findAll();
  }

  public Product getById(UUID id) {
    return repo.findById(id);
  }

  public List<Product> getByCategory(String category) {
    return repo.findByCategory(category);
  }

  public List<Product> getByCategoryOrderByPrice(String category) {
    return repo.findByCategoryOrderByPrice(category);
  }

  public void create(Product p) {
    // aquí podrías validar: id != null, category no vacía, price >= 0, etc.
    repo.create(p);
  }

  public boolean updatePrice(UUID id, BigDecimal newPrice) {
    if (newPrice == null || newPrice.compareTo(BigDecimal.ZERO) < 0) {
      throw new IllegalArgumentException("El precio no puede ser nulo ni negativo.");
    }
    return repo.updatePrice(id, newPrice);
  }

  public boolean delete(UUID id) {
    return repo.deleteById(id);
  }
}
