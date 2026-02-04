<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post Job - Jobify Pro</title>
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
        <h2 class="mb-4 text-primary fw-bold">
            <c:if test="${job.id == null}">📝 Post a New Job</c:if>
            <c:if test="${job.id != null}">✏️ Edit Job</c:if>
        </h2>
        
        <form action="/jobs" method="post">
            <input type="hidden" name="id" value="${job.id}" />

            <div class="mb-3">
                <label class="form-label fw-bold">Job Title *</label>
                <input type="text" name="title" class="form-control" value="${job.title}" placeholder="e.g., Senior Java Developer" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Company Name *</label>
                <input type="text" name="company" class="form-control" value="${job.company}" placeholder="e.g., Acme Corporation" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Location *</label>
                <input type="text" name="location" class="form-control" value="${job.location}" placeholder="e.g., Bangalore, India" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Job Type *</label>
                <select name="jobType" class="form-select" required>
                    <option value="">-- Select Job Type --</option>
                    <option value="Full-time" ${job.jobType == 'Full-time' ? 'selected' : ''}>Full-time</option>
                    <option value="Part-time" ${job.jobType == 'Part-time' ? 'selected' : ''}>Part-time</option>
                    <option value="Contract" ${job.jobType == 'Contract' ? 'selected' : ''}>Contract</option>
                    <option value="Internship" ${job.jobType == 'Internship' ? 'selected' : ''}>Internship</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Salary (Optional)</label>
                <input type="text" name="salary" class="form-control" value="${job.salary}" placeholder="e.g., 5-7 LPA">
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Job Description *</label>
                <textarea name="description" class="form-control" rows="6" placeholder="Describe the job responsibilities, requirements, and benefits..." required>${job.description}</textarea>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary btn-lg flex-grow-1">
                    <c:if test="${job.id == null}">💾 Post Job</c:if>
                    <c:if test="${job.id != null}">💾 Update Job</c:if>
                </button>
                <a href="/jobs" class="btn btn-secondary btn-lg">⬅ Back</a>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
