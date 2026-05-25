package com.example.demo.Repository;

import com.example.demo.Model.User;

import java.util.List;

public interface UserRepositoryCustom {
    List<User> findUserByRequest(String username, String fullname, String phone, String email, String role);
}
