<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Applicants - Jobify Pro</title>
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
        .job-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
        }
        .applicant-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            transition: all 0.3s;
        }
        .applicant-card:hover {
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
            transform: translateY(-3px);
        }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">🎯 Jobify Pro</a>
        <div class="ms-auto">
            <a href="/recruiter/dashboard" class="btn btn-outline-light btn-sm me-2">Dashboard</a>
            <a href="/logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-5">
    <!-- Job Header -->
    <div class="job-header">
        <h2 class="fw-bold mb-2">${job.title}</h2>
        <p class="mb-0">
            <strong>🏢</strong> ${job.company} | 
            <strong>📍</strong> ${job.location} | 
            <strong>💼</strong> ${job.jobType}
        </p>
    </div>

    <!-- Applicants Count -->
    <div class="alert alert-info mb-4">
        <h5>👥 Total Applicants: <strong>${appCount}</strong></h5>
    </div>

    <c:if test="${empty applicants}">
        <div class="alert alert-warning text-center py-5">
            <h5>No applicants yet</h5>
            <p class="text-muted">This job hasn't received any applications yet.</p>
        </div>
    </c:if>

    <!-- Applicants List -->
    <c:forEach var="applicant" items="${applicants}">
        <div class="applicant-card">
            <div class="row">
                <div class="col-md-9">
                    <h5 class="fw-bold mb-1">👤 ${applicant.candidate.username}</h5>
                    <p class="text-muted mb-2">
                        <small>
                            <strong>Applied on:</strong> ${applicant.appliedAt}<br>
                            <strong>Status:</strong> 
                            <span class="badge bg-info">${applicant.status}</span>
                        </small>
                    </p>
                    <p class="mb-2">
                        <strong>Cover Letter:</strong>
                    </p>
                    <p class="text-muted small">${applicant.coverLetter}</p>
                    <c:if test="${not empty applicant.resumePath}">
                        <p class="small">
                            <strong>📄 Resume:</strong> 
                            <a href="${applicant.resumePath}" target="_blank" class="btn btn-link btn-sm">Download Resume</a>
                        </p>
                    </c:if>
                </div>
                <div class="col-md-3 text-md-end">
                    <div class="btn-group-vertical w-100">
                        <a href="#" class="btn btn-success btn-sm mb-2">✓ Accept</a>
                        <a href="#" class="btn btn-danger btn-sm">✗ Reject</a>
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
</body>
</html>
            <c:otherwise>
                <tr>
                    <td colspan="4" class="text-center text-muted py-4">
                        No applicants yet for this job.
                    </td>
                </tr>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>

    <!-- Back Button -->
    <div class="mt-3">
        <a href="/jobs" class="btn btn-secondary">⬅ Back to Jobs</a>
    </div>
</div>
</body>
</html>
