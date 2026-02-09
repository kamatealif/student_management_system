<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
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
	font-weight: 800;
	font-size: 22px;
	color: #ffffff;
	letter-spacing: -0.04em;
}

.container {
	max-width: 1400px;
	margin: 0 auto;
	padding: 0 40px;
}

.main-panel {
	background: #ffffff;
	border: 1px solid rgba(0, 0, 0, 0.08);
	border-radius: 32px;
	padding: 56px;
	margin-top: 56px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.06), 0 8px 24px rgba(0, 0, 0, 0.04);
}

.dashboard-title {
	color: #000000;
	text-align: center;
	font-weight: 800;
	font-size: 42px;
	margin-bottom: 56px;
	letter-spacing: -0.05em;
	line-height: 1.1;
}

.card-box {
	height: 180px;
	border-radius: 24px;
	color: #ffffff;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
	text-decoration: none !important;
	font-weight: 700;
	font-size: 18px;
	border: 2px solid #000000;
	background: #000000;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
	position: relative;
	overflow: hidden;
}

.card-box::before {
	content: '';
	position: absolute;
	top: 0;
	left: -100%;
	width: 100%;
	height: 100%;
	background: rgba(255, 255, 255, 0.1);
	transition: left 0.5s;
}

.card-box:hover::before {
	left: 100%;
}

.card-box .icon {
	font-size: 48px;
	margin-bottom: 16px;
	position: relative;
	z-index: 1;
}

.card-box span:not(.icon) {
	position: relative;
	z-index: 1;
}

.card-box:hover {
	transform: translateY(-8px) scale(1.02);
	color: #000000;
	background: #ffffff;
	border-color: #000000;
	box-shadow: 0 16px 48px rgba(0, 0, 0, 0.2);
}

.stat-card {
	background: #ffffff;
	border: 2px solid #e5e5e5;
	border-radius: 24px;
	padding: 36px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
	transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
}

.stat-card:hover {
	transform: translateY(-6px);
	box-shadow: 0 12px 40px rgba(0, 0, 0, 0.12);
	border-color: #000000;
	background: #fafafa;
}

.stat-icon {
	font-size: 56px;
	opacity: 0.9;
}

.stat-text h4 {
	margin: 0;
	font-size: 12px;
	color: #666666;
	font-weight: 700;
	margin-bottom: 10px;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

.stat-text h2 {
	margin: 0;
	font-weight: 800;
	font-size: 42px;
	color: #000000;
	letter-spacing: -0.05em;
	line-height: 1;
}

.text-end {
	text-align: right;
}

.row {
	display: flex;
	flex-wrap: wrap;
	margin: 0 -20px;
}

.g-4 > * {
	padding: 0 20px;
}

.g-3 > * {
	padding: 0 20px;
}

.col-md-4, .col-md-6 {
	flex: 0 0 auto;
	width: 100%;
	margin-bottom: 32px;
}

@media (min-width: 768px) {
	.col-md-4 {
		width: 33.333333%;
		margin-bottom: 32px;
	}
	.col-md-6 {
		width: 50%;
		margin-bottom: 32px;
	}
}

.mb-4 {
	margin-bottom: 40px;
}

</style>
</head>

<body>

<nav class="navbar">
	<div class="container">
		<span class="navbar-brand">
			Smart Student Management & Prediction
		</span>
	</div>
</nav>

<div class="container">

	<div class="main-panel">

		<div class="dashboard-title">
			Dashboard
		</div>

		<!-- ACTION GRID -->
		<div class="row g-4 mb-4">

			<div class="col-md-6">
				<a href="addStudent" class="card-box">
					<span class="icon">➕</span>
					<span>Add Student</span>
				</a>
			</div>

			<div class="col-md-6">
				<a href="viewStudents" class="card-box">
					<span class="icon">👥</span>
					<span>View Students</span>
				</a>
			</div>

			<div class="col-md-6">
				<a href="prediction" class="card-box">
					<span class="icon">📊</span>
					<span>Reports</span>
				</a>
			</div>

			<div class="col-md-6">
				<a href="exportStudents" class="card-box">
					<span class="icon">📥</span>
					<span>Export CSV</span>
				</a>
			</div>

		</div>

		<!-- STATS -->
		<div class="row g-3">

			<div class="col-md-4">
				<div class="stat-card">
					<span class="stat-icon">🎓</span>
					<div class="stat-text text-end">
						<h4>Total Students</h4>
						<h2>${totalStudents}</h2>
					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card">
					<span class="stat-icon">⚠️</span>
					<div class="stat-text text-end">
						<h4>At Risk</h4>
						<h2>${atRiskStudents}</h2>
					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card">
					<span class="stat-icon">📅</span>
					<div class="stat-text text-end">
						<h4>Low Attendance</h4>
						<h2>${lowAttendanceStudents}</h2>
					</div>
				</div>
			</div>

		</div>

	</div>

</div>

</body>
</html>
