package com.example.demo.Controller;

// import com.example.demo.Model.Category;
import com.example.demo.Model.Product;
// import com.example.demo.Model.Supplier;
import com.example.demo.Services.CategoryService;
import com.example.demo.Services.ProductService;
import com.example.demo.Services.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import java.util.HashMap;
import java.util.Map;

import java.nio.file.*;
import java.util.*;

@RestController
@RequestMapping("/api/product")
@CrossOrigin(origins = "*")
public class ProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private SupplierService supplierService;

    @GetMapping("/search")
    public ResponseEntity<List<Product>> searchProducts(
            @RequestParam(required = false) String productName,
            @RequestParam(required = false) Long categoryID,
            @RequestParam(required = false) Long supplierID,
            @RequestParam(required = false) Long minPrice,
            @RequestParam(required = false) Long maxPrice) {

        List<Product> products = productService.searchProducts(productName, categoryID, supplierID, minPrice, maxPrice);
        return ResponseEntity.ok(products);
    }
    @GetMapping("/all")
    public ResponseEntity<Map<String, Object>> getAllProducts(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int pageSize) {
        
        try {
            // Convert to 0-based page index
            Pageable paging = PageRequest.of(page - 1, pageSize);
            Page<Product> pageProducts = productService.getAllProductsPaged(paging);

            Map<String, Object> response = new HashMap<>();
            response.put("products", pageProducts.getContent());
            response.put("currentPage", page);
            response.put("totalItems", pageProducts.getTotalElements());
            response.put("totalPages", pageProducts.getTotalPages());

            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.internalServerError().build();
        }
    }


    @GetMapping("/{productId}")
    public ResponseEntity<Product> getProductById(@PathVariable Long productId) {
        Product product = productService.getProductById(productId);
        return ResponseEntity.ok(product);
    }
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

    @PostMapping(value = "/save", consumes = "multipart/form-data")
    public String saveProduct(@RequestParam Map<String, Object> formData,
                              @RequestParam("image") MultipartFile imageFile) {
        try {
            Product product = new Product();
            product.setProductName((String) formData.get("name"));
            product.setPrice(Long.parseLong(formData.get("price").toString()));
            product.setProductDescription((String) formData.get("description"));
            product.setStock(Long.parseLong(formData.get("stock").toString()));
            product.setPurchase(Long.parseLong(formData.get("purchase").toString()));

            Long categoryId = Long.parseLong(formData.get("categoryID").toString());
            Long supplierId = Long.parseLong(formData.get("supplierID").toString());

            product.setCategory(categoryService.getCategoryById(categoryId).orElse(null));
            product.setSupplier(supplierService.getSupplierById(supplierId).orElse(null));

            // Lưu ảnh sản phẩm
            if (!imageFile.isEmpty()) {
                String fileName = imageFile.getOriginalFilename();
                String uploadDir = "src/main/resources/static/uploads/product/";
                Path uploadPath = Paths.get(uploadDir);
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }
                Files.copy(imageFile.getInputStream(), uploadPath.resolve(fileName), StandardCopyOption.REPLACE_EXISTING);
                product.setUrl_img_product("/uploads/product/" + fileName);
            }

            productService.saveProduct(product);
            return "redirect:/admin/product/list?success";

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/admin/product/list?error";
        }
    }

    @PostMapping(value = "/update/{productId}", consumes = "multipart/form-data")
    public String updateProduct(@PathVariable Long productId,
                                @RequestParam Map<String, Object> formData,
                                @RequestParam("image") MultipartFile imageFile,
                                @RequestParam(value = "currentImageUrl", required = false) String currentImageUrl) throws Exception {
        Product product = productService.getProductById(productId);
        product.setProductName((String) formData.get("name"));
        product.setPrice(Long.parseLong(formData.get("price").toString()));
        product.setProductDescription((String) formData.get("description"));
        product.setStock(Long.parseLong(formData.get("stock").toString()));
        product.setPurchase(Long.parseLong(formData.get("purchase").toString()));

        Long categoryId = Long.parseLong(formData.get("categoryID").toString());
        Long supplierId = Long.parseLong(formData.get("supplierID").toString());

        product.setCategory(categoryService.getCategoryById(categoryId).orElse(null));
        product.setSupplier(supplierService.getSupplierById(supplierId).orElse(null));

        // Ảnh mới hoặc giữ ảnh cũ
        if (!imageFile.isEmpty()) {
            String fileName = imageFile.getOriginalFilename();
            String uploadDir = "src/main/resources/static/uploads/product/";
            Path uploadPath = Paths.get(uploadDir);
            if (!Files.exists(uploadPath)) {
                Files.createDirectories(uploadPath);
            }
            Files.copy(imageFile.getInputStream(), uploadPath.resolve(fileName), StandardCopyOption.REPLACE_EXISTING);
            product.setUrl_img_product("/uploads/product/" + fileName);
        } else if (currentImageUrl != null && !currentImageUrl.isEmpty()) {
            product.setUrl_img_product(currentImageUrl);
        }

        productService.saveProduct(product);
        return "redirect:/admin/product/list?updated";
    }

    @PostMapping("/delete/{id}")
    public ResponseEntity<Void> deleteProduct(@PathVariable Long id) {
        productService.deleteProductById(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/category/{categoryId}/paged")
    public Map<String, Object> getProductsByCategoryPaged(
            @PathVariable Long categoryId,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "12") int pageSize) {
        Pageable paging = PageRequest.of(page - 1, pageSize);
        Page<Product> pageProducts = productService.getProductsByCategoryPaged(categoryId, paging);

        Map<String, Object> response = new HashMap<>();
        response.put("products", pageProducts.getContent());
        response.put("currentPage", page);
        response.put("totalItems", pageProducts.getTotalElements());
        response.put("totalPages", pageProducts.getTotalPages());
        return response;
    }
}
