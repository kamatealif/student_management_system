<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Send Alerts</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: #f4f7fb;
    font-family: 'Segoe UI', sans-serif;
}

/* Navbar */
.navbar {
    background: #1e3c72 !important;
    padding: 8px 16px;
}

.navbar-brand {
    font-size: 15px;
    font-weight: 600;
}

/* Card */
.card {
    margin-top: 18px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

/* Table */
th {
    background: #1a202c;
    color: white;
    font-size: 13px;
    text-align: center;
}

td {
    font-size: 13px;
    text-align: center;
    vertical-align: middle;
}

/* Button small */
.btn-sm {
    padding: 4px 10px;
    font-size: 12px;
}
</style>
</head>

<body>

<!-- 🔵 NAVBAR -->
<nav class="navbar navbar-dark">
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

                        <!-- ✅ Send Alert Button -->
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

<!-- Confirm Script -->
<script>
function confirmSend(name) {
    return confirm("Send WhatsApp alert to " + name + " ?");
}
</script>

</body>
</html>
