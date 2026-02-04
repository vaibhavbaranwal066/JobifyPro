package com.jobifypro;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class JobifyProApplication {
    public static void main(String[] args) {
        SpringApplication.run(JobifyProApplication.class, args);
        System.out.println("🚀 Jobify Pro is running on http://localhost:8080");
    }
}
