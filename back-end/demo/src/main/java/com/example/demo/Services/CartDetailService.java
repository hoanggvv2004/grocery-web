package com.example.demo.Services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.Model.CartDetail;
import com.example.demo.Repository.CartDetailRepository;
import java.util.Optional;

@Service
public class CartDetailService {

    @Autowired
    private CartDetailRepository cartDetailRepository;

    // Lưu CartDetail vào DB
    public CartDetail saveCartDetail(CartDetail cartDetail) {
        return cartDetailRepository.save(cartDetail);
    }

    // Cập nhật số lượng của CartDetail
    public CartDetail updateCartDetailById(Long cartDetailId, Long newQuantity) {
        Optional<CartDetail> cartDetailOptional = cartDetailRepository.findById(cartDetailId);
        if (cartDetailOptional.isPresent()) {
            CartDetail cartDetail = cartDetailOptional.get();
            cartDetail.setQuantity(newQuantity);
            cartDetail.setTotalPrice(cartDetail.getUnitPrice() * newQuantity);
            return cartDetailRepository.save(cartDetail);
        }
        throw new RuntimeException("CartDetail not found");
    }

    // Tìm CartDetail theo ID
    public CartDetail findById(Long id) {
        Optional<CartDetail> cartDetailOptional = cartDetailRepository.findById(id);
        return cartDetailOptional.orElseThrow(() -> new RuntimeException("CartDetail not found"));
    }
}
