<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recruiter Dashboard | Jobify Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f8f9fa;
        }
        .navbar {
            background: linear-gradient(to right, #1565c0, #0d47a1) !important;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            font-weight: 700 !important;
            font-size: 24px;
        }
        .nav-link {
            transition: 0.3s;
        }
        .nav-link:hover {
            color: white !important;
        }
        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            text-align: center;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            border-top: 5px solid #1976d2;
            transition: all 0.3s;
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        .stat-card h5 {
            color: #666;
            font-size: 14px;
            margin-bottom: 15px;
            font-weight: 600;
        }
        .stat-number {
            font-size: 40px;
            font-weight: 700;
            color: #1976d2;
            margin-bottom: 10px;
        }
        .welcome-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            padding: 40px;
            margin-bottom: 30px;
        }
        .welcome-section h2 {
            font-weight: 700;
            margin-bottom: 10px;
        }
        .action-btn {
            padding: 12px 24px;
            font-weight: 600;
            border-radius: 8px;
            transition: 0.3s;
        }
        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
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
                <li class="nav-item"><a href="/jobs" class="nav-link">All Jobs</a></li>
                <li class="nav-item"><a href="/recruiter/dashboard" class="nav-link active">My Dashboard</a></li>
                <li class="nav-item"><a href="/logout" class="nav-link text-danger">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Welcome Section -->
<div class="container py-5">
    <div class="welcome-section">
        <h2>👋 Welcome, Recruiter!</h2>
        <p class="mb-0">Manage your job postings and view applications from candidates</p>
    </div>

    <!-- Quick Stats -->
    <div class="row g-4 mb-4">
        <div class="col-md-6">
            <div class="stat-card">
                <h5>📝 Jobs Posted</h5>
                <div class="stat-number">${totalJobs}</div>
                <p class="text-muted">Active job listings</p>
                <a href="/jobs/new" class="btn btn-primary btn-sm mt-2">Post New Job</a>
            </div>
        </div>

        <div class="col-md-6">
            <div class="stat-card">
                <h5>👥 Applications Received</h5>
                <div class="stat-number">${applicantCount}</div>
                <p class="text-muted">Total applications for your jobs</p>
                <a href="/applications/recruiter-dashboard" class="btn btn-primary btn-sm mt-2">View Applications</a>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="mb-4">
        <h4 class="fw-bold text-primary mb-3">Quick Actions</h4>
        <div class="d-flex gap-2 flex-wrap">
            <a href="/jobs/new" class="btn btn-success action-btn">+ Post New Job</a>
            <a href="/jobs" class="btn btn-info action-btn">📋 View All Jobs</a>
            <a href="/applications/recruiter-dashboard" class="btn btn-warning action-btn">📊 View Applications</a>
        </div>
    </div>

    <!-- Your Posted Jobs -->
    <h4 class="fw-bold text-primary mb-3">📝 Your Job Postings</h4>
    
    <c:if test="${empty jobs}">
        <div class="alert alert-info">
            <strong>No jobs posted yet.</strong> 
            <a href="/jobs/new">Post your first job now!</a>
        </div>
    </c:if>

    <div class="row">
        <c:forEach var="job" items="${jobs}">
            <div class="col-md-6 mb-3">
                <div class="card h-100">
                    <div class="card-body">
                        <h5 class="card-title">${job.title}</h5>
                        <p class="card-text text-muted">
                            <small>
                                <strong>${job.company}</strong> | ${job.location}<br>
                                <span class="badge bg-info">${job.jobType}</span>
                                <c:if test="${not empty job.salary}">
                                    <span class="badge bg-success">💰 ${job.salary}</span>
                                </c:if>
                            </small>
                        </p>
                        <p class="card-text text-truncate small">${job.description}</p>
                        <div class="d-flex gap-2">
                            <a href="/jobs/edit/${job.id}" class="btn btn-warning btn-sm flex-grow-1">Edit</a>
                            <a href="/jobs/delete/${job.id}" class="btn btn-danger btn-sm flex-grow-1" onclick="return confirm('Delete this job?')">Delete</a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
