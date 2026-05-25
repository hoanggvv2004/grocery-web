package com.example.demo.Repository;

import com.example.demo.Model.OrderDetail;
import com.example.demo.Model.OrderEntity;
import com.example.demo.Model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface OrderDetailRepository extends JpaRepository<OrderDetail, Long> {

    // Lấy tất cả chi tiết đơn hàng theo đơn hàng
    List<OrderDetail> findByOrder(OrderEntity order);

    // Lấy tất cả chi tiết đơn hàng của một sản phẩm cụ thể
    List<OrderDetail> findByProduct(Product product);
}
