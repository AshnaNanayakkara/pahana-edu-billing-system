<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
<style>
:root{
  --bg:#f9f9f9; --header:#0f172a; --text:#1e293b; --accent:#3b82f6;
  --card:#fff; --radius:12px; --shadow:0 4px 12px rgba(0,0,0,0.1);
}
body{margin:0;font-family:Arial, sans-serif;background:var(--bg);color:var(--text);}
header{background:var(--header);color:#fff;padding:20px 40px;display:flex;justify-content:space-between;align-items:center;}
header .brand{font-size:24px;font-weight:700;}
header .user-info a{margin-left:15px;color:#fff;text-decoration:none;padding:6px 12px;border-radius:6px;font-weight:600;}
header .profile-btn{background:#ef4444;} /* Red profile button */
header .logout-btn{background:#3b82f6;} /* Blue logout button */
header .user-info a:hover{opacity:0.9;}

/* Floating Help Button as Circle Icon with Tooltip */
.help-float{
  position:fixed;
  bottom:20px;
  right:20px;
  width:50px;
  height:50px;
  background:#3b82f6;
  color:#fff;
  border-radius:50%;
  display:flex;
  align-items:center;
  justify-content:center;
  text-decoration:none;
  font-size:24px;
  font-weight:bold;
  box-shadow:0 4px 8px rgba(0,0,0,0.2);
  transition:0.2s;
  cursor:pointer;
}
.help-float:hover{background:#1e3262;}
.help-float::after{
  content: "Need Help?";
  position: absolute;
  bottom: 60px;
  right: 0;
  background: #3b82f6;
  color: #fff;
  padding: 5px 10px;
  font-size:14px;
  border-radius:6px;
  white-space: nowrap;
  opacity: 0;
  pointer-events: none;
  transition: opacity 0.2s;
}
.help-float:hover::after{opacity:1;}

/* Hero Section */
.hero{background:var(--accent);color:#fff;text-align:center;padding:60px 20px;}
.hero h1{font-size:36px;margin:0 0 10px;}
.hero p{font-size:18px;margin:0 0 20px;}
.hero a{background:#fff;color:var(--accent);padding:10px 20px;border-radius:8px;text-decoration:none;font-weight:600;}
.hero a:hover{opacity:0.9;}

/* Products Grid */
.container{max-width:1200px;margin:40px auto;padding:0 20px;}
h2.section-title{text-align:center;margin-bottom:20px;font-size:28px;}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px;}
.card{background:var(--card);border-radius:var(--radius);padding:15px;box-shadow:var(--shadow);text-align:center;transition:transform .2s;}
.card:hover{transform:translateY(-5px);}
.card img{width:100%;height:180px;object-fit:cover;border-radius:8px;}
.card h3{margin:10px 0 5px;}
.card p{margin:5px 0;color:#555;}
.card .price{font-weight:bold;margin:10px 0;}
.card a{display:inline-block;padding:8px 12px;background:var(--accent);color:#fff;border-radius:8px;text-decoration:none;margin-top:5px;}
.card a:hover{opacity:0.9;}
</style>
</head>
<body>

<header>
  <div class="brand">Pahana Edu Bookshop</div>
  <div class="user-info">
    <a href="viewProfile" class="profile-btn">Profile</a>
    <a href="logout" class="logout-btn">Logout</a>
  </div>
</header>

<!-- Floating Help Circle Icon -->
<a href="help.jsp" class="help-float">?</a>

<section class="hero">
  <h1>Welcome, <%= customerName %>!</h1>
  <p>Discover top books and stationery items for school and college</p>
  <a href="products.jsp">Shop Now</a>
</section>

<div class="container">
  <h2 class="section-title" id="products">Featured Items</h2>
  <div class="grid">
    <c:forEach var="p" items="${products}">
      <div class="card">
        <img src="${p.image}" alt="${p.name}" />
        <h3>${p.name}</h3>
        <p>${p.description}</p>
        <p class="price">LKR ${p.price}</p>
        <a href="addToCart?id=${p.id}">Add to Cart</a>
      </div>
    </c:forEach>
  </div>
</div>

</body>
</html>
