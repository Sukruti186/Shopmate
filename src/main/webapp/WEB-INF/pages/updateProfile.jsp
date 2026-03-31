<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Update Profile</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/profile.css">

</head>

<body>

<div class="update-container">

<h2>Update Profile</h2>

<form action="/profile" method="post">

<input type="hidden" name="id" value="${customer.id}">

<div class="form-group">
<label>Name</label>
<input type="text" name="name" value="${customer.name}">
</div>

<div class="form-group">
<label>Email</label>
<input type="email" name="email" value="${customer.email}">
</div>

<div class="form-group">
<label>Mobile</label>
<input type="text" name="mobile" value="${customer.mobile}">
</div>

<div class="form-group">
<label>Username</label>
<input type="text" name="username" value="${customer.username}">
</div>

<div class="form-group">
<label>Address</label>
<textarea name="address">${customer.address}</textarea>
</div>

<button type="submit" class="update-btn">Update Profile</button>

</form>

</div>

</body>
</html>