<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Check if admin is logged in
    String adminName = (String) session.getAttribute("adminName");
    String adminEmail = (String) session.getAttribute("adminEmail");

    if (adminName == null || adminEmail == null) {
        response.sendRedirect("adminlogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Profile</title>
<style>
    body { font-family: Arial, sans-serif; background: #f4f4f4; margin:0; padding:0; }
    .header { background:#2c3e50; color:white; padding:15px; display:flex; justify-content:space-between; align-items:center; }
    .header h2 { margin:0; }
    .header a { color:white; text-decoration:none; margin-left:15px; padding:6px 12px; border-radius:5px; }
    .logout-btn { background:red; }
    .profile-btn { background:#3498db; }
    .container { padding:30px; max-width:500px; margin:40px auto; }
    .card { background:white; padding:30px; border-radius:10px; box-shadow:0 2px 8px rgba(0,0,0,0.1); }
    .card p { font-size:16px; margin:10px 0; }
    .btn { display:inline-block; padding:10px 20px; border-radius:5px; text-decoration:none; color:white; background:#2c3e50; margin-top:15px; }
    .btn:hover { background:#1e2a40; }
</style>
</head>
<body>
<div class="header">
    <h2>Admin Profile</h2>
    <div>
        <a href="adminHome.jsp" class="profile-btn">Dashboard</a>
        <a href="adminHome.jsp?action=logout" class="logout-btn">Logout</a>
    </div>
</div>

<div class="container">
    <div class="card">
        <p><strong>Name:</strong> <%= adminName %></p>
        <p><strong>Email:</strong> <%= adminEmail %></p>
        <p><strong>Password:</strong> ********</p>

        <a href="adminHome.jsp" class="btn">Back to Dashboard</a>
    </div>
</div>
</body>
</html>
