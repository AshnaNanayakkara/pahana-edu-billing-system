<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Bookshop Items</title>
<style>
body { font-family: Arial, sans-serif; background: #f5f5f5; padding: 20px;}
.container { max-width: 1200px; margin: auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 20px;}
.card { background: #fff; border-radius: 12px; padding: 15px; box-shadow: 0 4px 12px rgba(0,0,0,0.15); text-align:center;}
.card img { max-width: 100%; height: 180px; object-fit: cover; border-radius: 8px; }
.card h3 { margin: 10px 0; font-size: 18px; }
.card p { margin: 5px 0; color: #555; }
.card .price { font-weight: bold; margin: 10px 0; }
.card a { display:inline-block; padding:8px 12px; background:#0f172a; color:#fff; border-radius:8px; text-decoration:none; margin-top:5px;}
.card a:hover { background:#1e3262; }
</style>
</head>
<body>
<h1>Available Books & Stationery</h1>
<div class="container">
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
</body>
</html>
