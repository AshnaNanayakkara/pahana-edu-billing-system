<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Profile</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
body {
    font-family: 'Arial', sans-serif;
    background: #f4f6f8;
    margin: 0;
    padding: 40px 20px;
}

/* Card */
.card {
    background: #fff;
    padding: 30px 40px;
    border-radius: 16px;
    max-width: 500px;
    margin: 40px auto;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    text-align: left; /* Left align content */
}

/* Heading */
h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #0f172a;
    font-size: 26px;
}

/* Info rows */
.info {
    display: flex;
    align-items: center;
    gap: 12px;
    background: #f0f4ff;
    padding: 12px 15px;
    border-radius: 8px;
    margin-bottom: 12px;
    font-size: 16px;
}
.info i {
    color: #2563eb;
    width: 25px;
    text-align: center;
    flex-shrink: 0;
}
.label {
    font-weight: bold;
    color: #0f172a;
    width: 140px; /* fixed width for alignment */
}
.value {
    color: #1e293b;
    flex: 1;
}

/* Buttons */
.btn {
    display: inline-block;
    padding: 12px 25px;
    margin: 10px 5px 0 5px;
    border-radius: 12px;
    text-decoration: none;
    font-weight: bold;
    transition: all 0.3s ease;
    color: #fff;
}
.btn-home {
    background: #2563eb;
}
.btn-home:hover {
    background: #1e40af;
    transform: translateY(-2px);
}
.btn-logout {
    background: #f87171;
}
.btn-logout:hover {
    background: #dc2626;
    transform: translateY(-2px);
}

/* Responsive */
@media(max-width: 600px) {
    .card { padding: 20px; }
    .info { font-size: 14px; }
    .label { width: 100px; }
}
</style>
</head>
<body>

<div class="card">
    <h2>Welcome, ${uname}</h2>
    
    <div class="info"><i class="fa fa-envelope"></i> <span class="label">Email:</span> <span class="value">${uemail}</span></div>
    <div class="info"><i class="fa fa-phone"></i> <span class="label">Mobile:</span> <span class="value">${umobile}</span></div>
    <div class="info"><i class="fa fa-map-marker-alt"></i> <span class="label">Address:</span> <span class="value">${uaddress}</span></div>
    <div class="info"><i class="fa fa-id-card"></i> <span class="label">Account Number:</span> <span class="value">${unic}</span></div>

    <div style="text-align:center;">
        <a href="index.jsp" class="btn btn-home"><i class="fa fa-home"></i> Home</a>
        <a href="logout" class="btn btn-logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
    </div>
</div>

</body>
</html>
