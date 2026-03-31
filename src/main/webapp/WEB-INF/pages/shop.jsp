<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>ShopMate | Products</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/products.css">

</head>

<body>

<jsp:include page="header.jsp"/>

<h2 class="page-title">Our Products</h2>

<div class="product-grid">

<c:forEach items="${products}" var="p">

<div class="product-card">

<img src="${pageContext.request.contextPath}/images/${p.imagepath}" alt="product">

<h3>${p.pname}</h3>

<p class="category">${p.category}</p>

<p class="price">₹${p.price}</p>


<a href="${pageContext.request.contextPath}/add-to-cart/${p.pid}" class="cart-btn">
Add to Cart
</a>

</div>

</c:forEach>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>