<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    if (session.getAttribute("name") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String customerName = (String) session.getAttribute("name");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Help - Pahana Edu Bookshop</title>
<style>
body{font-family:Arial,sans-serif;background:#f9f9f9;padding:40px;}
.container{max-width:800px;margin:auto;background:#fff;padding:30px;border-radius:12px;box-shadow:0 4px 12px rgba(0,0,0,0.1);}
h1{color:#0f172a;}
p{color:#555;line-height:1.6;}
</style>
</head>
<body>
<div class="container">
  <h1>Need Help?</h1>
  <p>Hello <b><%= customerName %></b>, if you face any issues with our bookshop, you can contact our support team at:</p>
  <ul>
    <li>Email: support@pahanaedu.lk</li>
    <li>Phone: +94 11 123 4567</li>
  </ul>
  <p>You can also check FAQs and product info directly in your account dashboard.</p>
  <a href="items" style="display:inline-block;margin-top:20px;padding:8px 16px;background:#3b82f6;color:#fff;border-radius:6px;text-decoration:none;">Back to Shop</a>
</div>
</body>
</html>
