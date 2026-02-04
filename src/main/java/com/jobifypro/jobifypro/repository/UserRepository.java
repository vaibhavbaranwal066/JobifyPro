package com.jobifypro.jobifypro.repository;

import com.jobifypro.jobifypro.model.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
    User findByUsername(String username);
}
