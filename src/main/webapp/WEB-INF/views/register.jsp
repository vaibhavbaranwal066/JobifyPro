<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Jobify Pro | Register</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #bbdefb, #90caf9);
            font-family: 'Poppins', sans-serif;
        }
        .register-container {
            max-width: 450px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 35px;
            margin-top: 70px;
        }
        .btn-custom {
            background-color: #1565c0;
            color: #fff;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background-color: #0d47a1;
        }
        h2 {
            font-weight: 600;
        }
    </style>
</head>
<body>
<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="register-container animate__animated animate__fadeInUp">
        <h2 class="text-center mb-4">Create Account 🚀</h2>
        <form action="/saveUser" method="post">
            <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" name="username" class="form-control" required />
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required />
            </div>
            <div class="mb-3">
                <label class="form-label">Select Role</label>
                <select name="role" class="form-select" required>
                    <option value="">-- Select Role --</option>
                    <option value="CANDIDATE">Candidate / Job Seeker</option>
                    <option value="RECRUITER">Recruiter</option>
                    <option value="ADMIN">Admin</option>
                </select>
            </div>
            <button type="submit" class="btn btn-custom w-100">Register</button>
        </form>
        <div class="text-center mt-3">
            <small>Already have an account? <a href="/login">Login</a></small>
        </div>
    </div>
</div>
</body>
</html>
