<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Listings - Jobify Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f8f9fa;
        }
        .navbar {
            background: linear-gradient(to right, #1976d2, #1565c0) !important;
        }
        .job-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            transition: all 0.3s;
            border-left: 5px solid #1976d2;
        }
        .job-card:hover {
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
            transform: translateY(-3px);
        }
        .job-card h5 {
            color: #1976d2;
            font-weight: 700;
            margin-bottom: 10px;
        }
        .job-type-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">🎯 Jobify Pro</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="/jobs">Browse Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="/jobs/new">Post Job</a></li>
                <li class="nav-item"><a class="nav-link" href="/dashboard">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="/logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-primary">📄 Job Listings</h2>
        <a href="/jobs/new" class="btn btn-success btn-lg">
            <i class="bi bi-plus-circle"></i> Post a Job
        </a>
    </div>

    <c:if test="${empty jobs}">
        <div class="alert alert-info text-center py-5">
            <h5>No jobs available yet.</h5>
            <p class="text-muted">Be the first to post a job!</p>
            <a href="/jobs/new" class="btn btn-primary">Post a Job</a>
        </div>
    </c:if>

    <c:forEach var="job" items="${jobs}">
        <div class="job-card">
            <div class="d-flex justify-content-between align-items-start">
                <div class="flex-grow-1">
                    <h5>${job.title}</h5>
                    <p class="text-muted mb-2">
                        <strong>🏢 Company:</strong> ${job.company} | 
                        <strong>📍 Location:</strong> ${job.location}
                    </p>
                    <p class="mb-3">${job.description}</p>
                    <div>
                        <span class="job-type-badge bg-info text-white">${job.jobType}</span>
                        <c:if test="${not empty job.salary}">
                            <span class="job-type-badge bg-success text-white">💰 ${job.salary}</span>
                        </c:if>
                        <span class="text-muted small ms-2">Posted: ${job.postedDate}</span>
                    </div>
                </div>
                <div class="ms-3">
                    <div class="btn-group-vertical">
                        <a href="/applications/apply/${job.id}" class="btn btn-primary btn-sm mb-2">Apply Now</a>
                        <a href="/jobs/edit/${job.id}" class="btn btn-warning btn-sm mb-2">Edit</a>
                        <a href="/jobs/delete/${job.id}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</a>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
