package com.example.demo.Repository;

import com.example.demo.Model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long>, ProductRepositoryCustom {
    
    // Tìm kiếm sản phẩm theo tên
    List<Product> findByProductNameContaining(String keyword);

    Page<Product> findAllByCategory_CategoryID(Long categoryId, Pageable pageable);
}