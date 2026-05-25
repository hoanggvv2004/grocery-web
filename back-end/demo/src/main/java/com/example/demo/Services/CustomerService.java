package com.example.demo.Services;

import com.example.demo.Model.Customer;
import com.example.demo.Repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CustomerService {

    @Autowired
    private CustomerRepository customerRepository;

    // Lấy danh sách tất cả khách hàng
    public List<Customer> getAllCustomer() {
        return customerRepository.findAll();
    }

    // Tìm kiếm khách hàng theo tên người dùng
    public List<Customer> getCustomerByName(String keyword) {
        return customerRepository.findByUser_FullnameContaining(keyword);
    }

    // Thêm hoặc cập nhật khách hàng
    public Customer saveCustomer(Customer customer) {
        return customerRepository.save(customer);
    }

    // Xóa khách hàng theo ID
    public void deleteCustomer(Long id) {
        customerRepository.deleteById(id);
    }

    // Tìm khách hàng theo ID
    public Customer getCustomerById(Long id) {
        return customerRepository.findByCustomerID(id);
    }

    // Tìm khách hàng theo User ID (dùng cho session đăng nhập)
    public Customer getCustomerByUserId(Long userId) {
        return customerRepository.findByUser_UserID(userId);
    }
}
