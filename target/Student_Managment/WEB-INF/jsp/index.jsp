<%@ page language="java" contentType="text/html; charset=UTF-8" 
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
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
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
	padding: 24px;
}

.login-card {
	width: 100%;
	max-width: 460px;
	padding: 64px 56px;
	border-radius: 32px;
	background: #ffffff;
	border: 1px solid rgba(0, 0, 0, 0.08);
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.08), 0 8px 24px rgba(0, 0, 0, 0.04);
	backdrop-filter: blur(10px);
}

.login-title {
	text-align: center;
	font-weight: 800;
	font-size: 36px;
	margin-bottom: 16px;
	color: #000000;
	letter-spacing: -0.05em;
	line-height: 1.1;
}

.login-sub {
	text-align: center;
	font-size: 16px;
	color: #666666;
	margin-bottom: 48px;
	font-weight: 400;
	line-height: 1.5;
}

.icon-circle {
	width: 80px;
	height: 80px;
	border-radius: 50%;
	background: #000000;
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0 auto 40px auto;
	font-size: 36px;
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
}

.form-label {
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 12px;
	color: #000000;
	display: block;
	letter-spacing: -0.01em;
	text-transform: uppercase;
	font-size: 12px;
}

.form-control {
	width: 100%;
	padding: 16px 20px;
	font-size: 16px;
	border: 2px solid #e5e5e5;
	border-radius: 16px;
	background: #ffffff;
	color: #000000;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	font-family: inherit;
	font-weight: 500;
}

.form-control:focus {
	outline: none;
	border-color: #000000;
	box-shadow: 0 0 0 4px rgba(0, 0, 0, 0.08);
	background: #fafafa;
}

.form-control::placeholder {
	color: #999999;
	font-weight: 400;
}

.mb-3 {
	margin-bottom: 28px;
}

.btn-login {
	width: 100%;
	padding: 18px 24px;
	font-size: 16px;
	font-weight: 700;
	border-radius: 16px;
	background: #000000;
	color: #ffffff;
	border: 2px solid #000000;
	cursor: pointer;
	transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 12px;
	font-family: inherit;
	letter-spacing: -0.01em;
	margin-top: 12px;
	text-transform: uppercase;
	font-size: 14px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.btn-login:hover {
	background: #1a1a1a;
	border-color: #1a1a1a;
	color: #ffffff;
	transform: translateY(-2px);
	box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
}

.btn-login:active {
	transform: translateY(0);
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
}

.alert {
	padding: 18px 24px;
	border-radius: 16px;
	font-size: 14px;
	margin-bottom: 28px;
	border: 2px solid;
	font-weight: 500;
	background: #ffffff;
}

.alert-danger {
	border-color: #000000;
	color: #000000;
	background: #fafafa;
}

.text-center {
	text-align: center;
}

.icon {
	font-size: 20px;
}

</style>

</head>

<body>

<div class="login-card">

	<div class="icon-circle">
		🔐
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
			<input type="text" name="username" class="form-control" required placeholder="Enter username">
		</div>

		<div class="mb-3">
			<label class="form-label">Password</label>
			<input type="password" name="password" class="form-control" required placeholder="Enter password">
		</div>

		<c:if test="${not empty error}">
			<div class="alert alert-danger text-center">
				${error}
			</div>
		</c:if>

		<button type="submit" class="btn btn-login">
			<span class="icon">→</span>
			Login
		</button>

	</form>

</div>

</body>
</html>
