<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Check if admin is logged in
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) {
        response.sendRedirect("login.jsp"); // Redirect if not logged in
        return;
    }

    // Logout action
    if ("logout".equals(request.getParameter("action"))) {
        session.invalidate();
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Help</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f6fa;
            margin: 0;
            padding: 0;
        }
        header {
            background: #2c3e50;
            color: white;
            padding: 15px;
            text-align: center;
        }
        nav {
            background: #34495e;
            padding: 10px;
            text-align: center;
        }
        nav a {
            color: white;
            text-decoration: none;
            margin: 0 15px;
            font-weight: bold;
        }
        nav a:hover {
            text-decoration: underline;
        }
        .container {
            padding: 30px;
            max-width: 900px;
            margin: auto;
        }
        h2 {
            color: #2c3e50;
        }
        .faq {
            background: white;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0px 2px 5px rgba(0,0,0,0.1);
        }
        .faq h3 {
            margin-top: 0;
            color: #2980b9;
        }
        .faq p {
            margin: 5px 0 0;
            color: #333;
        }
    </style>
</head>
<body>

<header>
    <h1>Admin Help Center</h1>
    <p>Welcome, <%= adminName %></p>
</header>

<nav>
    <a href="adminHome.jsp">Home</a>
    <a href="adminHome.jsp?action=logout" style="color: red;">Logout</a>
</nav>

<div class="container">
    <h2>Frequently Asked Questions</h2>

    <div class="faq">
        <h3>1. How do I add a new product?</h3>
        <p>Go to <b>Manage Products</b> and click <b>Add Product</b>. Fill in product details and save.</p>
    </div>

    <div class="faq">
        <h3>2. How can I update or delete a product?</h3>
        <p>In <b>Manage Products</b>, each product row has <b>Edit</b> and <b>Delete</b> buttons for modifications.</p>
    </div>

    <div class="faq">
        <h3>3. How can I view all registered users?</h3>
        <p>Navigate to <b>View Users</b> to see all registered users with their details.</p>
    </div>

    <div class="faq">
        <h3>4. I forgot my password. What should I do?</h3>
        <p>Contact the system administrator to reset your password.</p>
    </div>

    <div class="faq">
        <h3>5. How do I log out?</h3>
        <p>Click on the <b>Logout</b> button in the top navigation bar.</p>
    </div>
</div>

</body>
</html>
