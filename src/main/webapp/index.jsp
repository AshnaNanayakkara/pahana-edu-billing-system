<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Pahana Edu Bookshop</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
:root {
    --bg: #f9f9f9;
    --primary: #0f172a;
    --secondary: #3b82f6;
    --accent: #f59e0b;
    --card: #fff;
    --radius: 12px;
    --shadow: 0 4px 12px rgba(0,0,0,0.1);
}
body {
    margin:0; font-family: Arial, sans-serif; background: var(--bg); color: var(--primary);
}

/* Header Transparent over Hero */
header {
    background: transparent;
    color: #fff;
    padding: 20px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: absolute;
    width: 100%;
    top: 0;
    left: 0;
    z-index: 10;
    box-sizing: border-box;
}
header .brand { font-size: 26px; font-weight: bold; }
header .user-info a {
    margin-left: 15px; color: #fff; text-decoration: none; padding: 8px 14px; border-radius: 6px; font-weight: 600;
}
header .profile-btn { background: #ef4444; }
header .logout-btn { background: var(--secondary); }
header .user-info a:hover { opacity: 0.85; }

/* Hero Section */
.hero {
    position: relative;
    background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
                url('images/bookshop.jpg') center/cover no-repeat;
    color: #fff;
    text-align: center;
    padding: 100px 20px 80px 20px;
    border-radius: 0 0 40px 40px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}
.hero h1 { 
    font-size: 42px; margin-bottom: 20px; text-shadow: 1px 1px 3px rgba(0,0,0,0.6); 
}
.hero p { 
    font-size: 20px; margin-bottom: 30px; color: #f0f9ff; text-shadow: 1px 1px 2px rgba(0,0,0,0.6); 
}
.hero a {
    background: #fff; color: var(--secondary); font-size: 18px; font-weight: 600; padding: 14px 30px;
    border-radius: 10px; text-decoration: none; box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    transition: 0.3s;
}
.hero a:hover { transform: translateY(-3px); background: #f3f4f6; color: var(--secondary); }

/* Section Title */
.section-title {
    text-align: center;
    font-size: 28px;
    margin: 40px 0 20px;
    color: var(--primary);
}

/* Product Grid */
.product-grid {
    display: grid; grid-template-columns: repeat(auto-fit,minmax(220px,1fr)); gap: 25px; padding: 0 20px 40px 20px; max-width: 1200px; margin: auto;
}
.product-card {
    background: var(--card); border-radius: var(--radius); box-shadow: var(--shadow);
    text-align: center; padding: 20px; transition: transform 0.2s;
}
.product-card:hover { transform: translateY(-5px); box-shadow: 0 8px 18px rgba(0,0,0,0.15); }
.product-card img { width: 160px; height: 220px; object-fit: cover; border-radius: 8px; margin-bottom: 10px; }
.product-card h3 { font-size: 18px; margin: 10px 0 5px; color: var(--primary); }
.product-card p { font-size: 15px; color: #555; margin-bottom: 10px; }
.product-card .price { font-weight: bold; color: var(--accent); margin-bottom: 12px; }
.product-card a {
    display: inline-block; background: var(--secondary); color: #fff; padding: 8px 16px;
    border-radius: 8px; font-weight: 600; text-decoration: none; transition: 0.3s;
}
.product-card a:hover { background: #1e40af; }

/* Floating Buttons */
.floating-btn {
    position: fixed; width: 50px; height: 50px; border-radius: 50%;
    display: flex; align-items: center; justify-content: center; text-decoration: none;
    font-size: 22px; font-weight: bold; color: #fff; box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    cursor: pointer; transition: 0.2s;
}
.help-float { background: var(--secondary); right: 20px; bottom: 20px; }
.help-float:hover { background: #1e3262; }
.help-float::after { content: "Need Help?"; position: absolute; bottom: 60px; right: 0; background: var(--secondary); color:#fff; padding:5px 10px; font-size:14px; border-radius:6px; opacity:0; transition:0.2s; }
.help-float:hover::after { opacity:1; }

.cart-float { background: var(--accent); right: 80px; bottom: 20px; }
.cart-float:hover { background: #b45309; }
.cart-float::after { content: "View Cart"; position: absolute; bottom: 60px; right:0; background: var(--accent); color:#fff; padding:5px 10px; font-size:14px; border-radius:6px; opacity:0; transition:0.2s; }
.cart-float:hover::after { opacity:1; }

.status-float { background: #10b981; left: 20px; bottom: 20px; }
.status-float:hover { background: #059669; }
.status-float::after { content: "Order Status"; position: absolute; bottom: 60px; left:0; background: #10b981; color:#fff; padding:5px 10px; font-size:14px; border-radius:6px; opacity:0; transition:0.2s; }
.status-float:hover::after { opacity:1; }
</style>
</head>
<body>

<header>
    <div class="brand">📚 Pahana Edu Bookshop</div>
    <div class="user-info">
        <a href="viewProfile" class="profile-btn">Profile</a>
        <a href="logout" class="logout-btn">Logout</a>
    </div>
</header>

<section class="hero">
    <h1>Welcome, <%= customerName %>!</h1>
    <p>Explore top books, stationery & more for school and college.</p>
    <a href="products.jsp">Shop Now</a>
</section>

<h2 class="section-title">Featured Items</h2>

<div class="product-grid">
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false","root","2001");
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM products");
        while(rs.next()) {
%>
    <div class="product-card">
        <img src="<%= rs.getString("image") %>" alt="<%= rs.getString("name") %>">
        <h3><%= rs.getString("name") %></h3>
        <p class="price">Rs. <%= rs.getDouble("price") %></p>
        <a href="addToCart?id=<%= rs.getInt("id") %>">Add to Cart</a>
    </div>
<%
        }
        con.close();
    } catch(Exception e) { out.println("Error: " + e.getMessage()); }
%>
</div>

<!-- Floating Buttons -->
<a href="help.jsp" class="floating-btn help-float">?</a>
<a href="viewCart" class="floating-btn cart-float"><i class="fa fa-shopping-cart"></i></a>
<a href="orderStatus.jsp" class="floating-btn status-float">📦</a>

</body>
</html>
