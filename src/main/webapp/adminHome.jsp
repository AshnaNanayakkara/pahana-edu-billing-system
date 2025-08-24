<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }

    if ("logout".equals(request.getParameter("action"))) {
        session.invalidate();
        response.sendRedirect("adminlogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f9fafb;
        margin:0; padding:0;
    }

    .header {
        background: #1e3a8a;
        color: white;
        padding: 20px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    .header h2 { margin:0; font-size: 24px; }

    .header a {
        color: white;
        text-decoration: none;
        margin-left: 15px;
        padding: 8px 16px;
        border-radius: 6px;
        font-weight: 500;
        transition: 0.3s;
    }

    .logout-btn { background: #dc2626; }
    .logout-btn:hover { background: #b91c1c; }

    .profile-btn { background: #2563eb; }
    .profile-btn:hover { background: #1e40af; }

    .container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        padding: 30px;
        gap: 20px;
    }

    .card {
        background: white;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        width: 250px;
        text-align: center;
        transition: 0.3s;
    }

    .card:hover { transform: translateY(-5px); box-shadow: 0 8px 20px rgba(0,0,0,0.15); }

    .card h3 { color: #1e3a8a; margin-bottom: 12px; }
    .card p { color: #4b5563; margin-bottom: 15px; font-size: 14px; }

    .card a {
        display: inline-block;
        padding: 10px 18px;
        background: #2563eb;
        color: white;
        border-radius: 8px;
        text-decoration: none;
        font-weight: 500;
        transition: 0.3s;
    }

    .card a:hover { background: #1e40af; }

    /* Floating Help Button */
    .help-btn {
        position: fixed;
        bottom: 30px;
        right: 30px;
        background: #16a34a;
        color: white;
        padding: 14px 20px;
        border-radius: 50px;
        text-decoration: none;
        font-weight: bold;
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        transition: 0.3s;
        z-index: 1000;
    }

    .help-btn:hover { background: #22c55e; }

    .help-btn::after {
        content: "Need Assistance?";
        position: absolute;
        bottom: 65px;
        right: 50%;
        transform: translateX(50%);
        background: #333;
        color: #fff;
        padding: 6px 12px;
        border-radius: 6px;
        font-size: 12px;
        opacity: 0;
        white-space: nowrap;
        pointer-events: none;
        transition: 0.3s;
    }

    .help-btn::before {
        content: "";
        position: absolute;
        bottom: 60px;
        right: 50%;
        transform: translateX(50%);
        border-width: 6px;
        border-style: solid;
        border-color: #333 transparent transparent transparent;
        opacity: 0;
        transition: 0.3s;
        pointer-events: none;
    }

    .help-btn:hover::after,
    .help-btn:hover::before { opacity: 1; }
</style>
</head>
<body>

<div class="header">
    <h2>Welcome, <%= adminName %></h2>
    <div>
        <a href="ViewAdminProfileServlet" class="profile-btn">Profile</a>
        <a href="adminHome.jsp?action=logout" class="logout-btn">Logout</a>
    </div>
</div>

<div class="container">
    <div class="card">
        <h3>Manage Users</h3>
        <p>View users and their details.</p>
        <a href="ViewUsersServlet">View Users</a>
    </div>

    <div class="card">
        <h3>Add Products</h3>
        <p>Add new products.</p>
        <a href="addProduct.jsp">Add Product</a>
    </div>

    <div class="card">
        <h3>Manage Products</h3>
        <p>Manage existing products.</p>
        <a href="ViewEditDeleteProducts.jsp">Manage Products</a>
    </div>

    <div class="card">
        <h3>Manage Orders</h3>
        <p>Manage available Orders.</p>
        <a href="manageOrders.jsp">Manage Orders</a>
    </div>
</div>

<!-- Floating Help Button -->
<a href="adminHelp.jsp" class="help-btn">Help</a>

</body>
</html>
