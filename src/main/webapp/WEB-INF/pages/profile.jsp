<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>ShopMate | Profile</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/profile.css">

</head>

<body>

<jsp:include page="header.jsp"/>

<div class="profile-container">

<h2>Customer Profile</h2>

<form action="/profile" method="post" class="profile-form">

<input type="hidden" name="id" value="${customer.id}">

<div class="form-group">
<label>Full Name</label>
<input type="text" name="name" value="${customer.name}">
</div>

<div class="form-group">
<label>Email</label>
<input type="email" name="email" value="${customer.email}">
</div>

<div class="form-group">
<label>Mobile Number</label>
<input type="text" name="mobile" value="${customer.mobile}">
</div>

<div class="form-group">
<label>Username</label>
<input type="text" name="username" value="${customer.username}">
</div>

<div class="form-group">
<label>Address</label>
<input type="text" name="address" value="${customer.address}">
</div>

<div class="btn-group">
<button type="submit" class="update-btn">Update Profile</button>
</form>

<form action="/deleteCustomer" method="post">
<input type="hidden" name="id" value="${customer.id}">
<button type="submit" class="delete-btn">Delete Account</button>
</form>

</div>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>