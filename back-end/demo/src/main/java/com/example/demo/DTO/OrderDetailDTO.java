package com.example.demo.DTO;

import com.example.demo.Model.OrderDetail;

public class OrderDetailDTO {
    private Long productId;
    private String productName;
    private int quantity;
    private double unitPrice;
    private double totalPrice;

    public OrderDetailDTO(OrderDetail detail) {
        this.productId = detail.getProduct() != null ? detail.getProduct().getProductID() : null;
        this.productName = detail.getProduct() != null ? detail.getProduct().getProductName() : null;
        this.quantity = detail.getQuantity();
        this.unitPrice = detail.getUnitPrice();
        this.totalPrice = detail.getTotalPrice();
    }

    public Long getProductId() {
        return productId;
    }

    public void setProductId(Long productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(double unitPrice) {
        this.unitPrice = unitPrice;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
}