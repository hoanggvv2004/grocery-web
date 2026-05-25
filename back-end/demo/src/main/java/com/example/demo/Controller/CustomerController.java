package com.example.demo.Controller;

import com.example.demo.Model.Customer;
import com.example.demo.Services.CustomerService;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/customers")
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    // Lấy danh sách tất cả khách hàng
    @GetMapping("/all")
    public ResponseEntity<List<Customer>> getAllCustomers() {
        return ResponseEntity.ok(customerService.getAllCustomer());
    }

    // Tìm kiếm khách hàng theo tên
    @GetMapping("/search")
    public ResponseEntity<List<Customer>> searchCustomers(@RequestParam("keyword") String keyword) {
        return ResponseEntity.ok(customerService.getCustomerByName(keyword));
    }

    // Lấy thông tin khách hàng theo customerID
    @GetMapping("/{id}")
    public ResponseEntity<Customer> getCustomerById(@PathVariable Long id) {
        Customer customer = customerService.getCustomerById(id);
        if (customer != null) {
            return ResponseEntity.ok(customer);
        }
        return ResponseEntity.notFound().build();
    }

    // Lấy thông tin khách hàng theo userID (sử dụng session)
    @GetMapping("/by-user")
    public ResponseEntity<Customer> getCustomerByUserId(HttpSession session) {
        Object sessionUser = session.getAttribute("user");
        if (sessionUser == null) {
            return ResponseEntity.status(401).build(); // Unauthorized
        }
        Long userId = ((com.example.demo.Model.User) sessionUser).getUserID();
        Customer customer = customerService.getCustomerByUserId(userId);
        if (customer != null) {
            return ResponseEntity.ok(customer);
        }
        return ResponseEntity.notFound().build();
    }

    // Tạo hoặc cập nhật khách hàng
    @PostMapping("/save")
    public ResponseEntity<Customer> saveCustomer(@RequestBody Customer customer) {
        Customer savedCustomer = customerService.saveCustomer(customer);
        return ResponseEntity.ok(savedCustomer);
    }

    // Xóa khách hàng theo ID
    @DeleteMapping("/delete/{id}")
    public ResponseEntity<Map<String, String>> deleteCustomer(@PathVariable Long id) {
        customerService.deleteCustomer(id);
        Map<String, String> response = new HashMap<>();
        response.put("message", "Xóa khách hàng thành công!");
        return ResponseEntity.ok(response);
    }
}
