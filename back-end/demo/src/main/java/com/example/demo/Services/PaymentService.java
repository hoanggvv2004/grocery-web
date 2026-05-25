package com.example.demo.Services;

import com.example.demo.DTO.PaymentDTO;
import com.example.demo.Model.Payment;
import com.example.demo.Repository.PaymentRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class PaymentService {

    @Autowired
    private PaymentRepository paymentRepository;

    public Payment save(Payment payment) {
        return paymentRepository.save(payment);
    }

    public List<PaymentDTO> getAllPayments() {
        return paymentRepository.findAll().stream()
            .map(payment -> new PaymentDTO(
                payment.getPaymentID(),
                payment.getPaymentDate(),
                payment.getAmount(),
                payment.getPaymentMethod(),
                payment.getStatus(),
                payment.getOrder() != null ? payment.getOrder().getOrderID() : null
            ))
            .collect(Collectors.toList());
    }
    public Payment findById(Long id) {
        return paymentRepository.findById(id).orElse(null);
    }
    public List<Payment> findByStatus(String status) {
        return paymentRepository.findByStatus(status);
    }

    public boolean deleteById(Long paymentId) {
        if (paymentRepository.existsById(paymentId)) {
            paymentRepository.deleteById(paymentId);
            return true;
        }
        return false;
    }
}

