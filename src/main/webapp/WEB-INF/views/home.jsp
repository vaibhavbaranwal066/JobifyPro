<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jobify Pro | Home</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }
        body {
            background: #f8f9fa;
        }
        .navbar {
            background: linear-gradient(to right, #1976d2, #1565c0) !important;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 24px;
            color: white !important;
        }
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 80px 0;
            text-align: center;
        }
        .hero-section h1 {
            font-weight: 700;
            font-size: 48px;
            margin-bottom: 20px;
        }
        .hero-section p {
            font-size: 18px;
            margin-bottom: 30px;
        }
        .btn-primary-custom {
            background: #1976d2;
            border: none;
            padding: 12px 30px;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn-primary-custom:hover {
            background: #0d47a1;
            transform: translateY(-2px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
        }
        .job-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            transition: 0.3s;
        }
        .job-card:hover {
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            transform: translateY(-5px);
        }
        .job-card h5 {
            color: #1976d2;
            font-weight: 700;
        }
        .jobs-section {
            padding: 60px 0;
        }
        .section-title {
            font-weight: 700;
            font-size: 36px;
            margin-bottom: 40px;
            text-align: center;
            color: #333;
        }
        .footer {
            background: #333;
            color: white;
            padding: 30px 0;
            text-align: center;
        }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="/">🎯 Jobify Pro</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="/">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="/jobs">Browse Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="/login">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="/register">Register</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero-section animate__animated animate__fadeIn">
    <div class="container">
        <h1>Welcome to Jobify Pro 🚀</h1>
        <p>Find your dream job and connect with top employers</p>
        <div>
            <a href="/login" class="btn btn-light btn-primary-custom me-3">Sign In</a>
            <a href="/register" class="btn btn-light btn-primary-custom">Create Account</a>
        </div>
    </div>
</section>

<!-- Featured Jobs Section -->
<section class="jobs-section">
    <div class="container">
        <h2 class="section-title">Latest Job Opportunities</h2>
        <div class="row">
            <c:forEach var="job" items="${recentJobs}">
                <div class="col-md-4">
                    <div class="job-card">
                        <h5><c:out value="${job.title}"/></h5>
                        <p class="text-muted"><strong>Company:</strong> <c:out value="${job.company}"/></p>
                        <p><strong>Location:</strong> <c:out value="${job.location}"/></p>
                        <p class="text-truncate"><c:out value="${job.description}"/></p>
                        <div class="d-flex justify-content-between align-items-center">
                            <small class="badge bg-info"><c:out value="${job.jobType}"/></small>
                            <a href="/login" class="btn btn-sm btn-primary-custom">Apply Now</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <div class="text-center">
            <a href="/jobs" class="btn btn-primary-custom">View All Jobs</a>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="footer">
    <div class="container">
        <p>&copy; 2024 Jobify Pro. All rights reserved.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
