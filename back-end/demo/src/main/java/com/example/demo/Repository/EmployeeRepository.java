package com.example.demo.Repository;

import com.example.demo.Model.Employee;
import com.example.demo.Model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface EmployeeRepository extends JpaRepository<Employee, Long> {

    // Tìm Employee theo User
    Employee findByUser(User user);

    // Kiểm tra xem Employee đã tồn tại với User chưa
    boolean existsByUser(User user);
}
