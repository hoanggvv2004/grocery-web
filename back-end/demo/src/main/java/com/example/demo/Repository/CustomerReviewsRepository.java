package com.example.demo.Repository;

import com.example.demo.Model.CustomerReviews;
import com.example.demo.Model.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CustomerReviewsRepository extends JpaRepository<CustomerReviews, Long> {

    // Lấy danh sách đánh giá của một khách hàng
    List<CustomerReviews> findByCustomer(Customer customer);

    // Đếm số lượng đánh giá của một khách hàng
    long countByCustomer(Customer customer);
}
