package com.example.demo.Repository;

import com.example.demo.Model.Product;

import java.util.List;

public interface ProductRepositoryCustom {
    List<Product> findProductByRequest(String productName, Long categoryID, Long supplierID, Long minPrice, Long maxPrice);
}
