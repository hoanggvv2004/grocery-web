package com.example.demo.Repository;

import com.example.demo.Model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long>, UserRepositoryCustom{

    // Tìm kiếm theo username (trả về Optional để xử lý null an toàn)
    Optional<User> findByUsername(String username);

    // Tìm kiếm theo email
    Optional<User> findByEmail(String email);

    // Tìm kiếm theo số điện thoại
    Optional<User> findByPhone(String phone);

    // Kiểm tra username đã tồn tại chưa
    boolean existsByUsername(String username);

    // Kiểm tra email đã tồn tại chưa
    boolean existsByEmail(String email);

    // Kiểm tra số điện thoại đã tồn tại chưa
    boolean existsByPhone(String phone);

    // Tìm kiếm user theo role (không phân biệt hoa thường)
    List<User> findByRoleIgnoreCase(String role);
}
