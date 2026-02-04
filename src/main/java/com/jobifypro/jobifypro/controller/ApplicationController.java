package com.jobifypro.jobifypro.controller;

import com.jobifypro.jobifypro.model.*;
import com.jobifypro.jobifypro.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.IOException;
import java.nio.file.*;
import java.security.Principal;
import java.util.List;

@Controller
public class ApplicationController {

    private final ApplicationService applicationService;
    private final JobService jobService;
    private final UserService userService;

    @Autowired
    private EmailService emailService;

    public ApplicationController(ApplicationService applicationService,
                                 JobService jobService,
                                 UserService userService) {
        this.applicationService = applicationService;
        this.jobService = jobService;
        this.userService = userService;
    }

    // ------------- Home / Index -------------
    @GetMapping({"/", "/index", "/home"})
    public String homePage(Model model) {
        // Populate whatever the home page needs (example: some jobs)
        model.addAttribute("recentJobs", jobService.getAllJobs());
        return "home"; // resolves to /WEB-INF/views/home.jsp
    }

    // ------------- Apply for a job -------------
    // Show application form
    @GetMapping("/applications/apply/{jobId}")
    public String showApplyForm(@PathVariable Long jobId, Model model) {
        Job job = jobService.getJobById(jobId);
        model.addAttribute("job", job);
        return "job-apply";
    }

    // Submit job application (with cover letter + resume)
    @PostMapping("/applications/apply")
    public String applyForJob(@RequestParam Long jobId,
                              @RequestParam String coverLetter,
                              @RequestParam(value = "resumeFile", required = false) MultipartFile resumeFile,
                              Principal principal,
                              RedirectAttributes redirectAttributes) throws IOException {

        if (principal == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "⚠️ Please log in to apply for jobs.");
            return "redirect:/login";
        }

        Job job = jobService.getJobById(jobId);
        User candidate = userService.findByUsername(principal.getName());

        // Check if candidate has already applied
        if (applicationService.getApplicationsForJob(job)
                .stream()
                .anyMatch(a -> a.getCandidate().getId().equals(candidate.getId()))) {
            redirectAttributes.addFlashAttribute("errorMessage", "⚠️ You have already applied for this job!");
            return "redirect:/jobs";
        }

        String resumePath = null;

        // Save uploaded resume file
        if (resumeFile != null && !resumeFile.isEmpty()) {
            String uploadDir = "uploads/resumes/";
            Files.createDirectories(Paths.get(uploadDir));

            String fileName = candidate.getUsername() + "_" + System.currentTimeMillis() + "_" + resumeFile.getOriginalFilename();
            Path filePath = Paths.get(uploadDir, fileName);
            Files.copy(resumeFile.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);
            resumePath = filePath.toString();
        }

        // Save the application
        Application app = new Application(job, candidate, coverLetter, resumePath);
        applicationService.saveApplication(app);

        // Optionally notify recruiter by email (if EmailService implemented)
        // emailService.sendApplicationReceived(...);

        redirectAttributes.addFlashAttribute("successMessage", "🎉 Application submitted successfully!");
        return "redirect:/jobs";
    }

    // Recruiter views all applicants for a specific job
    @GetMapping("/applications/view/{jobId}")
    public String viewApplicants(@PathVariable Long jobId, Model model) {
        Job job = jobService.getJobById(jobId);
        List<Application> applicants = applicationService.getApplicationsForJob(job);

        model.addAttribute("job", job);
        model.addAttribute("applicants", applicants);
        model.addAttribute("appCount", applicants.size());

        return "applicants";
    }

    // Candidate Dashboard: view all jobs applied to
    @GetMapping("/applications/my-applications")
    public String viewMyApplications(Principal principal, Model model) {
        if (principal == null) return "redirect:/login";
        User candidate = userService.findByUsername(principal.getName());

        List<Application> myApps = applicationService.getApplicationsByCandidate(candidate);
        model.addAttribute("applications", myApps);
        return "my-applications";
    }

    // Recruiter Dashboard: view all applications for their posted jobs
    @GetMapping("/applications/recruiter-dashboard")
    public String viewRecruiterApplications(Principal principal, Model model) {
        if (principal == null) return "redirect:/login";
        User recruiter = userService.findByUsername(principal.getName());

        List<Application> recruiterApps = applicationService.getApplicationsByRecruiter(recruiter.getId());
        model.addAttribute("applications", recruiterApps);
        model.addAttribute("totalApplications", recruiterApps.size());

        return "recruiter-applications";
    }

    // Delete application (for admin or candidate)
    @PostMapping("/applications/delete/{id}")
    public String deleteApplication(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        applicationService.deleteApplication(id);
        redirectAttributes.addFlashAttribute("successMessage", "✅ Application deleted successfully!");
        return "redirect:/applications/my-applications";
    }
}
