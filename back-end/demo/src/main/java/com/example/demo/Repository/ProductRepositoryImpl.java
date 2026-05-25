package com.example.demo.Repository;

import com.example.demo.Model.Product;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class ProductRepositoryImpl implements ProductRepositoryCustom {

    @PersistenceContext
    private EntityManager entityManager;

    @SuppressWarnings("unchecked")
    @Override
    public List<Product> findProductByRequest(String productName, Long categoryID, Long supplierID, Long minPrice, Long maxPrice) {
        StringBuilder sql = new StringBuilder("SELECT p FROM Product p WHERE 1=1 ");

        if (productName != null && !productName.isEmpty()) {
            sql.append("AND p.productName LIKE :productName ");
        }
        if (categoryID != null) {
            sql.append("AND p.category.categoryID = :categoryID ");
        }
        if (supplierID != null) {
            sql.append("AND p.supplier.supplierID = :supplierID ");
        }
        if (minPrice != null) {
            sql.append("AND p.price >= :minPrice ");
        }
        if (maxPrice != null) {
            sql.append("AND p.price <= :maxPrice ");
        }

        Query query = entityManager.createQuery(sql.toString(), Product.class);

        if (productName != null && !productName.isEmpty()) {
            query.setParameter("productName", "%" + productName + "%");
        }
        if (categoryID != null) {
            query.setParameter("categoryID", categoryID);
        }
        if (supplierID != null) {
            query.setParameter("supplierID", supplierID);
        }
        if (minPrice != null) {
            query.setParameter("minPrice", minPrice);
        }
        if (maxPrice != null) {
            query.setParameter("maxPrice", maxPrice);
        }

        return query.getResultList();
    }
}

