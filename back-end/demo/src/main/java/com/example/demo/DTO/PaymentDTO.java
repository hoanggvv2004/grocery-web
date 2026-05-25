package com.example.demo.DTO;
import lombok.AllArgsConstructor;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@AllArgsConstructor
public class PaymentDTO {
    private Long paymentID;
    private LocalDateTime paymentDate;
    private Double amount;
    private String paymentMethod;
    private String status;
    private Long orderID;
}

