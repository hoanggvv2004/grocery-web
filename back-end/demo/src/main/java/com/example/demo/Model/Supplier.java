package com.example.demo.Model;

import jakarta.persistence.*;
import lombok.*;
import java.util.List;
import com.fasterxml.jackson.annotation.JsonIgnore; 

@Entity
@Table(name = "Supplier")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Supplier {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "supplierID")
    private Long supplierID;

    @Column(name = "supplierName")
    private String supplierName;

    @Column(name = "supplierPhone")
    private String supplierPhone;

    @Column(name = "supplierEmail")
    private String supplierEmail;

    @Column(name = "supplierAddress")
    private String supplierAddress;

    @OneToMany(mappedBy = "supplier")
    @JsonIgnore
    private List<Product> products;
}
