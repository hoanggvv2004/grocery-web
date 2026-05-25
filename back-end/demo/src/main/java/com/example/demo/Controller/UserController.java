package com.example.demo.Controller;

import com.example.demo.Model.User;
import com.example.demo.Model.Customer;
import com.example.demo.Model.Employee;
import com.example.demo.Services.UserService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/user")
public class UserController {
    @Autowired
    private UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    @PostMapping("/login")
    public ResponseEntity<Map<String, String>> login(@RequestBody User user, HttpSession session) {
        Map<String, String> response = new HashMap<>();
        Optional<User> optionalUser = userService.getUserByUsername(user.getUsername());

        if (optionalUser.isPresent()) {
            User existingUser = optionalUser.get();
            if (!existingUser.getPassword().equals(user.getPassword())) {
                response.put("message", "Mật khẩu không đúng!");
                return ResponseEntity.badRequest().body(response);
            }
            session.setAttribute("user", existingUser);
            session.setAttribute("role", existingUser.getRole());
            response.put("message", "Đăng nhập thành công!");
            response.put("role", existingUser.getRole());
            return ResponseEntity.ok(response);
        }

        response.put("message", "Tài khoản không tồn tại!");
        return ResponseEntity.badRequest().body(response);
    }

    @PostMapping("/register")
    public ResponseEntity<Map<String, String>> register(@RequestBody User user) {
        Map<String, String> response = new HashMap<>();

        if (userService.existsByUsername(user.getUsername())) {
            response.put("message", "Tên đăng nhập đã tồn tại!");
            return ResponseEntity.badRequest().body(response);
        }

        if (user.getEmail() != null && !user.getEmail().trim().isEmpty()) {
            if (userService.existsByEmail(user.getEmail())) {
                response.put("message", "Email đã được sử dụng!");
                return ResponseEntity.badRequest().body(response);
            }
        }

        if (user.getPhone() != null && !user.getPhone().trim().isEmpty()) {
            if (userService.existsByPhone(user.getPhone())) {
                response.put("message", "Số điện thoại đã được sử dụng!");
                return ResponseEntity.badRequest().body(response);
            }
        }

        User newUser = new User();
        newUser.setUsername(user.getUsername());
        newUser.setPassword(user.getPassword());
        newUser.setFullname(user.getFullname());
        String email = user.getEmail();
        newUser.setEmail((email != null && !email.trim().isEmpty()) ? email.trim() : null);
        String phone = user.getPhone();
        newUser.setPhone((phone != null && !phone.trim().isEmpty()) ? phone.trim() : null);
        String address = user.getAddress();
        newUser.setAddress((address != null && !address.trim().isEmpty()) ? address.trim() : null);
        newUser.setUrl(user.getUrl());
        newUser.setRole(user.getRole());

        // Quan hệ liên kết
        if ("CUSTOMER".equalsIgnoreCase(user.getRole())) {
            Customer customer = new Customer();
            customer.setUser(newUser);
            newUser.setCustomer(customer);
        } else {
            Employee employee = new Employee();
            employee.setUser(newUser);
            newUser.setEmployee(employee);
        }

        userService.saveUser(newUser);
        response.put("message", "Đăng ký thành công!");
        return ResponseEntity.ok(response);
    }

    @GetMapping("/all")
    public ResponseEntity<List<User>> getAllUsers() {
        return ResponseEntity.ok(userService.getAllUsers());
    }

    @GetMapping("/id/{id}")
    public ResponseEntity<User> getUserById(@PathVariable Long id) {
        return userService.getUserById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
    @GetMapping("/information")
    public ResponseEntity<User> getUserInformation(HttpSession session) {
        User sessionUser = (User) session.getAttribute("user");

        if (sessionUser == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        }

        return userService.getUserById(sessionUser.getUserID())
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping("/update-info")
    public ResponseEntity<Map<String, String>> updateUser(@RequestBody User user, HttpSession session) {
        User sessionUser = (User) session.getAttribute("user");

        Optional<User> optionalUser = userService.getUserById(sessionUser.getUserID());
        Map<String, String> response = new HashMap<>();

        if (optionalUser.isPresent()) {
            User existingUser = optionalUser.get();
            existingUser.setFullname(user.getFullname());
            existingUser.setPhone(user.getPhone());
            existingUser.setEmail(user.getEmail());
            existingUser.setAddress(user.getAddress());

            String result = userService.editUser(existingUser);
            if (!result.equals("Lưu thành công!")) {
                response.put("message", result);
                return ResponseEntity.badRequest().body(response);
            }

            response.put("message", "Cập nhật thành công!");
            return ResponseEntity.ok(response);
        }

        response.put("message", "Người dùng không tồn tại!");
        return ResponseEntity.badRequest().body(response);
    }

    @GetMapping("/search")
    public ResponseEntity<List<User>> searchUser(
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String fullname,
            @RequestParam(required = false) String phone,
            @RequestParam(required = false) String email,
            @RequestParam(required = false) String role
    ) {
        List<User> users = userService.searchUser(username, fullname, phone, email, role);
        return ResponseEntity.ok(users);
    }
    @PostMapping("/change-password")
    public ResponseEntity<Map<String, String>> changePassword(@RequestBody Map<String, String> passwords, HttpSession session) {
        Map<String, String> response = new HashMap<>();
        User sessionUser = (User) session.getAttribute("user");

        if (sessionUser == null) {
            response.put("message", "Chưa đăng nhập!");
            return ResponseEntity.status(401).body(response);
        }

        String currentPassword = passwords.get("currentPassword");
        String newPassword = passwords.get("newPassword");

        Optional<User> optionalUser = userService.getUserById(sessionUser.getUserID());
        if (optionalUser.isPresent()) {
            User existingUser = optionalUser.get();

            if (!existingUser.getPassword().equals(currentPassword)) {
                response.put("message", "Mật khẩu hiện tại không đúng!");
                return ResponseEntity.badRequest().body(response);
            }

            existingUser.setPassword(newPassword);
            String result = userService.editUser(existingUser);
            if (!result.equals("Lưu thành công!")) {
                response.put("message", result);
                return ResponseEntity.badRequest().body(response);
            }

            response.put("message", "Đổi mật khẩu thành công!");
            return ResponseEntity.ok(response);
        }

        response.put("message", "Người dùng không tồn tại!");
        return ResponseEntity.badRequest().body(response);
    }
    @DeleteMapping("/delete/{id}")
    public ResponseEntity<Map<String, String>> deleteUser(@PathVariable Long id) {
        Map<String, String> response = new HashMap<>();

        Optional<User> optionalUser = userService.getUserById(id);
        if (optionalUser.isPresent()) {
            userService.deleteUserById(id);
            response.put("message", "Xóa người dùng thành công!");
            return ResponseEntity.ok(response);
        } else {
            response.put("message", "Người dùng không tồn tại!");
            return ResponseEntity.badRequest().body(response);
        }
    }
        @GetMapping("/logout")
        public String logout(HttpSession session) {
            session.invalidate(); // Xóa toàn bộ session
            return "Đăng xuất thành công";
        }

    @GetMapping("/current")
    public ResponseEntity<?> getCurrentUser(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("Chưa đăng nhập");
        }
        return ResponseEntity.ok(user);
    }

    @GetMapping("/role/{role}")
    public ResponseEntity<List<User>> getUsersByRole(@PathVariable String role) {
        List<User> users = userService.getAllUsers();
        List<User> filtered = users.stream()
            .filter(u -> u.getRole() != null && u.getRole().equalsIgnoreCase(role))
            .toList();
        return ResponseEntity.ok(filtered);
    }

    @PostMapping("/admin-update-info")
    public ResponseEntity<Map<String, String>> adminUpdateUser(@RequestBody User user) {
        Map<String, String> response = new HashMap<>();
        Optional<User> optionalUser = userService.getUserById(user.getUserID());
        if (optionalUser.isPresent()) {
            User existingUser = optionalUser.get();
            existingUser.setFullname(user.getFullname());
            existingUser.setPhone(user.getPhone());
            existingUser.setEmail(user.getEmail());
            existingUser.setAddress(user.getAddress());
            existingUser.setRole(user.getRole());
            String result = userService.editUser(existingUser);
            if (!result.equals("Lưu thành công!")) {
                response.put("message", result);
                return ResponseEntity.badRequest().body(response);
            }
            response.put("message", "Cập nhật thành công!");
            return ResponseEntity.ok(response);
        }
        response.put("message", "Người dùng không tồn tại!");
        return ResponseEntity.badRequest().body(response);
    }

    @GetMapping("/role")
    public ResponseEntity<List<User>> getUsersExcludeRole(@RequestParam(value = "exclude", required = false) String exclude) {
        List<User> users = userService.getAllUsers();
        if (exclude != null && !exclude.isEmpty()) {
            String excludeRole = exclude.trim().toUpperCase();
            users = users.stream()
                .filter(u -> u.getRole() != null && !u.getRole().equalsIgnoreCase(excludeRole))
                .toList();
        }
        return ResponseEntity.ok(users);
    }

}
