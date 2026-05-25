package com.example.demo.Model;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Product")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "productID")
    private Long productID;

    @ManyToOne
    @JoinColumn(name = "categoryID")
    private Category category;

    @ManyToOne
    @JoinColumn(name = "supplierID")
    private Supplier supplier;

    @Column(name = "productName", length = 100)
    private String productName;

    @Column(name = "price")
    private Long price;

    @Column(name = "purchase")
    private Long purchase;

    @Column(name = "productDescription", length = 255)
    private String productDescription;

    @Column(name = "url_img_product", length = 500)
    private String url_img_product;

    @Column(name = "stock")
    private Long stock;
}
