<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

<style>

body {
	min-height: 100vh;
	background: url("https://images.unsplash.com/photo-1523580494863-6f3031224c94") no-repeat center center/cover;
	font-family: 'Segoe UI', sans-serif;
}

/* dark overlay */
body::before {
	content: "";
	position: fixed;
	inset: 0;
	background: rgba(15,23,42,0.65);
	z-index: -1;
}

/* ===== NAVBAR ===== */
.navbar {
	background: rgba(0,0,0,0.55) !important;
	backdrop-filter: blur(6px);
}

.navbar-brand {
	font-weight: 600;
	font-size: 18px;
	color: #fff !important;
}

/* ===== MAIN GLASS PANEL ===== */
.main-panel {
	background: rgba(255,255,255,0.12);
	backdrop-filter: blur(14px);
	border-radius: 18px;
	padding: 28px;
	margin-top: 30px;
	box-shadow: 0 10px 30px rgba(0,0,0,0.25);
}

/* ===== TITLE ===== */
.dashboard-title {
	color: white;
	text-align: center;
	font-weight: 700;
	font-size: 26px;
	margin-bottom: 25px;
	letter-spacing: 1px;
}

/* ===== ACTION CARDS ===== */
.card-box {
	height: 110px;
	border-radius: 16px;
	color: white;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	transition: 0.25s;
	text-decoration: none !important;
	font-weight: 600;
	font-size: 15px;
	box-shadow: 0 6px 18px rgba(0,0,0,0.25);
}

.card-box i {
	font-size: 26px;
	margin-bottom: 8px;
}

.card-box:hover {
	transform: translateY(-6px) scale(1.03);
	color: white;
	filter: brightness(1.08);
}

/* gradients */
.bg-add { background: linear-gradient(135deg,#16a34a,#22c55e); }
.bg-view { background: linear-gradient(135deg,#2563eb,#3b82f6); }
.bg-predict { background: linear-gradient(135deg,#d97706,#f59e0b); }
.bg-export { background: linear-gradient(135deg,#0f766e,#14b8a6); }

/* ===== STAT CARDS ===== */
.stat-card {
	background: white;
	border-radius: 14px;
	padding: 18px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	box-shadow: 0 6px 18px rgba(0,0,0,0.15);
}

.stat-icon {
	font-size: 26px;
}

.stat-text h4 {
	margin: 0;
	font-size: 13px;
	color: #64748b;
}

.stat-text h2 {
	margin: 0;
	font-weight: 700;
	font-size: 22px;
}

/* spacing fix */
.container {
	max-width: 1000px;
}

</style>
</head>

<body>

<nav class="navbar navbar-dark">
	<div class="container-fluid">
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
				<a href="addStudent" class="card-box bg-add">
					<i class="fas fa-user-plus"></i>
					Add Student
				</a>
			</div>

			<div class="col-md-6">
				<a href="viewStudents" class="card-box bg-view">
					<i class="fas fa-users"></i>
					View Students
				</a>
			</div>

			<div class="col-md-6">
				<a href="prediction" class="card-box bg-predict">
					<i class="fas fa-chart-line"></i>
					Reports
				</a>
			</div>

			<div class="col-md-6">
				<a href="exportStudents" class="card-box bg-export">
					<i class="fas fa-file-csv"></i>
					Export CSV
				</a>
			</div>

		</div>

		<!-- STATS -->
		<div class="row g-3">

			<div class="col-md-4">
				<div class="stat-card">
					<i class="fas fa-user-graduate stat-icon text-primary"></i>
					<div class="stat-text text-end">
						<h4>Total Students</h4>
						<h2>${totalStudents}</h2>
					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card">
					<i class="fas fa-triangle-exclamation stat-icon text-warning"></i>
					<div class="stat-text text-end">
						<h4>At Risk</h4>
						<h2>${atRiskStudents}</h2>
					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card">
					<i class="fas fa-calendar-xmark stat-icon text-danger"></i>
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
