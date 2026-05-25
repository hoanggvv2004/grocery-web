package com.example.demo.Model;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "CartDetail")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class CartDetail {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "cartDetailID")
    private Long cartDetailID;

    @ManyToOne
    @JoinColumn(name = "cartID", nullable = false)
    private Cart cart;

    @ManyToOne
    @JoinColumn(name = "productID", nullable = false)
    private Product product;

    @Column(name = "quantity", nullable = false)
    private Long quantity;

    @Column(name = "unitPrice", nullable = false)
    private Long unitPrice;

    @Column(name = "totalPrice", nullable = false)
    private Long totalPrice;
}
