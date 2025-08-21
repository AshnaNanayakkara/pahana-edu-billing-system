<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order History</title>
</head>
<body>
<h1>Your Order History</h1>

<c:if test="${empty orders}">
    <p>No orders yet.</p>
</c:if>

<c:if test="${not empty orders}">
    <table border="1" cellpadding="10">
        <tr><th>Order ID</th><th>Date</th><th>Status</th></tr>
        <c:forEach var="o" items="${orders}">
            <tr>
                <td>${o.id}</td>
                <td>${o.date}</td>
                <td>${o.status}</td>
            </tr>
        </c:forEach>
    </table>
</c:if>

</body>
</html>
