package com.jobifypro.jobifypro.model;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false)
    private String username;

    @Column(nullable = false)
    private String password;

    @Column(nullable = false)
    @Enumerated(EnumType.STRING)
    private UserRole role;

    @Column(name = "email")
    private String email;

    @Column(name = "created_at", updatable = false)
    private Long createdAt = System.currentTimeMillis();

    // Enum for user roles
    public enum UserRole {
        ADMIN,
        RECRUITER,
        CANDIDATE
    }
}
