package com.example.demo.Model;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "CustomerReviews")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class CustomerReviews {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "reviewID")
    private Long reviewID;

    @ManyToOne
    @JoinColumn(name = "customerID")
    private Customer customer;

    @Column(name = "comment")
    private String comment;

    @Column(name = "reviewDate")
    private LocalDateTime reviewDate;
}

