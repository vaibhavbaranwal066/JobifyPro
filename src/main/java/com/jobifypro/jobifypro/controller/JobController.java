package com.jobifypro.jobifypro.controller;

import com.jobifypro.jobifypro.model.Job;
import com.jobifypro.jobifypro.model.User;
import com.jobifypro.jobifypro.service.JobService;
import com.jobifypro.jobifypro.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;

@Controller
@RequestMapping("/jobs")
public class JobController {

    private final JobService jobService;
    private final UserService userService;

    public JobController(JobService jobService, UserService userService) {
        this.jobService = jobService;
        this.userService = userService;
    }

    // Display all jobs
    @GetMapping
    public String listJobs(Model model) {
        model.addAttribute("jobs", jobService.getAllJobs());
        return "job-list";
    }

    // Show form to add new job (Recruiters only)
    @GetMapping("/new")
    public String showJobForm(Model model, Principal principal) {
        if (principal == null) {
            return "redirect:/login";
        }
        model.addAttribute("job", new Job());
        return "job-form";
    }

    // Save new job (Recruiters only)
    @PostMapping
    public String saveJob(@ModelAttribute("job") Job job, 
                         Principal principal,
                         RedirectAttributes redirectAttributes) {
        if (principal == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please log in to post a job.");
            return "redirect:/login";
        }
        
        User recruiter = userService.findByUsername(principal.getName());
        if (recruiter == null || recruiter.getRole() != User.UserRole.RECRUITER && recruiter.getRole() != User.UserRole.ADMIN) {
            redirectAttributes.addFlashAttribute("errorMessage", "Only recruiters can post jobs.");
            return "redirect:/jobs";
        }
        
        job.setRecruiter(recruiter);
        jobService.saveJob(job);
        redirectAttributes.addFlashAttribute("successMessage", "Job posted successfully!");
        return "redirect:/jobs";
    }

    // Edit job (Recruiters only)
    @GetMapping("/edit/{id}")
    public String editJob(@PathVariable Long id, Model model, Principal principal) {
        if (principal == null) {
            return "redirect:/login";
        }
        
        Job job = jobService.getJobById(id);
        User recruiter = userService.findByUsername(principal.getName());
        
        // Check if recruiter owns this job
        if (job == null || !job.getRecruiter().getId().equals(recruiter.getId())) {
            return "redirect:/jobs";
        }
        
        model.addAttribute("job", job);
        return "job-form";
    }

    // Delete job (Recruiters only)
    @GetMapping("/delete/{id}")
    public String deleteJob(@PathVariable Long id, Principal principal, RedirectAttributes redirectAttributes) {
        if (principal == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please log in to delete a job.");
            return "redirect:/login";
        }
        
        Job job = jobService.getJobById(id);
        User recruiter = userService.findByUsername(principal.getName());
        
        // Check if recruiter owns this job
        if (job == null || !job.getRecruiter().getId().equals(recruiter.getId())) {
            redirectAttributes.addFlashAttribute("errorMessage", "You can only delete your own jobs.");
            return "redirect:/jobs";
        }
        
        jobService.deleteJob(id);
        redirectAttributes.addFlashAttribute("successMessage", "Job deleted successfully!");
        return "redirect:/jobs";
    }
}
