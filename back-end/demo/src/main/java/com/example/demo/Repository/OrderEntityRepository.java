package com.example.demo.Repository;

import com.example.demo.Model.OrderEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface OrderEntityRepository extends JpaRepository<OrderEntity, Long> {

    // Tìm đơn hàng theo ID khách hàng
    List<OrderEntity> findByCustomer_CustomerID(Long customerID);
    @Query("SELECT o FROM OrderEntity o LEFT JOIN FETCH o.orderDetails WHERE o.orderID = :id")
    Optional<OrderEntity> findByIdWithDetails(@Param("id") Long id);

}