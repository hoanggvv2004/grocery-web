package com.example.demo.Repository;

import com.example.demo.Model.Payment;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface PaymentRepository extends JpaRepository<Payment, Long> {
    List<Payment> findByOrder_OrderID(Long orderID);
    List<Payment> findByStatus(String status);
}
