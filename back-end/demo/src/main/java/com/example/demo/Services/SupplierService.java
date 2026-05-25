package com.example.demo.Services;

import com.example.demo.Model.Supplier;
import com.example.demo.Repository.SupplierRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class SupplierService {

    @Autowired
    private SupplierRepository supplierRepository;

    public List<Supplier> getAllSuppliers() {
        return supplierRepository.findAll();
    }

    public Optional<Supplier> getSupplierById(Long id) {
        return supplierRepository.findById(id);
    }

    public Supplier saveSupplier(Supplier supplier) {
        return supplierRepository.save(supplier);
    }

    public Supplier findSupplierByName(String supplierName) {
        return supplierRepository.findBySupplierName(supplierName);
    }

    public void deleteSupplier(Long id) {
        supplierRepository.deleteById(id);
    }
}
