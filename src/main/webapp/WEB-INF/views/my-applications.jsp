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
        .status-badge {
            font-weight: 600;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 12px;
        }
        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        .status-accepted {
            background-color: #d4edda;
            color: #155724;
        }
        .status-rejected {
            background-color: #f8d7da;
            color: #721c24;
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
                <li class="nav-item"><a class="nav-link active" href="/applications/my-applications">My Applications</a></li>
                <li class="nav-item"><a class="nav-link" href="/user/dashboard">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="/logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container py-5">
    <h2 class="fw-bold text-primary mb-4">📋 My Applications</h2>

    <c:if test="${empty applications}">
        <div class="alert alert-info text-center py-5">
            <h5>No applications yet</h5>
            <p class="text-muted">You haven't applied for any jobs yet. Start exploring opportunities!</p>
            <a href="/jobs" class="btn btn-primary mt-3">Browse Jobs</a>
        </div>
    </c:if>

    <c:forEach var="app" items="${applications}">
        <div class="application-card">
            <div class="row align-items-center">
                <div class="col-md-9">
                    <h5 class="fw-bold mb-1">${app.job.title}</h5>
                    <p class="text-muted mb-2">
                        <strong>🏢</strong> ${app.job.company} | 
                        <strong>📍</strong> ${app.job.location} | 
                        <strong>💼</strong> ${app.job.jobType}
                    </p>
                    <p class="small mb-2">
                        <strong>Applied on:</strong> ${app.appliedAt}
                    </p>
                    <p class="small text-muted">
                        <strong>Cover Letter:</strong> ${app.coverLetter}
                    </p>
                </div>
                <div class="col-md-3 text-md-end">
                    <span class="status-badge status-${app.status.toLowerCase()}">${app.status}</span>
                    <br><br>
                    <form action="/applications/delete/${app.id}" method="post" style="display: inline;">
                        <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to withdraw this application?')">
                            Withdraw
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
