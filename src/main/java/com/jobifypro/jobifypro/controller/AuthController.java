package com.jobifypro.jobifypro.controller;

import com.jobifypro.jobifypro.model.User;
import com.jobifypro.jobifypro.repository.UserRepository;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AuthController {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder encoder;

    public AuthController(UserRepository repo, BCryptPasswordEncoder encoder) {
        this.userRepository = repo;
        this.encoder = encoder;
    }

    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }

    @GetMapping("/login")
    public String loginPage() {
        var auth = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication();
        if (auth != null && auth.isAuthenticated()
                && !(auth instanceof org.springframework.security.authentication.AnonymousAuthenticationToken)) {
            // Already logged in — send to dashboard to avoid showing login page (this avoids the user manually causing loops)
            return "redirect:/dashboard";
        }
        return "login";
    }

    @PostMapping("/saveUser")
    public String saveUser(@ModelAttribute User user, @RequestParam String role) {
        // Convert string role to enum
        try {
            user.setRole(User.UserRole.valueOf(role.toUpperCase()));
        } catch (IllegalArgumentException e) {
            user.setRole(User.UserRole.CANDIDATE); // Default role
        }
        user.setPassword(encoder.encode(user.getPassword()));
        userRepository.save(user);
        return "redirect:/login";
    }

    /**
     * /dashboard - central landing after login.
     * This handler routes users by role to specific dashboards.
     */
    @GetMapping("/dashboard")
    public String dashboard() {
        var auth = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication();
        if (auth == null
                || auth instanceof org.springframework.security.authentication.AnonymousAuthenticationToken
                || !auth.isAuthenticated()) {
            return "redirect:/login";
        }
        var authorities = auth.getAuthorities();

        if (authorities.stream().anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"))) {
            return "redirect:/admin/dashboard";
        }
        if (authorities.stream().anyMatch(a -> a.getAuthority().equals("ROLE_RECRUITER"))) {
            return "redirect:/recruiter/dashboard";
        }
        // default for regular users / candidates
        return "redirect:/user/dashboard";
    }

    @GetMapping("/user/dashboard")
    public String userDashboard() {
        return "user-dashboard";
    }

    // recruiter dashboard is handled in RecruiterController to avoid duplicate mappings
}
