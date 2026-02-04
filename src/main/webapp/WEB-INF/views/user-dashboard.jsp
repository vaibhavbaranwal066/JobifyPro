<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Candidate Dashboard - Jobify Pro</title>
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f1f6ff;
        }
        .navbar {
            background: linear-gradient(to right, #1976d2, #1565c0) !important;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            color: white !important;
            font-weight: 600;
            font-size: 24px;
        }
        .nav-link {
            color: #e3f2fd !important;
            transition: 0.3s;
        }
        .nav-link:hover {
            color: white !important;
        }
        .job-card {
            border-radius: 12px;
            transition: transform 0.2s, box-shadow 0.2s;
            border-left: 5px solid #1976d2;
            background: white;
        }
        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        .welcome-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 30px;
        }
        .stats-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 20px;
        }
        .stats-card h5 {
            color: #666;
            font-size: 14px;
            margin-bottom: 10px;
        }
        .stats-card .number {
            font-size: 32px;
            font-weight: 700;
            color: #1976d2;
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
                <li class="nav-item"><a class="nav-link" href="/applications/my-applications">My Applications</a></li>
                <li class="nav-item"><a class="nav-link" href="/logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5 animate__animated animate__fadeIn">
    <!-- Welcome Section -->
    <div class="welcome-card">
        <h2 class="mb-2">👋 Welcome Back, ${pageContext.request.userPrincipal.name}!</h2>
        <p class="mb-0">Explore amazing job opportunities and advance your career</p>
    </div>

    <!-- Quick Stats -->
    <div class="row mb-4">
        <div class="col-md-4">
            <div class="stats-card">
                <h5>💼 Jobs Applied</h5>
                <div class="number">5</div>
                <small class="text-muted">Your total applications</small>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stats-card">
                <h5>📊 Jobs Available</h5>
                <div class="number">25+</div>
                <small class="text-muted">Browse and apply</small>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stats-card">
                <h5>✅ Profile Status</h5>
                <div class="number">Active</div>
                <small class="text-muted">Ready to apply</small>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="row mb-4">
        <div class="col-md-12">
            <div class="d-flex gap-2 flex-wrap">
                <a href="/jobs" class="btn btn-primary btn-lg">🔍 Browse Jobs</a>
                <a href="/applications/my-applications" class="btn btn-info btn-lg">📋 View My Applications</a>
                <a href="#" class="btn btn-secondary btn-lg">👤 Edit Profile</a>
            </div>
        </div>
    </div>

    <!-- Featured Jobs Section -->
    <h3 class="fw-bold text-primary mb-3">🌟 Featured Jobs for You</h3>
    
    <c:if test="${empty recentJobs}">
        <div class="alert alert-info">
            <p>No jobs available right now. Check back later!</p>
        </div>
    </c:if>

    <div class="row">
        <c:forEach var="job" items="${recentJobs}" end="2">
            <div class="col-md-4 mb-4">
                <div class="card job-card h-100 p-3">
                    <h5 class="fw-semibold">${job.title}</h5>
                    <p class="text-muted mb-2">
                        <small>
                            <strong>🏢</strong> ${job.company} | 
                            <strong>📍</strong> ${job.location}
                        </small>
                    </p>
                    <p class="small text-truncate">${job.description}</p>
                    <div class="mt-auto">
                        <c:if test="${not empty job.jobType}">
                            <span class="badge bg-info mb-2">${job.jobType}</span>
                        </c:if>
                        <c:if test="${not empty job.salary}">
                            <span class="badge bg-success mb-2">💰 ${job.salary}</span>
                        </c:if>
                        <br>
                        <a href="/applications/apply/${job.id}" class="btn btn-primary btn-sm w-100 mt-2">Apply Now</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <div class="text-center mt-4">
        <a href="/jobs" class="btn btn-outline-primary btn-lg">View All Jobs →</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
