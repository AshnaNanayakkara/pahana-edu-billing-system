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
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
body {
    font-family: 'Arial', sans-serif;
    background: #f4f6f8;
    margin: 0;
    padding: 0;
}
.header {
    background: #2563eb;
    color: #fff;
    padding: 20px 40px;
    text-align: center;
    font-size: 24px;
    font-weight: bold;
}
.container {
    max-width: 800px;
    margin: 40px auto;
    background: #fff;
    padding: 30px 40px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}
h1 {
    color: #0f172a;
    margin-bottom: 20px;
    font-size: 28px;
}
p {
    color: #555;
    line-height: 1.6;
    font-size: 16px;
}
ul {
    list-style: none;
    padding: 0;
    margin: 20px 0;
}
ul li {
    background: #f0f4ff;
    margin-bottom: 10px;
    padding: 12px 15px;
    border-radius: 8px;
    font-size: 16px;
    display: flex;
    align-items: center;
    gap: 10px;
}
ul li i {
    color: #2563eb;
    font-size: 18px;
}
.back-btn {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 20px;
    background: #10b981;
    color: #fff;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
    transition: all 0.3s ease;
}
.back-btn:hover {
    background: #059669;
    transform: translateY(-2px);
}
.faq-section {
    margin-top: 30px;
}
.faq-section h2 {
    color: #2563eb;
    margin-bottom: 15px;
}
.faq-section p {
    margin-bottom: 10px;
}
@media (max-width: 600px) {
    .container { padding: 20px; }
    ul li { font-size: 14px; }
    h1 { font-size: 24px; }
}
</style>
</head>
<body>
<div class="header">📚 Pahana Edu Bookshop Help</div>

<div class="container">
  <h1>Need Help?</h1>
  <p>Hello <b><%= customerName %></b>, if you face any issues while shopping, our support team is here to assist you. You can reach us through the following methods:</p>
  
  <ul>
    <li><i class="fa fa-envelope"></i> Email: <a href="mailto:support@pahanaedu.lk">support@pahanaedu.lk</a></li>
    <li><i class="fa fa-phone"></i> Phone: +94 11 123 4567</li>
    <li><i class="fa fa-comments"></i> Live Chat: Available in your account dashboard</li>
  </ul>

  <div class="faq-section">
    <h2>FAQs</h2>
    <p><b>Q:</b> How can I track my orders?</p>
    <p><b>A:</b> Go to your account dashboard and click on 'Orders' to see the status of your purchases.</p>
    
    <p><b>Q:</b> How do I return a book?</p>
    <p><b>A:</b> Contact our support team within 7 days of delivery to initiate a return.</p>
  </div>

  <a href="index.jsp" class="back-btn"><i class="fa fa-arrow-left"></i> Back to Shop</a>
</div>
</body>
</html>
