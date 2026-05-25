package com.example.demo.Controller;

import com.example.demo.Model.Payment;
import com.example.demo.Services.OrderEntityService;
import com.example.demo.Services.PaymentService;
import com.example.demo.DTO.PaymentDTO;
import com.example.demo.Model.OrderDetail;
import com.example.demo.Model.OrderEntity;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/payments")
public class PaymentController {

    @Autowired
    private PaymentService paymentService;

    @Autowired
    private OrderEntityService orderService;

    @PostMapping("/create-from-order/{orderId}")
        public ResponseEntity<Map<String, String>> createPaymentFromOrder(@PathVariable Long orderId,
                                                                        @RequestBody Map<String, String> payload) {
            OrderEntity order = orderService.findById(orderId);
            if (order == null) {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(Map.of("message", "Không tìm thấy đơn hàng"));
            }

            // Lấy thông tin từ request
            String method = payload.getOrDefault("paymentMethod", "Tiền mặt");
            String status = payload.getOrDefault("status", "Chờ xử lý");

            // Tính tổng tiền từ các chi tiết đơn hàng
            double totalAmount = order.getOrderDetails().stream()
                                    .mapToDouble(OrderDetail::getTotalPrice)
                                    .sum();

            Payment payment = new Payment();
            payment.setOrder(order);
            payment.setPaymentDate(java.time.LocalDateTime.now());
            payment.setAmount(totalAmount);
            payment.setPaymentMethod(method);
            payment.setStatus(status);

            paymentService.save(payment);

            return ResponseEntity.ok(Map.of("message", "Tạo hóa đơn thanh toán thành công"));
        }

    @GetMapping("/list")
    public List<PaymentDTO> getAllPayments() {
        return paymentService.getAllPayments();
    }

    @GetMapping("/{paymentId}")
    public ResponseEntity<Payment> getPaymentById(@PathVariable Long paymentId) {
        Payment payment = paymentService.findById(paymentId);
        return ResponseEntity.ok(payment);
    }
    @DeleteMapping("/{paymentId}")
    public ResponseEntity<Map<String, String>> deletePayment(@PathVariable Long paymentId) {
        boolean deleted = paymentService.deleteById(paymentId);
        if (deleted) {
            return ResponseEntity.ok(Map.of("message", "Xóa thanh toán thành công"));
        } else {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Map.of("message", "Không tìm thấy thanh toán"));
        }
    }
    @GetMapping("/unpaid")
    public ResponseEntity<List<Payment>> getUnpaidPayments() {
        List<Payment> unpaidPayments = paymentService.findByStatus("Chưa Thanh Toán");
        return ResponseEntity.ok(unpaidPayments);
    }


}

