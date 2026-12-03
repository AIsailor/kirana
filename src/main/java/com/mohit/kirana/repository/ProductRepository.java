package com.mohit.kirana.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mohit.kirana.model.Product;

public interface ProductRepository extends JpaRepository<Product, Long> {
    List<Product> findByCategory(String category);
}
