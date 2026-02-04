<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Jobify Pro | Admin Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body {
            background: #e8f0fe;
            font-family: 'Poppins', sans-serif;
        }
        .navbar {
            background-color: #1565c0;
        }
        .navbar-brand {
            color: white !important;
            font-weight: 600;
        }
        .navbar-text {
            color: #fff;
            font-weight: 500;
        }
        .card {
            border-radius: 15px;
            transition: all 0.3s;
        }
        .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .btn-custom {
            background-color: #0d47a1;
            color: white;
        }
        .chart-card {
            border-radius: 15px;
            background: #fff;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark px-4">
    <a class="navbar-brand" href="#">Jobify Pro Admin</a>
    <span class="navbar-text ms-auto">Welcome, ${adminName} 👋</span>
    <div class="ms-3">
        <a href="/logout" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
</nav>

<div class="container mt-5 animate__animated animate__fadeInUp">
    <h3 class="fw-bold text-primary mb-4">📊 Admin Dashboard</h3>

    <!-- Summary Cards -->
    <div class="row g-4">
        <div class="col-md-3">
            <div class="card text-center p-3 shadow-sm">
                <h5>Total Users</h5>
                <p class="display-6 fw-semibold text-primary">${totalUsers}</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3 shadow-sm">
                <h5>Recruiters</h5>
                <p class="display-6 fw-semibold text-success">${totalRecruiters}</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3 shadow-sm">
                <h5>Candidates</h5>
                <p class="display-6 fw-semibold text-info">${totalCandidates}</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3 shadow-sm">
                <h5>Jobs</h5>
                <p class="display-6 fw-semibold text-warning">${totalJobs}</p>
            </div>
        </div>
        <div class="col-md-3 mt-4">
            <div class="card text-center p-3 shadow-sm">
                <h5>Applications</h5>
                <p class="display-6 fw-semibold text-danger">${totalApplications}</p>
            </div>
        </div>
    </div>

    <!-- Charts Section -->
    <div class="row mt-5">
        <div class="col-md-6">
            <div class="chart-card shadow p-4">
                <h5 class="text-center mb-3">User Role Distribution</h5>
                <canvas id="roleChart"></canvas>
            </div>
        </div>

        <div class="col-md-6">
            <div class="chart-card shadow p-4">
                <h5 class="text-center mb-3">Jobs per Recruiter</h5>
                <canvas id="jobChart"></canvas>
            </div>
        </div>
    </div>

    <!-- Actions -->
    <div class="mt-5 text-center">
        <button class="btn btn-custom me-2">➕ Post New Job</button>
        <button class="btn btn-outline-primary">📄 View Applicants</button>
    </div>
</div>

<!-- Chart.js Data -->
<script>
const roleData = {roleStats};
const jobData = {jobsPerRecruiter};

new Chart(document.getElementById('roleChart'), {
    type: 'pie',
    data: {
        labels: Object.keys(roleData),
        datasets: [{
            data: Object.values(roleData),
            backgroundColor: ['#36A2EB','#FF6384','#FFCE56','#4BC0C0']
        }]
    },
    options: { plugins: { legend: { position: 'bottom' } } }
});

new Chart(document.getElementById('jobChart'), {
    type: 'bar',
    data: {
        labels: Object.keys(jobData),
        datasets: [{
            label: 'Jobs Posted',
            data: Object.values(jobData),
            backgroundColor: '#4BC0C0'
        }]
    },
    options: {
        scales: { y: { beginAtZero: true } },
        plugins: { legend: { display: false } }
    }
});
</script>

</body>
</html>
