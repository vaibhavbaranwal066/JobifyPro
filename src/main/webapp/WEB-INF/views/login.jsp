<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Jobify Pro | Login</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #e3f2fd, #bbdefb);
            font-family: 'Poppins', sans-serif;
        }
        .login-container {
            max-width: 420px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 35px;
            margin-top: 80px;
        }
        .btn-custom {
            background-color: #1976d2;
            color: #fff;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background-color: #0d47a1;
        }
        h2 {
            font-weight: 600;
        }
        .fadeIn {
            animation: fadeIn 1s ease;
        }
    </style>
</head>
<body>
<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="login-container animate__animated animate__fadeInDown">
        <h2 class="text-center mb-4">Welcome Back 👋</h2>
    <form method="post" action="/perform_login">
            <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" class="form-control" name="username" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" class="form-control" name="password" required>
            </div>
            <button class="btn btn-custom w-100">Sign In</button>
        </form>

        <div class="text-center mt-3">
            <small>Don’t have an account? <a href="/register">Register</a></small>
        </div>

        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger mt-3">Invalid username or password.</div>
        <% } else if (request.getParameter("logout") != null) { %>
            <div class="alert alert-success mt-3">You have been logged out successfully.</div>
        <% } %>
    </div>
</div>
</body>
</html>
