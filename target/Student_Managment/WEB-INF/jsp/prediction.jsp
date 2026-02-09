<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Prediction Report</title>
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
	background: #000000 !important;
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
	padding: 48px;
	color: #000000;
}

.table {
	color: #000000;
	width: 100%;
	border-collapse: separate;
	border-spacing: 0;
}

.table thead {
	background: #000000;
}

.table th {
	border: none;
	font-size: 11px;
	font-weight: 800;
	padding: 20px 24px;
	text-align: left;
	color: #ffffff;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

.table th:first-child {
	border-radius: 16px 0 0 0;
}

.table th:last-child {
	border-radius: 0 16px 0 0;
}

.table td {
	border-bottom: 1px solid #e5e5e5;
	font-size: 15px;
	padding: 20px 24px;
	color: #000000;
	font-weight: 500;
}

.table tbody tr:hover {
	background: #fafafa;
	transform: scale(1.01);
	transition: all 0.2s;
}

.table tbody tr:last-child td {
	border-bottom: none;
}

.badge {
	display: inline-block;
	padding: 8px 16px;
	border-radius: 12px;
	font-size: 11px;
	font-weight: 700;
	border: 2px solid #000000;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

.badge-risk {
	background: #000000;
	border-color: #000000;
	color: #ffffff;
}

.alert {
	padding: 28px 32px;
	border-radius: 16px;
	font-size: 16px;
	border: 2px solid #000000;
	font-weight: 600;
	background: #ffffff;
}

.alert-success {
	border-color: #000000;
	color: #000000;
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
	max-width: 1400px;
	margin: 0 auto;
	padding: 0 40px;
}

.mt-4 {
	margin-top: 48px;
}

.mb-4 {
	margin-bottom: 48px;
}

.mt-3 {
	margin-top: 32px;
}

.text-center {
	text-align: center;
}

h4 {
	font-size: 32px;
	font-weight: 800;
	color: #000000;
	letter-spacing: -0.05em;
	line-height: 1.2;
}

.table-responsive {
	overflow-x: auto;
	-webkit-overflow-scrolling: touch;
	border-radius: 16px;
	border: 1px solid rgba(0, 0, 0, 0.08);
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
}

</style>
</head>

<body>

<nav class="navbar">
	<div class="container-fluid">
		<span class="navbar-brand">
			⚠️ Prediction Report
		</span>

		<a href="dashboard" class="btn btn-light btn-sm">
			← Dashboard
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
