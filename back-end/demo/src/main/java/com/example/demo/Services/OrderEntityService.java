package com.example.demo.Services;

//import com.example.demo.Model.OrderDetail;
import com.example.demo.Model.OrderEntity;
import com.example.demo.Model.OrderDetail;
import com.example.demo.Model.Product;
//import com.example.demo.Repository.OrderDetailRepository;
import com.example.demo.Repository.OrderEntityRepository;
import com.example.demo.Repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class OrderEntityService {

    @Autowired
    private OrderEntityRepository orderRepository;

    @Autowired
    private ProductRepository productRepository;

    // @Autowired
    // private OrderDetailRepository orderDetailRepository;

    @Transactional
    public OrderEntity saveOrder(OrderEntity order) {
        // Kiểm tra và cập nhật số lượng trong kho
        for (OrderDetail detail : order.getOrderDetails()) {
            Product product = detail.getProduct();
            Long currentStock = product.getStock();
            int orderQuantity = detail.getQuantity();
            
            if (currentStock < orderQuantity) {
                throw new RuntimeException("Sản phẩm " + product.getProductName() + " không đủ số lượng trong kho.");
            }
            
            // Cập nhật số lượng trong kho
            product.setStock(currentStock - orderQuantity);
            productRepository.save(product);
        }
        
        // Lưu đơn hàng
        return orderRepository.save(order);
    }

    // Tìm đơn hàng theo ID
    public OrderEntity findById(Long id) {
        Optional<OrderEntity> order = orderRepository.findById(id);
        return order.orElse(null);
    }

    // Tìm danh sách đơn hàng theo ID khách hàng
    public List<OrderEntity> getOrdersByCustomerId(Long customerId) {
        return orderRepository.findByCustomer_CustomerID(customerId);
    }

    // Lấy toàn bộ đơn hàng
    public List<OrderEntity> getAllOrders() {
        return orderRepository.findAll();
    }
    //Xem chi tiết đơn hàng
    public OrderEntity getOrderWithDetails(Long orderId) {
        return orderRepository.findByIdWithDetails(orderId).orElse(null);
    }

    //Xóa đơn hàng
    public boolean deleteOrder(Long id) {
        if (orderRepository.existsById(id)) {
            orderRepository.deleteById(id);
            return true;
        }
        return false;
    }

}
