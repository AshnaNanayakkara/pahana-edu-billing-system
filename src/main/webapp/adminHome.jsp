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
    body { font-family: Arial, sans-serif; background: #f4f4f4; margin:0; padding:0; }
    .header { background:#2c3e50; color:white; padding:15px; display:flex; justify-content:space-between; align-items:center; }
    .header h2 { margin:0; }
    .header a { color:white; text-decoration:none; margin-left:15px; padding:6px 12px; border-radius:5px; }
    .logout-btn { background:red; }
    .profile-btn { background:#3498db; }
    .container { padding:20px; }
    .card { background:white; padding:20px; margin:15px 0; border-radius:10px; box-shadow:0 2px 6px rgba(0,0,0,0.1); }
    .card a { display:inline-block; margin-top:10px; padding:8px 12px; background:#2c3e50; color:white; border-radius:5px; text-decoration:none; }

    /* Floating Help Button */
    .help-btn {
        position: fixed;
        bottom: 30px;
        right: 30px;
        background: #27ae60;
        color: white;
        padding: 12px 18px;
        border-radius: 50px;
        text-decoration: none;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        transition: 0.3s;
        font-weight: bold;
        z-index: 1000;
    }

    .help-btn:hover {
        background: #2ecc71;
    }

    /* Tooltip */
    .help-btn::after {
        content: "Need Assistance?";
        position: absolute;
        bottom: 60px; /* above the button */
        right: 50%;
        transform: translateX(50%);
        background: #333;
        color: #fff;
        padding: 5px 10px;
        border-radius: 5px;
        font-size: 12px;
        opacity: 0;
        white-space: nowrap;
        pointer-events: none;
        transition: 0.3s;
    }

    /* Tooltip arrow */
    .help-btn::before {
        content: "";
        position: absolute;
        bottom: 55px; /* slightly above the button */
        right: 50%;
        transform: translateX(50%);
        border-width: 5px;
        border-style: solid;
        border-color: #333 transparent transparent transparent; /* arrow pointing down */
        opacity: 0;
        transition: 0.3s;
        pointer-events: none;
    }

    /* Show tooltip and arrow on hover */
    .help-btn:hover::after,
    .help-btn:hover::before {
        opacity: 1;
    }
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
        <p>View all registered users and their details.</p>
        <a href="ViewUsersServlet">View Users</a>
    </div>

    <div class="card">
        <h3>Add Products</h3>
        <p>Add products.</p>
        <a href="addProduct.jsp">Add Products</a>
    </div>
    
    <div class="card">
        <h3>Manage Products</h3>
        <p>View, add, update, and delete products.</p>
        <a href="ViewEditDeleteProducts.jsp">Manage Products</a>
    </div>
    <div class="card">
        <h3>Manage Orders</h3>
        <p>Manage Ordes.</p>
        <a href="ViewEditDeleteProducts.jsp">Manage Ordes</a>
    </div>
</div>

<!-- Floating Help Button -->
<a href="adminHelp.jsp" class="help-btn">Help</a>

</body>
</html>
