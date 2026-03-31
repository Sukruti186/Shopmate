<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>ShopMate | Customer Login</title>

<!-- External CSS -->
<link rel="stylesheet" href="css/styles.css">

</head>

<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<!-- Login Section -->

<div class="login-container">

<h2>Customer Login</h2>

<form action="/verify-login" method="post">

<div class="form-group">
<label>Username</label>
<input type="text" name="username" placeholder="Enter username" required>
</div>

<div class="form-group">
<label>Password</label>
<input type="password" name="password" placeholder="Enter password" required>
</div>
<a href="/dashboard" class="login-btn">Login</a>


</form>
<p class="register-text">
If you are new customer?
<a href="${pageContext.request.contextPath}/register">Register Here</a>
</p>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>