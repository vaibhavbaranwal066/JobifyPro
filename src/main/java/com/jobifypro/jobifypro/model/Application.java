package com.jobifypro.jobifypro.model;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "applications")
@Data
@NoArgsConstructor
public class Application {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // --- Relationships ---
    @ManyToOne
    @JoinColumn(name = "job_id", nullable = false)
    private Job job;

    @ManyToOne
    @JoinColumn(name = "candidate_id", nullable = false)
    private User candidate;

    // --- Fields ---
    @Column(length = 3000)
    private String coverLetter;

    @Column(name = "resume_path")
    private String resumePath; // Path to uploaded resume

    @Column(name = "applied_at", nullable = false)
    private LocalDateTime appliedAt = LocalDateTime.now();

    @Column(name = "status")
    private String status = "PENDING"; // PENDING, ACCEPTED, REJECTED

    // Custom constructor for common use case
    public Application(Job job, User candidate, String coverLetter, String resumePath) {
        this.job = job;
        this.candidate = candidate;
        this.coverLetter = coverLetter;
        this.resumePath = resumePath;
        this.appliedAt = LocalDateTime.now();
        this.status = "PENDING";
    }
}
