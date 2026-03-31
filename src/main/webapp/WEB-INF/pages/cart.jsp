<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

		<!DOCTYPE html>
		<html>

		<head>

			<meta charset="UTF-8">
			<title>ShopMate | Cart</title>

			<link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">

		</head>

		<body>

			<jsp:include page="header.jsp" />

			<div class="cart-container">

				<h2>Your Shopping Cart</h2>

				<table class="cart-table">

					<thead>
						<tr>
							<th>Image</th>
							<th>Product</th>
							<th>Category</th>
							<th>Price</th>
							<th>Action</th>
						</tr>
					</thead>

					<tbody>

						<c:forEach var="p" items="${cartProducts}">

							<tr>

								<td>
									<img src="${pageContext.request.contextPath}/images/${p.imagepath}"
										class="product-img">
								</td>

								<td>${p.pname}</td>

								<td>${p.category}</td>

								<td>₹${p.price}</td>

								<td>
									<a href="${pageContext.request.contextPath}/remove-cart/${p.pid}"
										class="remove-btn">
										Remove
									</a>
								</td>

							</tr>

						</c:forEach>

					</tbody>

				</table>

				<div class="cart-total">

					<h3>Total Amount : ₹${totalAmount}</h3>

					<a href="${pageContext.request.contextPath}/bill" class="checkout-btn">
						Proceed to Checkout
					</a>

				</div>

			</div>

			<jsp:include page="footer.jsp" />

		</body>

		</html>