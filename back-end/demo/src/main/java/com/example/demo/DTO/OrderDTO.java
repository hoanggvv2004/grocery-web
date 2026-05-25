package com.example.demo.DTO;

import com.example.demo.Model.Customer;
import com.example.demo.Model.Employee;
import com.example.demo.Model.OrderDetail;
import com.example.demo.Model.OrderEntity;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

public class OrderDTO {
    private Long orderID;
    private Long customerID;
    private CustomerDTO customer;
    private Employee employee;
    private LocalDateTime orderDate;
    private String shippingAddress;
    private String orderStatus;
    private Double totalAmount;
    private List<OrderDetailDTO> orderDetails;

    public OrderDTO(OrderEntity order) {
        this.orderID = order.getOrderID();
        this.customerID = order.getCustomer() != null ? order.getCustomer().getCustomerID() : null;
        this.customer = order.getCustomer() != null ? new CustomerDTO(order.getCustomer()) : null;
        this.employee = order.getEmployee();
        this.orderDate = order.getOrderDate();
        this.shippingAddress = order.getShippingAddress();
        this.orderStatus = order.getOrderStatus();
        this.orderDetails = order.getOrderDetails() != null
            ? order.getOrderDetails().stream().map(OrderDetailDTO::new).collect(Collectors.toList())
            : null;
        this.totalAmount = order.getOrderDetails() != null
            ? order.getOrderDetails().stream().mapToDouble(OrderDetail::getTotalPrice).sum()
            : 0.0;
    }

    public Long getOrderID() {
        return orderID;
    }

    public void setOrderID(Long orderID) {
        this.orderID = orderID;
    }

    public Long getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Long customerID) {
        this.customerID = customerID;
    }

    public CustomerDTO getCustomer() {
        return customer;
    }

    public void setCustomer(CustomerDTO customer) {
        this.customer = customer;
    }

    public Employee getEmployee() {
        return employee;
    }

    public void setEmployee(Employee employee) {
        this.employee = employee;
    }

    public LocalDateTime getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(LocalDateTime orderDate) {
        this.orderDate = orderDate;
    }

    public String getShippingAddress() {
        return shippingAddress;
    }

    public void setShippingAddress(String shippingAddress) {
        this.shippingAddress = shippingAddress;
    }

    public String getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(String orderStatus) {
        this.orderStatus = orderStatus;
    }

    public Double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(Double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public List<OrderDetailDTO> getOrderDetails() {
        return orderDetails;
    }

    public void setOrderDetails(List<OrderDetailDTO> orderDetails) {
        this.orderDetails = orderDetails;
    }
}
