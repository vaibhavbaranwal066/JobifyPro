package com.jobifypro.jobifypro.controller;

import com.jobifypro.jobifypro.model.*;
import com.jobifypro.jobifypro.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import java.security.Principal;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final UserService userService;
    private final JobService jobService;
    private final ApplicationService applicationService;

    @Autowired
    public AdminController(UserService userService, JobService jobService, ApplicationService applicationService) {
        this.userService = userService;
        this.jobService = jobService;
        this.applicationService = applicationService;
    }

    @GetMapping("/dashboard")
    public String adminDashboard(Model model, Principal principal) {
        // ✅ Basic stats
        long totalUsers = userService.countUsers();
        long totalRecruiters = userService.countByRole(com.jobifypro.jobifypro.model.User.UserRole.RECRUITER);
        long totalCandidates = userService.countByRole(com.jobifypro.jobifypro.model.User.UserRole.CANDIDATE);
        long totalJobs = jobService.countJobs();
        long totalApplications = applicationService.countApplications();

        // 📊 Role distribution chart
        Map<String, Long> roleStats = userService.getRoleDistribution();

        model.addAttribute("adminName", principal.getName());
        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalRecruiters", totalRecruiters);
        model.addAttribute("totalCandidates", totalCandidates);
        model.addAttribute("totalJobs", totalJobs);
        model.addAttribute("totalApplications", totalApplications);
        model.addAttribute("roleStats", roleStats);

        return "admin-dashboard";
    }
}
