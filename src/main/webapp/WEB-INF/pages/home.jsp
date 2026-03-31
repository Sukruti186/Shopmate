<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopMate | Home</title>

<!-- External CSS -->
<link rel="stylesheet" href="css/style.css">

</head>
<body>

<jsp:include page="header.jsp"/>

<div class="home-container">

<h1>Welcome to ShopMate</h1>

<p>Your one stop destination for online shopping</p>
<div class="home-buttons">

<a href="products" class="shop-btn">Start Shopping</a>

<a href="/" class="dashboard-btn">Go to Dashboard</a>

</div>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>