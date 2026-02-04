package com.jobifypro.jobifypro.repository;



import com.jobifypro.jobifypro.model.Job;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface JobRepository extends JpaRepository<Job, Long> { }

