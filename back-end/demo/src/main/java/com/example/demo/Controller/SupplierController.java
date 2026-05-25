package com.example.demo.Controller;

import com.example.demo.Model.Supplier;
import com.example.demo.Services.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/suppliers")
@CrossOrigin(origins = "*")
public class SupplierController {

    @Autowired
    private SupplierService supplierService;

    @GetMapping
    public List<Supplier> getAllSuppliers() {
        return supplierService.getAllSuppliers();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Supplier> getSupplierById(@PathVariable Long id) {
        Optional<Supplier> supplier = supplierService.getSupplierById(id);
        return supplier.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping("/save")
    public ResponseEntity<Map<String, String>> saveSupplier(@RequestBody Supplier supplier) {
        Map<String, String> response = new HashMap<>();
        if (supplierService.findSupplierByName(supplier.getSupplierName()) != null) {
            response.put("message", "Nhà cung cấp đã tồn tại!");
            return ResponseEntity.badRequest().body(response);
        }
        supplierService.saveSupplier(supplier);
        response.put("message", "Thêm nhà cung cấp thành công");
        return ResponseEntity.ok(response);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteSupplier(@PathVariable Long id) {
        supplierService.deleteSupplier(id);
        return ResponseEntity.noContent().build();
    }
}
