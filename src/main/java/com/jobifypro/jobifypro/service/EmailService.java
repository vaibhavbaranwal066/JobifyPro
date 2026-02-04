package com.jobifypro.jobifypro.service;


import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    private final JavaMailSender mailSender;

    public EmailService(JavaMailSender mailSender) {
        this.mailSender = mailSender;
    }

    /**
     * Send a simple email
     */
    public void sendEmail(String to, String subject, String body) {
        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setTo(to);
            message.setSubject(subject);
            message.setText(body);
            message.setFrom("noreply@jobifypro.com");
            mailSender.send(message);
            System.out.println("✅ Email sent successfully to: " + to);
        } catch (Exception e) {
            System.out.println("❌ Error sending email: " + e.getMessage());
        }
    }

    /**
     * Notify recruiter when a new application is received
     */
    public void sendApplicationNotification(String recruiterEmail, String jobTitle, String candidateName) {
        String subject = "New Application Received - " + jobTitle;
        String body = "Hello,\n\n" +
                "You have received a new application for the position: " + jobTitle + "\n" +
                "Candidate Name: " + candidateName + "\n\n" +
                "Log in to your dashboard to view more details.\n\n" +
                "Best regards,\n" +
                "Jobify Pro Team";
        
        sendEmail(recruiterEmail, subject, body);
    }

    /**
     * Welcome email for new registered users
     */
    public void sendWelcomeEmail(String email, String username) {
        String subject = "Welcome to Jobify Pro!";
        String body = "Hello " + username + ",\n\n" +
                "Welcome to Jobify Pro - Your gateway to amazing job opportunities!\n\n" +
                "You have successfully registered with us.\n\n" +
                "Best regards,\n" +
                "Jobify Pro Team";
        
        sendEmail(email, subject, body);
    }
}
