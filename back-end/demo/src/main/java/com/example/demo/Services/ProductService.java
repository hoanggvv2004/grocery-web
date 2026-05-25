package com.example.demo.Services;

import com.example.demo.Model.Product;
import com.example.demo.Repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    @Autowired
    private ProductRepository productRepository;

    // Lấy danh sách tất cả sản phẩm
    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    // Lấy danh sách sản phẩm có phân trang
    public Page<Product> getAllProductsPaged(Pageable pageable) {
        return productRepository.findAll(pageable);
    }

    // Lấy sản phẩm theo ID
    public Product getProductById(Long id) {
        return productRepository.findById(id).orElse(null);
    }

    // Tìm sản phẩm theo tên
    public List<Product> getProductByName(String keyword) {
        return productRepository.findByProductNameContaining(keyword);
    }

    // Thêm hoặc cập nhật sản phẩm
    public Product saveProduct(Product product) {
        return productRepository.save(product);
    }

    // Tìm kiếm nâng cao theo nhiều tiêu chí
    public List<Product> searchProducts(String productName, Long categoryID, Long supplierID, Long minPrice, Long maxPrice) {
        return productRepository.findProductByRequest(productName, categoryID, supplierID, minPrice, maxPrice);
    }

    // Xóa sản phẩm theo ID
    public void deleteProductById(Long id) {
        productRepository.deleteById(id);
    }

    // Lấy sản phẩm theo danh mục
    public List<Product> getProductsByCategoryId(Long categoryId) {
        return productRepository.findProductByRequest(null, categoryId, null, null, null);
    }

    // Lấy sản phẩm theo danh mục có phân trang
    public Page<Product> getProductsByCategoryPaged(Long categoryId, Pageable pageable) {
        return productRepository.findAllByCategory_CategoryID(categoryId, pageable);
    }
}
