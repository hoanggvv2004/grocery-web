package com.example.demo.Services;

import com.example.demo.Model.User;
import com.example.demo.Repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UserService {
    @Autowired
    private UserRepository userRepository;

    // Lấy danh sách người dùng
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
     // Tìm người dùng theo username
     public Optional<User> getUserByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    // Tìm người dùng theo ID
    public Optional<User> getUserById(Long id) {
        return userRepository.findById(id);
    }

    // Tìm người dùng theo email
    public Optional<User> getUserByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    // Tìm người dùng theo số điện thoại
    public Optional<User> getUserByPhone(String phone) {
        return userRepository.findByPhone(phone);
    }

    // Lưu hoặc cập nhật thông tin người dùng
    public User saveUser(User user) {
        return userRepository.save(user);
    }

    // Cập nhật người dùng với kiểm tra trùng email và số điện thoại
    public String editUser(User user) {
        Optional<User> userByEmail = userRepository.findByEmail(user.getEmail());
        if (userByEmail.isPresent() && !userByEmail.get().getUserID().equals(user.getUserID())) {
            return "Email đã tồn tại!";
        }

        Optional<User> userByPhone = userRepository.findByPhone(user.getPhone());
        if (userByPhone.isPresent() && !userByPhone.get().getUserID().equals(user.getUserID())) {
            return "Số điện thoại đã tồn tại!";
        }

        userRepository.save(user);
        return "Lưu thành công!";
    }

    // Kiểm tra username đã tồn tại
    public boolean existsByUsername(String username) {
        return userRepository.existsByUsername(username);
    }

    // Kiểm tra email đã tồn tại
    public boolean existsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }

    // Kiểm tra số điện thoại đã tồn tại
    public boolean existsByPhone(String phone) {
        return userRepository.existsByPhone(phone);
    }

    public List<User> searchUser(String username, String fullName, String phone, String email, String role) {
        return userRepository.findUserByRequest(username, fullName, phone, email, role);
    }

    public void deleteUserById(Long id) {
        userRepository.deleteById(id);
    }

    // Lấy danh sách user theo role
    public List<User> getUsersByRole(String role) {
        return userRepository.findByRoleIgnoreCase(role);
    }
}
