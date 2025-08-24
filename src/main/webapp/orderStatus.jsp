<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("name") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String customerName = (String) session.getAttribute("name");
    int userId = (Integer) session.getAttribute("userId"); // assuming you store userId in session
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Orders - Pahana Edu Bookshop</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
    body { background:#f9f9f9; font-family: Arial, sans-serif; }
    .container { margin-top: 50px; }
    .status-pending { color: orange; font-weight:bold; }
    .status-completed { color: green; font-weight:bold; }
    .status-cancelled { color: red; font-weight:bold; }
</style>
</head>
<body>
<div class="container">
    <h2 class="mb-4">Hello, <%= customerName %>! Your Current Orders</h2>
    <table class="table table-bordered table-hover bg-white">
        <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>Order Date</th>
                <th>Total Amount</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <%
            boolean hasOrders = false;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false", "root", "2001");
                PreparedStatement pst = con.prepareStatement("SELECT * FROM orders WHERE user_id=? ORDER BY created_at DESC");
                pst.setInt(1, userId);
                ResultSet rs = pst.executeQuery();

                while(rs.next()) {
                    hasOrders = true;
                    int orderId = rs.getInt("id");
                    Timestamp orderDate = rs.getTimestamp("created_at");
                    double total = rs.getDouble("total");
                    String status = rs.getString("status");
                    String statusClass = "status-pending";
                    if("Delivered".equalsIgnoreCase(status)) statusClass = "status-completed";
                    else if("Cancelled".equalsIgnoreCase(status)) statusClass = "status-cancelled";
        %>
            <tr>
                <td><%= orderId %></td>
                <td><%= orderDate %></td>
                <td>Rs. <%= total %></td>
                <td class="<%= statusClass %>"><%= status %></td>
            </tr>
        <%
                }
                if(!hasOrders) {
        %>
            <tr>
                <td colspan="4" class="text-center">No orders found.</td>
            </tr>
        <%
                }
                con.close();
            } catch(Exception e) {
        %>
            <tr>
                <td colspan="4" class="text-center text-danger">Error: <%= e.getMessage() %></td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <a href="index.jsp" class="btn btn-secondary mt-3">Back to Home</a>
</div>
</body>
</html>
