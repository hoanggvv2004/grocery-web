package com.example.demo.Services;

import com.example.demo.DTO.ProductReviewDTO;
import com.example.demo.Model.ProductReviews;
import com.example.demo.Repository.ProductReviewsRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class ProductReviewsService {

    @Autowired
    private ProductReviewsRepository productReviewsRepository;

    public ProductReviews saveReview(ProductReviews review) {
        return productReviewsRepository.save(review);
    }

    public List<ProductReviewDTO> getReviewsByProductId(Long productId) {
    List<ProductReviews> reviews = productReviewsRepository.findByProduct_ProductID(productId); // dùng method query hoặc filter thủ công
    return reviews.stream()
            .map(review -> new ProductReviewDTO(
                review.getReviewID(), 
                review.getCustomer().getUser().getFullname(),
                review.getReviewText(),
                review.getReviewDate()
            ))
            .collect(Collectors.toList());
    }

    public ProductReviews getReviewById(Long reviewId) {
        return productReviewsRepository.findById(reviewId).orElse(null);
    }

    public void deleteReviewById(Long reviewId) {
        if (!productReviewsRepository.existsById(reviewId)) {
            throw new RuntimeException("Review không tồn tại với ID: " + reviewId);
        }
        productReviewsRepository.deleteById(reviewId);
    }

}
