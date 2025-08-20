<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.pahanaEdu.registration.User" %>
<%
    if (session.getAttribute("adminName") == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
    List<User> usersList = (List<User>) request.getAttribute("usersList");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Users</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2 class="mb-4 text-center text-primary">Registered Users</h2>

    <table class="table table-bordered table-hover bg-white">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>NIC</th>
                <th>Mobile</th>
                <th>Address</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <% if (usersList != null && !usersList.isEmpty()) {
               for (User u : usersList) { %>
            <tr>
                <td><%= u.getId() %></td>
                <td><%= u.getUname() %></td>
                <td><%= u.getUemail() %></td>
                <td><%= u.getUnic() %></td>
                <td><%= u.getUmobile() %></td>
                <td><%= u.getUaddress() %></td>
                <td>
                    <a href="DeleteUserServlet?id=<%= u.getId() %>" 
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
                </td>
            </tr>
        <%   } 
           } else { %>
            <tr>
                <td colspan="7" class="text-center">No users found.</td>
            </tr>
        <% } %>
        </tbody>
    </table>

    <a href="adminHome.jsp" class="btn btn-secondary mt-3">Back to Dashboard</a>
</div>
</body>
</html>
