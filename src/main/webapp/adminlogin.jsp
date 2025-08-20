<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Login - Pahana Bookshop</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        font-family: Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        background: url("images/bookshop.jpg") no-repeat center center/cover;
    }
    body::after {
        content: "";
        position: absolute;
        top:0; left:0; width:100%; height:100%;
        background-color: rgba(15,23,42,0.5); z-index:-1;
    }
    .container {
        background: rgba(255,255,255,0.95);
        padding: 30px;
        border-radius: 12px;
        text-align: center;
        width: 350px;
        box-shadow: 0px 6px 18px rgba(0,0,0,0.5);
    }
    h2 { margin-bottom: 20px; color: #0f172a; }
    input { width: 90%; padding:12px; margin:10px 0; border:1px solid #aaa; border-radius:8px; font-size:14px; }
    button { width:95%; padding:12px; background:#0f172a; color:white; font-size:16px; border:none; border-radius:8px; cursor:pointer; }
    button:hover { background:#1e3262; }
    .error { color:red; margin-top:8px; font-size:14px; }
</style>
</head>
<body>
<div class="container">
    <h2>Admin Login</h2>
    <form action="AdminLoginServlet" method="post">
        <input type="text" name="email" placeholder="Email" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Login</button>
    </form>
    
    <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
    <% } %>
</div>
</body>
</html>
