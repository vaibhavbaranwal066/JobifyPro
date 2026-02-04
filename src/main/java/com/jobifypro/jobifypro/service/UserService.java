package com.jobifypro.jobifypro.service;

import com.jobifypro.jobifypro.model.User;
import com.jobifypro.jobifypro.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    @Autowired
    public UserService(UserRepository userRepository,
                       PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // 🔹 Register new user (encrypt password)
    public User registerUser(User user) {
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        return userRepository.save(user);
    }

    // 🔹 Find user by username (used in login, recruiter dashboard, etc.)
    public User findByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    // 🔹 Find user by ID
    public User findById(Long id) {
        return userRepository.findById(id).orElse(null);
    }

    // 🔹 Get all users (used in admin dashboard)
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }

    // 🔹 Save or update a user
    public User saveUser(User user) {
        return userRepository.save(user);
    }

    // 🔹 Delete user (optional for admin management)
    public void deleteUser(Long id) {
        userRepository.deleteById(id);
    }

    // 🔹 Count total users (for dashboard stats)
    public long countUsers() {
        return userRepository.count();
    }

    // 🔹 Count users by specific role (accepts enum)
    public long countByRole(User.UserRole role) {
        return userRepository.findAll().stream()
                .filter(u -> u.getRole() == role)
                .count();
    }

    // 🔹 Overloaded method for string role names (backward compatibility)
    public long countByRole(String roleString) {
        try {
            User.UserRole role = User.UserRole.valueOf(roleString.toUpperCase());
            return countByRole(role);
        } catch (IllegalArgumentException e) {
            return 0;
        }
    }

    // 🔹 Get role distribution (for admin analytics dashboard)
    public Map<String, Long> getRoleDistribution() {
        return userRepository.findAll().stream()
                .collect(Collectors.groupingBy(u -> u.getRole().toString(), Collectors.counting()));
    }
}
