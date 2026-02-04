package com.jobifypro.jobifypro.service;

import com.jobifypro.jobifypro.model.Job;
import com.jobifypro.jobifypro.repository.JobRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class JobService {

    private final JobRepository jobRepo;

    public JobService(JobRepository jobRepo) {
        this.jobRepo = jobRepo;
    }

    // 🔹 Get all jobs (used in job listings)
    public List<Job> getAllJobs() {
        return jobRepo.findAll();
    }

    // 🔹 Get job by ID
    public Job getJobById(Long id) {
        return jobRepo.findById(id).orElse(null);
    }

    // 🔹 Create or update a job
    public Job saveJob(Job job) {
        return jobRepo.save(job);
    }

    // 🔹 Delete job by ID
    public void deleteJob(Long id) {
        jobRepo.deleteById(id);
    }

    // 🔹 Count total jobs (for admin/recruiter dashboard)
    public long countJobs() {
        return jobRepo.count();
    }

    // 🔹 Get job count per recruiter (for analytics)

}
