package com.example.demo.Controller;

import com.example.demo.DTO.ProductReviewDTO;
import com.example.demo.Model.Customer;
import com.example.demo.Model.Product;
import com.example.demo.Model.ProductReviews;
import com.example.demo.Model.User;
import com.example.demo.Services.CustomerService;
import com.example.demo.Services.ProductReviewsService;
import com.example.demo.Services.ProductService;
// import com.example.demo.Services.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

@RestController
@RequestMapping("/api/reviews")
@CrossOrigin(origins = "*")
public class ProductReviewController {

    @Autowired
    private ProductReviewsService reviewService;

    @Autowired
    private ProductService productService;

    @Autowired
    private CustomerService customerService;

    // @Autowired
    // private UserService userService;

    @PostMapping("/{productId}")
    public ResponseEntity<String> addReview(@PathVariable Long productId,
                                            @RequestBody ProductReviews review,
                                            HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return ResponseEntity.status(401).body("Bạn chưa đăng nhập");

        Customer customer = customerService.getCustomerByUserId(user.getUserID());
        
        Product product = productService.getProductById(productId);
        if (product == null || customer == null) {
            return ResponseEntity.badRequest().body("Không tìm thấy sản phẩm hoặc khách hàng");
        }

        ProductReviews newReview = new ProductReviews();
        newReview.setProduct(product);
        newReview.setCustomer(customer);
        newReview.setReviewText(review.getReviewText());
        newReview.setReviewDate(LocalDateTime.now());

        reviewService.saveReview(newReview);
        return ResponseEntity.ok("Đánh giá đã được lưu");
    }

    @GetMapping("/product/{productId}")
    public ResponseEntity<List<ProductReviewDTO>> getReviewsByProductId(@PathVariable Long productId) {
        List<ProductReviewDTO> reviews = reviewService.getReviewsByProductId(productId);
        return ResponseEntity.ok(reviews);
    }
    @DeleteMapping("/{reviewId}")
    public ResponseEntity<String> deleteReview(@PathVariable Long reviewId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) return ResponseEntity.status(401).body("Bạn chưa đăng nhập");

        try {
            // Kiểm tra xem user có quyền xóa bình luận này không
            ProductReviews review = reviewService.getReviewById(reviewId);
            if (review == null) {
                return ResponseEntity.status(404).body("Không tìm thấy bình luận");
            }

            Customer customer = customerService.getCustomerByUserId(user.getUserID());
            if (customer == null || !review.getCustomer().getCustomerID().equals(customer.getCustomerID())) {
                return ResponseEntity.status(403).body("Bạn không có quyền xóa bình luận này");
            }

            reviewService.deleteReviewById(reviewId);
            return ResponseEntity.ok("Xóa bình luận thành công.");
        } catch (RuntimeException e) {
            return ResponseEntity.status(404).body(e.getMessage());
        }
    }
}
