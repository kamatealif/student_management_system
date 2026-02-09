<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Send Alerts</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	background: linear-gradient(135deg, #f5f5f5 0%, #ffffff 100%);
	font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
	min-height: 100vh;
}

.navbar {
	background: #000000 !important;
	border-bottom: 1px solid rgba(255, 255, 255, 0.1);
	padding: 24px 0;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.navbar-brand {
	font-size: 22px;
	font-weight: 800;
	color: #ffffff;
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

.card {
	margin-top: 48px;
	border-radius: 32px;
	border: 1px solid rgba(0, 0, 0, 0.08);
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.06), 0 8px 24px rgba(0, 0, 0, 0.04);
	background: #ffffff;
	overflow: hidden;
}

.card-body {
	padding: 48px;
}

.table {
	width: 100%;
	border-collapse: separate;
	border-spacing: 0;
	color: #000000;
}

.table-bordered {
	border: 1px solid rgba(0, 0, 0, 0.08);
	border-radius: 16px;
	overflow: hidden;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
}

.table-bordered th,
.table-bordered td {
	border: 1px solid #e5e5e5;
}

.table-bordered th {
	border-bottom: 2px solid #000000;
	background: #000000;
}

.table-hover tbody tr:hover {
	background: #fafafa;
	transform: scale(1.01);
	transition: all 0.2s;
}

th {
	background: #000000;
	color: #ffffff;
	font-size: 11px;
	text-align: left;
	font-weight: 800;
	padding: 20px 24px;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

td {
	font-size: 15px;
	text-align: left;
	vertical-align: middle;
	padding: 20px 24px;
	color: #000000;
	font-weight: 500;
}

.table tbody tr:last-child td {
	border-bottom: none;
}

.btn-sm {
	padding: 14px 28px;
	font-size: 14px;
	font-weight: 700;
	border-radius: 16px;
	text-decoration: none;
	display: inline-block;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	border: 2px solid;
	cursor: pointer;
	font-family: inherit;
	letter-spacing: 0.1em;
	text-transform: uppercase;
}

.btn-danger {
	background: #000000;
	color: #ffffff;
	border-color: #000000;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.btn-danger:hover {
	background: #1a1a1a;
	border-color: #1a1a1a;
	color: #ffffff;
	transform: translateY(-2px);
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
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

.text-center {
	text-align: center;
}

.text-success {
	color: #000000;
	font-weight: 600;
}

.fw-semibold {
	font-weight: 700;
}

.mb-0 {
	margin-bottom: 0;
}

</style>
</head>

<body>

<nav class="navbar">
	<div class="container-fluid">
		<span class="navbar-brand">
			🚨 Send Alerts — At Risk Students
		</span>

		<a href="dashboard" class="btn btn-light btn-sm">
			Dashboard
		</a>
	</div>
</nav>

<div class="container">

	<div class="card">
		<div class="card-body">

			<table class="table table-bordered table-hover mb-0">
				<thead>
					<tr>
						<th>Roll No</th>
						<th>Name</th>
						<th>Department</th>
						<th>Attendance</th>
						<th>Marks</th>
						<th>Action</th>
					</tr>
				</thead>

				<tbody>

				<c:forEach var="s" items="${alertsList}">
					<tr>
						<td>${s.rollNo}</td>
						<td>${s.name}</td>
						<td>${s.department}</td>
						<td>${s.attendance}%</td>
						<td>${s.marks}</td>

						<td>
							<a href="sendAlert?rollNo=${s.rollNo}"
							   class="btn btn-danger btn-sm"
							   onclick="return confirmSend('${s.name}')">
								Send Alert
							</a>
						</td>
					</tr>
				</c:forEach>

				<c:if test="${empty alertsList}">
					<tr>
						<td colspan="6" class="text-center text-success fw-semibold">
							✅ No at-risk students — No alerts required
						</td>
					</tr>
				</c:if>

				</tbody>
			</table>

		</div>
	</div>

</div>

<script>
function confirmSend(name) {
	return confirm("Send WhatsApp alert to " + name + " ?");
}
</script>

</body>
</html>
