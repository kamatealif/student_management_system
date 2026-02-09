<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Students List</title>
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
	padding: 48px;
	color: #000000;
}

.search-box {
	border-radius: 16px;
	border: 2px solid #e5e5e5;
	padding: 16px 20px;
	font-size: 16px;
	background: #ffffff;
	color: #000000;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	width: 100%;
	max-width: 400px;
	font-family: inherit;
	font-weight: 500;
}

.search-box:focus {
	outline: none;
	border-color: #000000;
	box-shadow: 0 0 0 4px rgba(0, 0, 0, 0.08);
	background: #fafafa;
}

.search-box::placeholder {
	color: #999999;
	font-weight: 400;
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

.table tbody tr:last-child td {
	border-bottom: none;
}

.table tbody tr:hover {
	background: #fafafa;
	transform: scale(1.01);
	transition: all 0.2s;
}

.badge {
	display: inline-block;
	padding: 8px 16px;
	border-radius: 12px;
	font-size: 11px;
	font-weight: 700;
	border: 2px solid;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

.badge-safe {
	background: #ffffff;
	border-color: #000000;
	color: #000000;
}

.badge-risk {
	background: #f5f5f5;
	border-color: #666666;
	color: #000000;
}

.badge-fail {
	background: #000000;
	border-color: #000000;
	color: #ffffff;
}

.btn-sm {
	border-radius: 12px;
	font-size: 14px;
	padding: 12px 18px;
	font-weight: 700;
	text-decoration: none;
	display: inline-block;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	border: 2px solid;
	cursor: pointer;
	font-family: inherit;
	margin-right: 10px;
	letter-spacing: -0.01em;
}

.btn-success {
	background: #000000;
	color: #ffffff;
	border-color: #000000;
}

.btn-success:hover {
	background: #1a1a1a;
	border-color: #1a1a1a;
	color: #ffffff;
	transform: translateY(-2px);
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
}

.btn-danger {
	background: #000000;
	color: #ffffff;
	border-color: #000000;
}

.btn-danger:hover {
	background: #1a1a1a;
	border-color: #1a1a1a;
	color: #ffffff;
	transform: translateY(-2px);
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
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

.container {
	max-width: 1400px;
	margin: 0 auto;
	padding: 0 40px;
}

.mt-4 {
	margin-top: 48px;
}

.d-flex {
	display: flex;
}

.justify-content-between {
	justify-content: space-between;
}

.align-items-center {
	align-items: center;
}

.mb-3 {
	margin-bottom: 36px;
}

.mb-0 {
	margin-bottom: 0;
}

h4 {
	font-size: 28px;
	font-weight: 800;
	color: #000000;
	letter-spacing: -0.04em;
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

<script>
function searchStudent() {
	let input = document.getElementById("searchInput").value.toLowerCase();
	let rows = document.querySelectorAll("#studentTable tbody tr");

	rows.forEach(row => {
		let text = row.innerText.toLowerCase();
		row.style.display = text.includes(input) ? "" : "none";
	});
}
</script>

</head>

<body>

<nav class="navbar">
	<div class="container-fluid">
		<span class="navbar-brand">
			👥 Students List
		</span>

		<a href="dashboard" class="btn btn-light btn-sm">
			← Dashboard
		</a>
	</div>
</nav>

<div class="container mt-4">

	<div class="glass-card">

		<div class="d-flex justify-content-between align-items-center mb-3">
			<h4 class="mb-0">Student Records</h4>

			<input type="text"
			       id="searchInput"
			       class="search-box"
			       placeholder="🔍 Search student..."
			       onkeyup="searchStudent()">
		</div>

		<div class="table-responsive">
			<table class="table" id="studentTable">

				<thead>
					<tr>
						<th>Roll</th>
						<th>Name</th>
						<th>Dept</th>
						<th>Year</th>
						<th>Attendance</th>
						<th>Marks</th>
						<th>Status</th>
						<th>Action</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach var="s" items="${students}">
						<tr>
							<td>${s.rollNo}</td>
							<td>${s.name}</td>
							<td>${s.department}</td>
							<td>${s.year}</td>
							<td>${s.attendance}%</td>
							<td>${s.marks}</td>

							<td>
								<c:choose>
									<c:when test="${s.status == 'SAFE'}">
										<span class="badge badge-safe">SAFE</span>
									</c:when>
									<c:when test="${s.status == 'AT RISK'}">
										<span class="badge badge-risk">AT RISK</span>
									</c:when>
									<c:otherwise>
										<span class="badge badge-fail">FAIL</span>
									</c:otherwise>
								</c:choose>
							</td>

							<td>
								<a href="editStudent?rollNo=${s.rollNo}" class="btn btn-success btn-sm">
									✏️
								</a>

								<a href="deleteStudent?rollNo=${s.rollNo}"
								   class="btn btn-danger btn-sm"
								   onclick="return confirm('Delete this student?')">
									🗑️
								</a>
							</td>
						</tr>
					</c:forEach>
				</tbody>

			</table>
		</div>

	</div>

</div>

</body>
</html>
