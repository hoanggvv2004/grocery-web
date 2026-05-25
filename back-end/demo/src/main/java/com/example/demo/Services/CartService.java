package com.example.demo.Services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.Model.Cart;
import com.example.demo.Model.CartDetail;
import com.example.demo.Repository.CartDetailRepository;
import com.example.demo.Repository.CartRepository;
import java.util.Optional;

@Service
public class CartService {

    @Autowired
    private CartRepository cartRepository;

    @Autowired
    private CartDetailRepository cartDetailRepository;

    // Tìm Cart theo ID
    public Cart findById(Long id) {
        Optional<Cart> cart = cartRepository.findById(id);
        return cart.orElseThrow(() -> new RuntimeException("Cart not found"));
    }

    // Lấy Cart của Customer theo CustomerID
    public Cart getCartByCustomerId(Long customerId) {
        return cartRepository.findByCustomer_CustomerID(customerId);
    }

    // Lưu Cart vào DB
    public Cart saveCart(Cart cart) {
        return cartRepository.save(cart);
    }

    // Xóa CartDetail khỏi Cart
    public Cart removeCartDetailById(Cart cart, Long cartDetailId) {
        Optional<CartDetail> cartDetailOptional = cartDetailRepository.findById(cartDetailId);
        if (cartDetailOptional.isPresent()) {
            cart.getCartDetails().remove(cartDetailOptional.get());
            return cartRepository.save(cart);
        }
        throw new RuntimeException("CartDetail not found");
    }

    // Xóa tất cả CartDetail trong Cart
    public Cart deleteAllCartDetails(Cart cart) {
        cart.getCartDetails().clear();
        return cartRepository.save(cart);
    }

    // Thêm một sản phẩm vào giỏ hàng
    public Cart addProductToCart(Cart cart, CartDetail cartDetail) {
        cart.getCartDetails().add(cartDetail);
        return cartRepository.save(cart);
    }
}
