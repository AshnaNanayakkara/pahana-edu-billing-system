<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Profile</title>
<style>
body { font-family: Arial; background: #f5f5f5; padding: 30px; }
.card { background: #fff; padding: 20px; border-radius: 12px; max-width: 500px; margin: auto; box-shadow: 0 4px 12px rgba(0,0,0,0.2);}
h2 { text-align: center; margin-bottom: 20px;}
.info { margin-bottom: 10px; }
.label { font-weight: bold; color: #0f172a; }
.btn { display:inline-block; padding:10px 20px; background:#0f172a; color:#fff; border-radius:8px; text-decoration:none; margin-top:15px;}
.btn:hover { background:#1e3262; }
.btn-logout { background:#f87171; }
.btn-logout:hover { background:#dc2626; }
</style>
</head>
<body>
<div class="card">
    <h2>Welcome, ${uname}</h2>
    <div class="info"><span class="label">Email:</span> ${uemail}</div>
    <div class="info"><span class="label">Mobile:</span> ${umobile}</div>
    <div class="info"><span class="label">Address:</span> ${uaddress}</div>
    <div class="info"><span class="label">Account Number:</span> ${unic}</div>
    <div style="text-align:center; margin-top:15px;">
        <a href="items" class="btn">Home</a>
        <a href="logout" class="btn btn-logout">Logout</a>
    </div>
</div>
</body>
</html>
