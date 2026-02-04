package com.jobifypro.jobifypro.repository;

import com.jobifypro.jobifypro.model.Application;
import com.jobifypro.jobifypro.model.Job;
import com.jobifypro.jobifypro.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ApplicationRepository extends JpaRepository<Application, Long> {

    // 🔹 Find all applications for a given job
    List<Application> findByJob(Job job);

    // 🔹 Find all applications by a specific candidate
    List<Application> findByCandidate(User candidate);

    // 🔹 Count all applications submitted to jobs posted by a specific recruiter
    @Query("SELECT COUNT(a) FROM Application a WHERE a.job.recruiter.id = :recruiterId")
    Long countApplicationsByRecruiter(@Param("recruiterId") Long recruiterId);

    // 🔹 Get all applications for jobs posted by a specific recruiter
    @Query("SELECT a FROM Application a WHERE a.job.recruiter.id = :recruiterId")
    List<Application> findApplicationsByRecruiter(@Param("recruiterId") Long recruiterId);

    // 🔹 Check if a candidate already applied to a specific job
    boolean existsByJobAndCandidate(Job job, User candidate);

    // 🔹 Count total applications for a specific job
    Long countByJob(Job job);
}
