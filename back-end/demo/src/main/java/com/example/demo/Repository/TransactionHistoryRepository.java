package com.example.demo.Repository;

import com.example.demo.Model.TransactionHistory;
import com.example.demo.Model.OrderEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TransactionHistoryRepository extends JpaRepository<TransactionHistory, Long> {

    // Lấy danh sách lịch sử giao dịch theo đơn hàng
    List<TransactionHistory> findByOrder(OrderEntity order);
}
