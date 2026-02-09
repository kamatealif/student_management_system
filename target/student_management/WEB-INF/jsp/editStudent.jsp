<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body {
    min-height: 100vh;
    background: url("https://images.unsplash.com/photo-1523580494863-6f3031224c94") no-repeat center center/cover;
    font-family: 'Segoe UI', sans-serif;
}

body::before {
    content: "";
    position: fixed;
    inset: 0;
    background: rgba(15,23,42,0.65);
    z-index: -1;
}

/* NAVBAR */
.navbar {
    background: rgba(0,0,0,0.55);
    backdrop-filter: blur(6px);
}

.navbar-brand {
    color: white !important;
    font-weight: 600;
}

/* GLASS CARD */
.glass-card {
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(16px);
    border-radius: 18px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.25);
    padding: 28px;
    color: white;
}

/* TITLE */
.form-title {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    margin-bottom: 20px;
}

/* INPUTS */
.form-control {
    border-radius: 10px;
    border: none;
    padding: 10px 12px;
}

.form-control:focus {
    box-shadow: 0 0 0 3px rgba(59,130,246,0.35);
}

/* LABEL */
.form-label {
    font-weight: 600;
    font-size: 14px;
}

/* BUTTONS */
.btn-update {
    background: linear-gradient(135deg,#2563eb,#60a5fa);
    border: none;
    border-radius: 10px;
    padding: 10px 18px;
    font-weight: 600;
}

.btn-update:hover {
    filter: brightness(1.1);
}

.container {
    max-width: 720px;
}

</style>

</head>
<body>

<nav class="navbar navbar-dark">
    <div class="container-fluid">
        <span class="navbar-brand">Student Management</span>
        <a href="dashboard" class="btn btn-light btn-sm">Dashboard</a>
    </div>
</nav>

<div class="container mt-5">

    <div class="glass-card">

        <div class="form-title">
            Update Student
        </div>

        <form action="updateStudent" method="post">

            <input type="hidden" name="rollNo" value="${student.rollNo}">

            <div class="row g-3">

                <div class="col-md-6">
                    <label class="form-label">Name</label>
                    <input type="text" name="name"
                           value="${student.name}"
                           class="form-control" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Department</label>
                    <input type="text" name="department"
                           value="${student.department}"
                           class="form-control" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Year</label>
                    <input type="number" name="year"
                           value="${student.year}"
                           class="form-control" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Attendance (%)</label>
                    <input type="number" name="attendance"
                           value="${student.attendance}"
                           class="form-control" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Marks</label>
                    <input type="number" name="marks"
                           value="${student.marks}"
                           class="form-control" required>
                </div>

            </div>

            <div class="text-center mt-4">
                <button class="btn btn-update me-2">
                    Update Student
                </button>
                <a href="viewStudents" class="btn btn-secondary">
                    Back
                </a>
            </div>

        </form>

    </div>

</div>

</body>
</html>
