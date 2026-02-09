<%@ page language="java" contentType="text/html; charset=UTF-8" 
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

<style>

/* ===== BACKGROUND IMAGE ===== */
body {
	min-height: 100vh;
	background: url("https://images.unsplash.com/photo-1523580494863-6f3031224c94") no-repeat center center/cover;
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: 'Segoe UI', sans-serif;
}

body::before {
	content: "";
	position: fixed;
	inset: 0;
	background: rgba(15,23,42,0.65);
	z-index: -1;
}

/* ===== GLASS LOGIN CARD ===== */
.login-card {
	width: 400px;
	padding: 34px;
	border-radius: 18px;
	background: rgba(255,255,255,0.18);
	backdrop-filter: blur(16px);
	box-shadow: 0 15px 35px rgba(0,0,0,0.35);
	color: white;
}

/* ===== TITLE ===== */
.login-title {
	text-align: center;
	font-weight: 700;
	font-size: 24px;
	margin-bottom: 6px;
}

.login-sub {
	text-align: center;
	font-size: 13px;
	opacity: 0.9;
	margin-bottom: 22px;
}

/* ===== INPUT ===== */
.form-control {
	background: rgba(255,255,255,0.85);
	border-radius: 10px;
	padding: 10px 12px;
	font-size: 14px;
}

.form-label {
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 4px;
}

/* ===== BUTTON ===== */
.btn-login {
	width: 100%;
	border-radius: 12px;
	font-weight: 600;
	padding: 10px;
	font-size: 15px;
}

/* ===== ICON BOX ===== */
.icon-circle {
	width: 64px;
	height: 64px;
	border-radius: 50%;
	background: rgba(255,255,255,0.25);
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0 auto 12px auto;
	font-size: 26px;
}

</style>

</head>

<body>

<div class="login-card">

	<div class="icon-circle">
		<i class="fa fa-user-shield"></i>
	</div>

	<div class="login-title">
		Student System
	</div>

	<div class="login-sub">
		Management & Prediction Portal
	</div>

	<form action="doLogin" method="post">

		<div class="mb-3">
			<label class="form-label">Username</label>
			<input type="text" name="username" class="form-control" required>
		</div>

		<div class="mb-3">
			<label class="form-label">Password</label>
			<input type="password" name="password" class="form-control" required>
		</div>

		<c:if test="${not empty error}">
			<div class="alert alert-danger p-2 text-center">
				${error}
			</div>
		</c:if>

		<button class="btn btn-primary btn-login">
			<i class="fa fa-right-to-bracket"></i>
			Login
		</button>

	</form>

</div>

</body>
</html>
