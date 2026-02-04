package com.jobifypro.jobifypro.model;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;

@Entity
@Table(name = "jobs")
@Data
@NoArgsConstructor
public class Job {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String title;

    @Column(nullable = false)
    private String company;

    @Column(nullable = false)
    private String location;

    @ManyToOne
    @JoinColumn(name = "recruiter_id", nullable = false)
    private User recruiter;  // Recruiter (User) who posted this job

    @Column(length = 2000, nullable = false)
    private String description;

    @Column(name = "job_type", nullable = false)
    private String jobType = "Full-time"; // Full-time, Part-time, Contract, etc.

    @Column(name = "posted_date", nullable = false)
    private LocalDate postedDate = LocalDate.now();

    @Column(name = "salary")
    private String salary; // e.g., "5-7 LPA"

    // Custom constructor for common use case
    public Job(String title, String company, String location, String description, User recruiter) {
        this.title = title;
        this.company = company;
        this.location = location;
        this.description = description;
        this.recruiter = recruiter;
        this.postedDate = LocalDate.now();
        this.jobType = "Full-time";
    }
}
