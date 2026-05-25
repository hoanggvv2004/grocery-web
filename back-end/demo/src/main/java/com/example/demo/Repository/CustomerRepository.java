package com.example.demo.Repository;

import com.example.demo.Model.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CustomerRepository extends JpaRepository<Customer, Long> {

    // Tìm kiếm khách hàng theo tên (từ trường FullName trong User)
    List<Customer> findByUser_FullnameContaining(String keyword);

    // Tìm theo ID
    Customer findByCustomerID(Long id);

    // Tìm theo User ID
    Customer findByUser_UserID(Long userId);
}
