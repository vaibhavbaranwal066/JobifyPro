package com.jobifypro.jobifypro.service;

import com.jobifypro.jobifypro.model.Application;
import com.jobifypro.jobifypro.model.Job;
import com.jobifypro.jobifypro.model.User;
import com.jobifypro.jobifypro.repository.ApplicationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ApplicationService {

    @Autowired
    private ApplicationRepository appRepo;

    // --- Save a new application safely (prevent duplicates) ---
    public Application applyForJob(Job job, User candidate, String coverLetter, String resumePath) {
        if (appRepo.existsByJobAndCandidate(job, candidate)) {
            throw new IllegalStateException("You have already applied for this job.");
        }

        Application application = new Application(job, candidate, coverLetter, resumePath);
        return appRepo.save(application);
    }

    // --- Save any application object (for admin usage or bulk save) ---
    public Application saveApplication(Application application) {
        return appRepo.save(application);
    }

    // --- Fetch all applications for a specific job ---
    public List<Application> getApplicationsForJob(Job job) {
        return appRepo.findByJob(job);
    }

    // --- Fetch all applications submitted by a specific candidate ---
    public List<Application> getApplicationsByCandidate(User candidate) {
        return appRepo.findByCandidate(candidate);
    }

    // --- Fetch all applications for jobs posted by a specific recruiter ---
    public List<Application> getApplicationsByRecruiter(Long recruiterId) {
        return appRepo.findApplicationsByRecruiter(recruiterId);
    }

    // --- Count total applications (site-wide) ---
    public long countApplications() {
        return appRepo.count();
    }

    // --- Count applications for a specific job ---
    public long countApplicationsForJob(Job job) {
        return appRepo.countByJob(job);
    }

    // --- Count total applications received by a recruiter ---
    public long countApplicationsByRecruiter(Long recruiterId) {
        return appRepo.countApplicationsByRecruiter(recruiterId);
    }

    // --- Find single application by ID ---
    public Optional<Application> getApplicationById(Long id) {
        return appRepo.findById(id);
    }

    // --- Delete application (if needed by admin or candidate) ---
    public void deleteApplication(Long id) {
        appRepo.deleteById(id);
    }
}
