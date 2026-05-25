package com.example.demo.DTO;

import com.example.demo.Model.Customer;

public class CustomerDTO {
    private Long customerID;
    private Long userID;

    public CustomerDTO(Customer customer) {
        this.customerID = customer.getCustomerID();
        this.userID = customer.getUser() != null ? customer.getUser().getUserID() : null;
    }

    public Long getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Long customerID) {
        this.customerID = customerID;
    }

    public Long getUserID() {
        return userID;
    }

    public void setUserID(Long userID) {
        this.userID = userID;
    }
}
