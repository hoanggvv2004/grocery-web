package com.example.demo.Repository;

import com.example.demo.Model.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@Transactional
public class UserRepositoryImpl implements UserRepositoryCustom {

    @PersistenceContext
    private EntityManager entityManager;

    @SuppressWarnings("unchecked")
    @Override
    public List<User> findUserByRequest(String username, String fullname, String phone, String email, String role) {
        StringBuilder sql = new StringBuilder("SELECT * FROM `user` u");
        StringBuilder where = new StringBuilder(" WHERE 1=1 ");

        if (username != null && !username.isEmpty()) {
            where.append(" AND u.username LIKE :username");
        }
        if (fullname != null && !fullname.isEmpty()) {
            where.append(" AND u.fullname LIKE :fullname");
        }
        if (phone != null && !phone.isEmpty()) {
            where.append(" AND u.phone LIKE :phone");
        }
        if (email != null && !email.isEmpty()) {
            where.append(" AND u.email LIKE :email");
        }
        if (role != null && !role.isEmpty()) {
            where.append(" AND u.role = :role");
        }

        sql.append(where);

        Query query = entityManager.createNativeQuery(sql.toString(), User.class);

        if (username != null && !username.isEmpty()) {
            query.setParameter("username", "%" + username + "%");
        }
        if (fullname != null && !fullname.isEmpty()) {
            query.setParameter("fullname", "%" + fullname + "%");
        }
        if (phone != null && !phone.isEmpty()) {
            query.setParameter("phone", "%" + phone + "%");
        }
        if (email != null && !email.isEmpty()) {
            query.setParameter("email", "%" + email + "%");
        }
        if (role != null && !role.isEmpty()) {
            query.setParameter("role", role);
        }

        return query.getResultList();
    }
}

