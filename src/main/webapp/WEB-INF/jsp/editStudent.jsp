<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	background: linear-gradient(135deg, #f5f5f5 0%, #ffffff 100%);
	font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
}

.navbar {
	background: #000000;
	border-bottom: 1px solid rgba(255, 255, 255, 0.1);
	padding: 24px 0;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.navbar-brand {
	color: #ffffff;
	font-weight: 800;
	font-size: 22px;
	letter-spacing: -0.04em;
}

.container-fluid {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 0 40px;
	max-width: 1400px;
	margin: 0 auto;
}

.glass-card {
	background: #ffffff;
	border: 1px solid rgba(0, 0, 0, 0.08);
	border-radius: 32px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.06), 0 8px 24px rgba(0, 0, 0, 0.04);
	padding: 56px;
	color: #000000;
}

.form-title {
	text-align: center;
	font-size: 38px;
	font-weight: 800;
	margin-bottom: 48px;
	letter-spacing: -0.05em;
	color: #000000;
	line-height: 1.1;
}

.form-control {
	border-radius: 16px;
	border: 2px solid #e5e5e5;
	padding: 16px 20px;
	font-size: 16px;
	background: #ffffff;
	color: #000000;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	width: 100%;
	font-family: inherit;
	font-weight: 500;
}

.form-control:focus {
	outline: none;
	border-color: #000000;
	box-shadow: 0 0 0 4px rgba(0, 0, 0, 0.08);
	background: #fafafa;
}

.form-label {
	font-weight: 700;
	font-size: 12px;
	color: #000000;
	margin-bottom: 12px;
	display: block;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

.btn-update {
	background: #000000;
	color: #ffffff;
	border: 2px solid #000000;
	border-radius: 16px;
	padding: 18px 40px;
	font-weight: 700;
	font-size: 14px;
	cursor: pointer;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	font-family: inherit;
	letter-spacing: 0.1em;
	text-transform: uppercase;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.btn-update:hover {
	background: #1a1a1a;
	border-color: #1a1a1a;
	color: #ffffff;
	transform: translateY(-2px);
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
}

.btn-secondary {
	border-radius: 16px;
	padding: 18px 40px;
	font-weight: 700;
	font-size: 14px;
	background: #ffffff;
	color: #000000;
	border: 2px solid #000000;
	text-decoration: none;
	display: inline-block;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	font-family: inherit;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

.btn-secondary:hover {
	background: #000000;
	color: #ffffff;
	transform: translateY(-2px);
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.btn-light {
	background: #ffffff;
	color: #000000;
	border: 2px solid #ffffff;
	border-radius: 12px;
	padding: 12px 24px;
	font-size: 14px;
	font-weight: 600;
	text-decoration: none;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	font-family: inherit;
	letter-spacing: -0.01em;
}

.btn-light:hover {
	background: rgba(255, 255, 255, 0.1);
	color: #ffffff;
	transform: translateY(-2px);
}

.btn-sm {
	font-size: 14px;
	padding: 12px 24px;
}

.container {
	max-width: 1000px;
	margin: 0 auto;
	padding: 0 40px;
}

.mt-5 {
	margin-top: 56px;
}

.row {
	display: flex;
	flex-wrap: wrap;
	margin: 0 -20px;
}

.g-3 > * {
	padding: 0 20px;
}

.col-md-6 {
	flex: 0 0 auto;
	width: 100%;
	margin-bottom: 28px;
}

@media (min-width: 768px) {
	.col-md-6 {
		width: 50%;
		margin-bottom: 28px;
	}
}

.mb-3 {
	margin-bottom: 28px;
}

.mt-4 {
	margin-top: 48px;
}

.text-center {
	text-align: center;
}

.me-2 {
	margin-right: 20px;
}

</style>

</head>
<body>

<nav class="navbar">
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

				<div class="col-md-6 mb-3">
					<label class="form-label">Name</label>
					<input type="text" name="name"
						   value="${student.name}"
						   class="form-control" required>
				</div>

				<div class="col-md-6 mb-3">
					<label class="form-label">Department</label>
					<input type="text" name="department"
						   value="${student.department}"
						   class="form-control" required>
				</div>

				<div class="col-md-6 mb-3">
					<label class="form-label">Year</label>
					<input type="number" name="year"
						   value="${student.year}"
						   class="form-control" required>
				</div>

				<div class="col-md-6 mb-3">
					<label class="form-label">Attendance (%)</label>
					<input type="number" name="attendance"
						   value="${student.attendance}"
						   class="form-control" required>
				</div>

				<div class="col-md-6 mb-3">
					<label class="form-label">Marks</label>
					<input type="number" name="marks"
						   value="${student.marks}"
						   class="form-control" required>
				</div>

			</div>

			<div class="text-center mt-4">
				<button type="submit" class="btn btn-update me-2">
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
