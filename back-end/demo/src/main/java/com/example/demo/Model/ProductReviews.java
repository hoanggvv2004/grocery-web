package com.example.demo.Model;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "ProductReviews")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ProductReviews {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "reviewID")
    private Long reviewID;

    @ManyToOne
    @JoinColumn(name = "customerID")
    private Customer customer;

    @ManyToOne
    @JoinColumn(name = "productID")
    private Product product;

    @Column(name = "reviewText")
    private String reviewText;

    @Column(name = "reviewDate")
    private LocalDateTime reviewDate;
}
