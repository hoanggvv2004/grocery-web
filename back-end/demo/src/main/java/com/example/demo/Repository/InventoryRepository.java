package com.example.demo.Repository;

import com.example.demo.Model.Inventory;
import com.example.demo.Model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface InventoryRepository extends JpaRepository<Inventory, Long> {

    // Tìm thông tin tồn kho theo sản phẩm
    Inventory findByProduct(Product product);

    // Kiểm tra xem sản phẩm đã có tồn kho chưa
    boolean existsByProduct(Product product);
}
