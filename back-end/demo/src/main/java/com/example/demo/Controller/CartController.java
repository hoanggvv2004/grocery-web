package com.example.demo.Controller;

import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.Model.Cart;
import com.example.demo.Model.CartDetail;
import com.example.demo.Model.Customer;
import com.example.demo.Model.Product;
import com.example.demo.Model.User;
import com.example.demo.Repository.CartRepository;
import com.example.demo.Services.CartDetailService;
import com.example.demo.Services.CartService;
import com.example.demo.Services.CustomerService;
import com.example.demo.Services.ProductService;

import jakarta.servlet.http.HttpSession;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@RestController
@RequestMapping("/api/cart")
public class CartController {
    @Autowired
    private CartService cartService;

    @Autowired
    private CustomerService customerService;

    @Autowired
    private ProductService productService;

    @Autowired
    private CartDetailService cartDetailService;

    @Autowired
    private CartRepository cartRepository;

    // Thêm sản phẩm vào giỏ hàng
    @PostMapping("/add/{productId}")
    public ResponseEntity<Map<String, String>> addProductToCart(
            @PathVariable Long productId,
            @RequestParam(required = false, defaultValue = "1") Long quantity,
            HttpSession session) {
        try {
            User tmp = (User) session.getAttribute("user");
            if (tmp == null) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
            }

            Customer customer = customerService.getCustomerByUserId(tmp.getUserID());
            Cart cart = cartService.getCartByCustomerId(customer.getCustomerID());
            if (cart == null) {
                cart = new Cart();
                cart.setCustomer(customer);
                cart.setCartDetails(new ArrayList<>());
                cart = cartRepository.save(cart);
            }

            Product product = productService.getProductById(productId);
            if (product == null) {
                Map<String, String> response = new HashMap<>();
                response.put("message", "Không tìm thấy sản phẩm!");
                return ResponseEntity.badRequest().body(response);
            }

            if (product.getStock() < 1) {
                Map<String, String> response = new HashMap<>();
                response.put("message", "Sản phẩm đã hết hàng!");
                return ResponseEntity.badRequest().body(response);
            }

            if (product.getStock() < quantity) {
                Map<String, String> response = new HashMap<>();
                response.put("message", "Số lượng vượt quá số lượng trong kho!");
                return ResponseEntity.badRequest().body(response);
            }

            // Kiểm tra sản phẩm đã có trong giỏ hàng chưa
            for (CartDetail detail : cart.getCartDetails()) {
                if (detail.getProduct().getProductID().equals(productId)) {
                    Map<String, String> response = new HashMap<>();
                    response.put("message", "Sản phẩm đã có trong giỏ hàng!");
                    return ResponseEntity.badRequest().body(response);
                }
            }

            CartDetail cartDetail = new CartDetail();
            cartDetail.setProduct(product);
            cartDetail.setQuantity(quantity);
            cartDetail.setCart(cart);
            cartDetail.setUnitPrice(product.getPrice());
            cartDetail.setTotalPrice(product.getPrice() * quantity);

            cart.getCartDetails().add(cartDetail);
            cartRepository.save(cart);

            Map<String, String> response = new HashMap<>();
            response.put("message", "Thêm vào giỏ hàng thành công!");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> response = new HashMap<>();
            response.put("message", "Có lỗi xảy ra: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }

    // Lấy danh sách sản phẩm trong giỏ hàng
    @GetMapping("/list")
    public ResponseEntity<List<CartDetail>> getCartDetails(HttpSession session) {
        try {
            User tmp = (User) session.getAttribute("user");
            if (tmp == null) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(null);
            }

            Customer customer = customerService.getCustomerByUserId(tmp.getUserID());
            if (customer == null) {
                return ResponseEntity.ok(new ArrayList<>());
            }

            Cart cart = cartService.getCartByCustomerId(customer.getCustomerID());
            if (cart == null) {
                return ResponseEntity.ok(new ArrayList<>());
            }
            
            List<CartDetail> cartDetails = cart.getCartDetails();
            if (cartDetails == null) {
                cartDetails = new ArrayList<>();
            }
            
            return ResponseEntity.ok(cartDetails);
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(null);
        }
    }

    // Xóa một sản phẩm khỏi giỏ hàng
    @PostMapping("/remove/{cartDetailId}")
    public String removeCartDetail(@PathVariable Long cartDetailId, HttpSession session) {
        User tmp = (User) session.getAttribute("user");
        Customer customer = customerService.getCustomerByUserId(tmp.getUserID());
        Cart cart = cartService.getCartByCustomerId(customer.getCustomerID());
        cartService.removeCartDetailById(cart, cartDetailId);
        return "";
    }

    // Cập nhật số lượng sản phẩm trong giỏ hàng
    @PostMapping("/update/{cartDetailId}")
    public ResponseEntity<Map<String, String>> updateCartDetail(
            @PathVariable Long cartDetailId, 
            @RequestBody Map<String, Object> request) {
        try {
            Long newQuantity = Long.parseLong(request.get("newQuantity").toString());
            
            if (newQuantity < 1) {
                Map<String, String> response = new HashMap<>();
                response.put("message", "Số lượng không thể nhỏ hơn 1");
                return ResponseEntity.badRequest().body(response);
            }

            CartDetail cartDetail = cartDetailService.findById(cartDetailId);
            if (cartDetail == null) {
                Map<String, String> response = new HashMap<>();
                response.put("message", "Không tìm thấy sản phẩm trong giỏ hàng");
                return ResponseEntity.badRequest().body(response);
            }

            Product product = cartDetail.getProduct();
            if (product.getStock() < newQuantity) {
                Map<String, String> response = new HashMap<>();
                response.put("message", "Số lượng sản phẩm trong kho không đủ");
                return ResponseEntity.badRequest().body(response);
            }

            cartDetailService.updateCartDetailById(cartDetailId, newQuantity);

            Map<String, String> response = new HashMap<>();
            response.put("message", "Cập nhật số lượng thành công");
            return ResponseEntity.ok(response);
        } catch (NumberFormatException e) {
            Map<String, String> response = new HashMap<>();
            response.put("message", "Số lượng không hợp lệ");
            return ResponseEntity.badRequest().body(response);
        }
    }
}
