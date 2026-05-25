package com.example.demo.DTO;

import lombok.AllArgsConstructor;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@AllArgsConstructor
public class ProductReviewDTO {
    private Long reviewID;
    private String reviewerName;
    private String reviewText;
    private LocalDateTime reviewDate;
}
