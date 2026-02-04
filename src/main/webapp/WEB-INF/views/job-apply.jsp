<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Job - Jobify Pro</title>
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
        .form-container {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            max-width: 700px;
        }
        .job-info {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
        }
        .form-label {
            font-weight: 600;
            color: #333;
        }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">🎯 Jobify Pro</a>
        <div class="ms-auto">
            <a href="/logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-5">
    <div class="form-container mx-auto">
        <!-- Job Details -->
        <div class="job-info">
            <h3 class="mb-3 fw-bold">${job.title}</h3>
            <div class="row">
                <div class="col-md-4">
                    <small>🏢 Company</small>
                    <p class="mb-0">${job.company}</p>
                </div>
                <div class="col-md-4">
                    <small>📍 Location</small>
                    <p class="mb-0">${job.location}</p>
                </div>
                <div class="col-md-4">
                    <small>💼 Type</small>
                    <p class="mb-0">${job.jobType}</p>
                </div>
            </div>
        </div>

        <!-- Application Form -->
        <h2 class="mb-4 text-primary fw-bold">📝 Apply Now</h2>
        
        <form action="/applications/apply" method="post" enctype="multipart/form-data">
            <input type="hidden" name="jobId" value="${job.id}" />

            <!-- Cover Letter -->
            <div class="mb-4">
                <label class="form-label">Cover Letter *</label>
                <textarea name="coverLetter" class="form-control" rows="6"
                          placeholder="Tell the recruiter why you're a great fit for this role..." required></textarea>
                <small class="text-muted">Write a compelling cover letter highlighting your skills and experience.</small>
            </div>

            <!-- Resume Upload -->
            <div class="mb-4">
                <label class="form-label">Upload Resume *</label>
                <div class="input-group mb-2">
                    <input type="file" name="resumeFile" class="form-control" accept=".pdf,.doc,.docx" required id="resumeInput">
                </div>
                <small class="text-muted">📄 Accepted formats: PDF, DOC, DOCX | Max size: 5MB</small>
            </div>

            <!-- Submit Buttons -->
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary btn-lg flex-grow-1">
                    🚀 Submit Application
                </button>
                <a href="/jobs" class="btn btn-secondary btn-lg">⬅ Back</a>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
