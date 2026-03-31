<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopMate - Welcome</title>

<!-- External CSS -->
<link rel="stylesheet" href="css/styles.css">

</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<!-- Welcome Section -->

<section class="welcome-section">

<h1>Welcome to the ShopMate Website</h1>

<p>
Discover the latest fashion trends, accessories, and lifestyle products 
specially curated for you.
</p>

<div class="welcome-buttons">

<a href="/login" class="login-btn">Login First</a>
</div>

</section>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>