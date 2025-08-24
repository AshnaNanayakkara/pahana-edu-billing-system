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
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f9fafb;
        margin: 0;
        padding: 0;
    }

    h2 {
        text-align: center;
        padding: 20px;
        margin: 0;
        background: #1e3a8a;
        color: #fff;
        font-size: 26px;
    }

    .container {
        width: 90%;
        margin: 30px auto;
        background: #fff;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }

    th, td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #d1d5db;
    }

    th {
        background: #2563eb;
        color: white;
    }

    tr:nth-child(even) { background: #f3f4f6; }
    tr:hover { background: #e0f2fe; transition: 0.2s; }

    .btn-delete {
        background: #dc2626;
        color: white;
        padding: 6px 12px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 500;
    }

    .btn-delete:hover {
        background: #b91c1c;
    }

    .back-btn {
        display: block;
        width: 200px;
        text-align: center;
        margin: 20px auto;
        padding: 10px;
        background: #2563eb;
        color: white;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 500;
    }

    .back-btn:hover { background: #1e40af; }
</style>
</head>
<body>

<h2>👥 Registered Users</h2>

<div class="container">
    <table>
        <thead>
            <tr>
                <th>ID</th><th>Name</th><th>Email</th><th>NIC</th>
                <th>Mobile</th><th>Address</th><th>Action</th>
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
                       class="btn-delete"
                       onclick="return confirm('Are you sure you want to delete this user?');">🗑 Delete</a>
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

    <a href="adminHome.jsp" class="back-btn">⬅ Back to Dashboard</a>
</div>

</body>
</html>
