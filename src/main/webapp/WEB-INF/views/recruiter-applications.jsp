<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Applications - Jobify Pro</title>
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
        .application-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            border-left: 5px solid #1976d2;
            transition: all 0.3s;
        }
        .application-card:hover {
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
            transform: translateY(-3px);
        }
        .stats-box {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            padding: 25px;
            text-align: center;
            margin-bottom: 30px;
        }
        .stats-number {
            font-size: 36px;
            font-weight: 700;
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
                <li class="nav-item"><a class="nav-link" href="/jobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="/recruiter/dashboard">My Dashboard</a></li>
                <li class="nav-item"><a class="nav-link active" href="/applications/recruiter-dashboard">Applications</a></li>
                <li class="nav-item"><a class="nav-link" href="/logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container py-5">
    <h2 class="fw-bold text-primary mb-4">📊 Applications Received</h2>

    <!-- Stats -->
    <div class="stats-box">
        <div class="stats-number">${totalApplications}</div>
        <p class="mb-0">Total Applications for Your Jobs</p>
    </div>

    <c:if test="${empty applications}">
        <div class="alert alert-info text-center py-5">
            <h5>No applications yet</h5>
            <p class="text-muted">You haven't received any applications for your posted jobs yet.</p>
            <a href="/jobs/new" class="btn btn-primary mt-3">Post a Job</a>
        </div>
    </c:if>

    <!-- Applications List -->
    <c:forEach var="app" items="${applications}">
        <div class="application-card">
            <div class="row align-items-center">
                <div class="col-md-9">
                    <h5 class="fw-bold mb-1">📍 ${app.job.title}</h5>
                    <p class="text-muted mb-2">
                        <strong>Candidate:</strong> ${app.candidate.username} | 
                        <strong>Applied on:</strong> ${app.appliedAt}
                    </p>
                    <p class="small text-muted mb-2">
                        <strong>Cover Letter:</strong><br>
                        ${app.coverLetter}
                    </p>
                    <c:if test="${not empty app.resumePath}">
                        <p class="small">
                            <strong>📄 Resume:</strong> 
                            <a href="${app.resumePath}" target="_blank" class="btn btn-link btn-sm">Download</a>
                        </p>
                    </c:if>
                </div>
                <div class="col-md-3 text-md-end">
                    <div class="btn-group-vertical w-100">
                        <button class="btn btn-success btn-sm mb-2" onclick="updateStatus(${app.id}, 'ACCEPTED')">✓ Accept</button>
                        <button class="btn btn-warning btn-sm mb-2" onclick="updateStatus(${app.id}, 'PENDING')">⏱ Pending</button>
                        <button class="btn btn-danger btn-sm" onclick="updateStatus(${app.id}, 'REJECTED')">✗ Reject</button>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>

    <div class="mt-4">
        <a href="/recruiter/dashboard" class="btn btn-secondary">⬅ Back to Dashboard</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function updateStatus(appId, status) {
        alert('Application status update feature coming soon!');
        // This would be implemented with a POST endpoint
    }
</script>
</body>
</html>
