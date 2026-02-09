<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Prediction Report</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

<style>

/* ===== BACKGROUND ===== */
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

/* ===== NAVBAR ===== */
.navbar {
	background: rgba(0,0,0,0.55) !important;
	backdrop-filter: blur(6px);
}

/* ===== GLASS CARD ===== */
.glass-card {
	background: rgba(255,255,255,0.15);
	backdrop-filter: blur(16px);
	border-radius: 18px;
	box-shadow: 0 10px 30px rgba(0,0,0,0.25);
	padding: 24px;
	color: white;
}

/* ===== TABLE ===== */
.table {
	color: white;
}

.table thead {
	background: rgba(220,38,38,0.85);
}

.table td, .table th {
	border-color: rgba(255,255,255,0.15);
}

.table tbody tr:hover {
	background: rgba(255,255,255,0.08);
}

/* ===== BADGE ===== */
.badge-risk {
	background: #dc2626;
	font-size: 12px;
	padding: 6px 10px;
	border-radius: 8px;
}

</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark">
	<div class="container-fluid">
		<span class="navbar-brand">
			<i class="fa-solid fa-triangle-exclamation"></i>
			Prediction Report
		</span>

		<a href="dashboard" class="btn btn-light btn-sm">
			<i class="fa fa-arrow-left"></i> Dashboard
		</a>
	</div>
</nav>

<div class="container mt-4">

	<div class="glass-card">

		<h4 class="text-center mb-4">
			⚠️ At-Risk Students Prediction Report
		</h4>

		<div class="table-responsive">
			<table class="table">

				<thead>
					<tr>
						<th>Roll</th>
						<th>Name</th>
						<th>Dept</th>
						<th>Year</th>
						<th>Attendance %</th>
						<th>Marks</th>
						<th>Status</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="s" items="${riskList}">
						<tr>
							<td>${s.rollNo}</td>
							<td>${s.name}</td>
							<td>${s.department}</td>
							<td>${s.year}</td>
							<td>${s.attendance}</td>
							<td>${s.marks}</td>
							<td>
								<span class="badge badge-risk">
									AT RISK
								</span>
							</td>
						</tr>
					</c:forEach>
				</tbody>

			</table>
		</div>

		<c:if test="${empty riskList}">
			<div class="alert alert-success text-center mt-3">
				🎉 No students are at risk
			</div>
		</c:if>

	</div>

</div>

</body>
</html>
