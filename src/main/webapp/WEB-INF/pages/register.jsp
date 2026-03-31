<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>ShopMate | Customer Register</title>

<!-- External CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">

</head>

<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<div class="register-container">

<h2>Create New Account</h2>

<form action="/registerCustomer" method="post">

<div class="form-group">
<label>Full Name</label>
<input type="text" name="name" placeholder="Enter Full Name" required>
</div>

<div class="form-group">
<label>Email</label>
<input type="email" name="email" placeholder="Enter Email" required>
</div>

<div class="form-group">
<label>Mobile Number</label>
<input type="text" name="mobile" placeholder="Enter Mobile Number" required>
</div>

<div class="form-group">
<label>Username</label>
<input type="text" name="username" placeholder="Create Username" required>
</div>

<div class="form-group">
<label>Password</label>
<input type="password" name="password" placeholder="Create Password" required>
</div>

<div class="form-group">
<label>Address</label>
<textarea name="address" placeholder="Enter Address"></textarea>
</div>

<button type="submit" class="register-btn">Register</button>

</form>

<p class="login-link">
Already have an account?
<a href="${pageContext.request.contextPath}/login">Login Here</a>
</p>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>