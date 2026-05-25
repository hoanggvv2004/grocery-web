package com.example.demo.Repository;

import com.example.demo.Model.ProductReviews;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductReviewsRepository extends JpaRepository<ProductReviews, Long> {
    List<ProductReviews> findByProduct_ProductID(Long productId);
    void deleteByReviewID(Long reviewID);

}
