<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ShopMate | Checkout</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/shop.css">
</head>

<body>

<jsp:include page="header.jsp"/>

<div class="shop-container">

    <h2>🧾 Order Summary</h2>

    <table class="shop-table">
        <thead>
            <tr>
                <th>Image</th>
                <th>Product</th>
                <th>Category</th>
                <th>Price</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="p" items="${billProducts}">
                <c:if test="${p != null}">
                    <tr>
                        <td>
                            <img src="${pageContext.request.contextPath}/images/${p.imagepath}" class="product-img">
                        </td>
                        <td>${p.pname}</td>
                        <td>${p.category}</td>
                        <td>₹${p.price}</td>
                    </tr>
                </c:if>
            </c:forEach>
        </tbody>
    </table>

    <div class="total-section">
        <h3>Total Amount: ₹${totalAmount}</h3>
        <button class="pay-btn">Proceed to Pay</button>
    </div>

</div>

<jsp:include page="footer.jsp"/>

</body>
</html>