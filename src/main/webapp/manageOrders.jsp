<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Orders</title>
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
        letter-spacing: 1px;
    }

    table {
        width: 90%;
        margin: 30px auto;
        border-collapse: collapse;
        background: #fff;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
    }

    th, td {
        padding: 14px;
        text-align: center;
    }

    th {
        background: #2563eb;
        color: white;
        font-size: 16px;
    }

    tr:nth-child(even) {
        background: #f3f4f6;
    }

    tr:hover {
        background: #e0f2fe;
        transition: 0.2s;
    }

    select {
        padding: 6px 8px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
    }

    input[type="submit"] {
        padding: 6px 14px;
        background: #16a34a;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 14px;
        font-weight: 500;
    }

    input[type="submit"]:hover {
        background: #15803d;
        transition: 0.2s;
    }

    .footer {
        text-align: center;
        margin-top: 40px;
        color: #6b7280;
        font-size: 14px;
    }

    .back-btn {
        position: fixed;
        bottom: 20px;
        right: 20px;
        background: #2563eb;
        color: #fff;
        border: none;
        border-radius: 50%;
        width: 55px;
        height: 55px;
        font-size: 20px;
        cursor: pointer;
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    .back-btn:hover {
        background: #1e40af;
    }
</style>
</head>
<body>
<h2>📦 Manage Orders</h2>

<table>
    <tr>
        <th>Order ID</th>
        <th>User ID</th>
        <th>Total</th>
        <th>Status</th>
        <th>Action</th>
    </tr>

<%
    String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    String USER = "root";
    String PASSWORD = "2001";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM orders");

        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getInt("user_id") %></td>
        <td>LKR <%= rs.getDouble("total") %></td>
        <td><%= rs.getString("status") %></td>
        <td>
            <form action="UpdateOrderStatusServlet" method="post">
                <input type="hidden" name="orderId" value="<%= rs.getInt("id") %>">

                <select name="status">
                    <option value="Pending" <%= "Pending".equals(rs.getString("status")) ? "selected" : "" %>>Pending</option>
                    <option value="Processing" <%= "Processing".equals(rs.getString("status")) ? "selected" : "" %>>Processing</option>
                    <option value="Shipped" <%= "Shipped".equals(rs.getString("status")) ? "selected" : "" %>>Shipped</option>
                    <option value="Delivered" <%= "Delivered".equals(rs.getString("status")) ? "selected" : "" %>>Delivered</option>
                    <option value="Cancelled" <%= "Cancelled".equals(rs.getString("status")) ? "selected" : "" %>>Cancelled</option>
                </select>

                <input type="submit" value="Update">
            </form>
        </td>
    </tr>
<%
        }
        rs.close();
        st.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
</table>

<div class="footer">© 2025 Pahana Edu Bookshop - Admin Panel</div>

<!-- Floating back button -->
<button class="back-btn" onclick="window.location.href='adminHome.jsp'">🏠</button>

</body>
</html>
