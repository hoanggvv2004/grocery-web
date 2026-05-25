package com.example.demo.Model;

import jakarta.persistence.*;
import lombok.*;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonManagedReference;

@Entity
@Table(name = "Customer")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Customer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "customerID")
    private Long customerID;

    @OneToOne
    @JoinColumn(name = "userid")
    private User user;

    @OneToMany(mappedBy = "customer")
    @JsonManagedReference
    private List<OrderEntity> orders;

    @OneToMany(mappedBy = "customer")
    @JsonIgnore
    private List<ProductReviews> productReviews;

    @OneToMany(mappedBy = "customer")
    private List<CustomerReviews> customerReviews;
}

