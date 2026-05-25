package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import com.example.demo.Services.ProductService;
import com.example.demo.Model.Product;

@Controller
public class WebController {
    @Autowired
    private ProductService productService;

    @GetMapping("/chitietsanpham/{productId}")
    public String showProductDetail(@PathVariable Long productId, Model model) {
        try {
            Product product = productService.getProductById(productId);
            if (product == null) {
                return "redirect:/trangchu?error=product-not-found";
            }
            model.addAttribute("product", product);
            return "chitietsanpham";
        } catch (Exception e) {
            return "redirect:/trangchu?error=product-not-found";
        }
    }
} 