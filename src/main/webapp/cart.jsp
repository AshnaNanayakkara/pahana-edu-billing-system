<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
</head>
<body>
<h1>Your Shopping Cart</h1>

<c:if test="${empty cart}">
    <p>Your cart is empty.</p>
</c:if>

<c:if test="${not empty cart}">
    <table border="1" cellpadding="10">
        <tr><th>Item</th><th>Price</th><th>Quantity</th></tr>
        <c:forEach var="item" items="${cart}">
            <tr>
                <td>${item.name}</td>
                <td>${item.price}</td>
                <td>${item.quantity}</td>
            </tr>
        </c:forEach>
    </table>
    <br>
    <form action="checkout" method="post">
        <button type="submit">Checkout</button>
    </form>
</c:if>

</body>
</html>
