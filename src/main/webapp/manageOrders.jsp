<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Orders</title>
</head>
<body>
<h1>Manage Orders</h1>

<c:if test="${empty allOrders}">
    <p>No orders found.</p>
</c:if>

<c:if test="${not empty allOrders}">
    <table border="1" cellpadding="10">
        <tr><th>Order ID</th><th>User</th><th>Date</th><th>Status</th><th>Action</th></tr>
        <c:forEach var="o" items="${allOrders}">
            <tr>
                <td>${o.id}</td>
                <td>${o.userId}</td>
                <td>${o.date}</td>
                <td>${o.status}</td>
                <td>
                    <a href="updateOrder?id=${o.id}&status=Approved">Approve</a> | 
                    <a href="updateOrder?id=${o.id}&status=Declined">Decline</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</c:if>

</body>
</html>
