<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Students List</title>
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
	background: rgba(0,0,0,0.55);
	backdrop-filter: blur(6px);
}

.navbar-brand {
	color: white !important;
	font-weight: 600;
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

/* ===== SEARCH ===== */
.search-box {
	border-radius: 10px;
	border: none;
	padding: 10px 14px;
	font-size: 14px;
}

/* ===== TABLE ===== */
.table {
	color: white;
}

.table thead {
	background: rgba(37,99,235,0.85);
}

.table th {
	border: none;
	font-size: 14px;
}

.table td {
	border-color: rgba(255,255,255,0.15);
	font-size: 14px;
}

.table tbody tr:hover {
	background: rgba(255,255,255,0.08);
}

/* ===== STATUS BADGES ===== */
.badge-safe {
	background: #16a34a;
}

.badge-risk {
	background: #f59e0b;
}

.badge-fail {
	background: #dc2626;
}

/* ===== BUTTONS ===== */
.btn-sm {
	border-radius: 8px;
	font-size: 12px;
	padding: 5px 10px;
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

<nav class="navbar navbar-dark">
	<div class="container-fluid">
		<span class="navbar-brand">
			<i class="fa-solid fa-users"></i> Students List
		</span>

		<a href="dashboard" class="btn btn-light btn-sm">
			<i class="fa fa-arrow-left"></i> Dashboard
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
			       placeholder="Search student..."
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
									<i class="fa fa-pen"></i>
								</a>

								<a href="deleteStudent?rollNo=${s.rollNo}"
								   class="btn btn-danger btn-sm"
								   onclick="return confirm('Delete this student?')">
									<i class="fa fa-trash"></i>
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
