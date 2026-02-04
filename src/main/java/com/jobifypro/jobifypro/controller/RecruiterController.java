
package com.jobifypro.jobifypro.controller;

import com.jobifypro.jobifypro.repository.ApplicationRepository;
import com.jobifypro.jobifypro.repository.UserRepository;
import com.jobifypro.jobifypro.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.security.Principal;

@Controller
public class RecruiterController {

    @Autowired
    private UserRepository userRepo;

    @Autowired
    private ApplicationRepository appRepo;

    // 🧩 PASTE THIS METHOD HERE
    @GetMapping("/recruiter/dashboard")
    public String recruiterDashboard(Model model, Principal principal) {
        User recruiter = userRepo.findByUsername(principal.getName());
        Long applicantCount = appRepo.countApplicationsByRecruiter(recruiter.getId());
        model.addAttribute("applicantCount", applicantCount);
        return "recruiter-dashboard";
    }
}
