<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,java.sql.*" %>
<html>
<head>
<meta charset="UTF-8">

<title>All Products - Pahana Edu Bookshop</title>
<style>
:root {
    --bg: #f4f4f9;
    --primary: #2563eb;
    --secondary: #10b981;
    --accent: #f59e0b;
    --text: #1e293b;
    --card: #fff;
    --radius: 12px;
    --shadow: 0 4px 12px rgba(0,0,0,0.1);
}
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    background: var(--bg);
    color: var(--text);
}

/* Header */
header {
    background: rgba(255, 255, 255, 0.95);
    color: #1e293b;
    padding: 15px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: sticky;
    top: 0;
    z-index: 100;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    backdrop-filter: blur(8px);
    border-bottom-left-radius: 12px;
    border-bottom-right-radius: 12px;
}
header .brand {
    font-size: 24px;
    font-weight: bold;
    color: var(--primary);
}
header .search-box {
    flex: 1;
    margin: 0 20px;
    display: flex;
}
header .search-box input {
    flex: 1;
    padding: 10px 14px;
    border-radius: 8px 0 0 8px;
    border: 1px solid #ccc;
    outline: none;
    font-size: 16px;
    box-shadow: inset 0 1px 3px rgba(0,0,0,0.1);
    transition: 0.3s;
}
header .search-box input:focus {
    border-color: var(--primary);
    box-shadow: inset 0 1px 5px rgba(0,0,0,0.15);
}
header .search-box button {
    background: var(--primary);
    border: none;
    padding: 10px 18px;
    border-radius: 0 8px 8px 0;
    color: #fff;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}
header .search-box button:hover {
    background: #1e40af;
}

/* User Buttons */
header .user-buttons {
    display: flex;
    gap: 10px;
}
header .user-buttons a {
    padding: 8px 14px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s;
    color: #fff;
}
header .profile-btn { background: var(--secondary); }
header .logout-btn { background: var(--accent); }
header .user-buttons a:hover { opacity: 0.85; }

/* Product Grid */
.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap: 20px;
    padding: 30px;
    max-width: 1200px;
    margin: auto;
}
.product-card {
    background: var(--card);
    border-radius: var(--radius);
    box-shadow: var(--shadow);
    text-align: center;
    padding: 15px;
    transition: transform 0.2s, box-shadow 0.2s;
}
.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}
.product-card img {
    width: 150px;
    height: 200px;
    object-fit: cover;
    border-radius: 8px;
}
.product-card h3 {
    margin: 10px 0 5px;
    font-size: 18px;
    color: var(--text);
}
.product-card p {
    color: #666;
    margin: 5px 0;
}
.product-card a {
    display: inline-block;
    margin-top: 10px;
    padding: 8px 14px;
    background: var(--primary);
    color: #fff;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}
.product-card a:hover {
    background: #1e40af;
}

/* Floating Buttons */
.floating-btn {
    position: fixed;
    bottom: 20px;
    width: 50px;
    height: 50px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #fff;
    font-size: 20px;
    box-shadow: var(--shadow);
    cursor: pointer;
    text-decoration: none;
    transition: background 0.2s;
}
.cart-btn {
    right: 20px;
    background: var(--accent);
}
.cart-btn:hover { background: #b45309; }
.home-btn {
    right: 80px;
    background: var(--primary);
}
.home-btn:hover { background: #1e40af; }
.floating-btn::after {
    content: attr(data-tooltip);
    position: absolute;
    bottom: 60px;
    background: rgba(0,0,0,0.7);
    color: #fff;
    padding: 5px 10px;
    font-size: 13px;
    border-radius: 6px;
    white-space: nowrap;
    opacity: 0;
    transition: opacity 0.2s;
}
.floating-btn:hover::after { opacity: 1; }

</style>
<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<header>
    <div class="brand">📚 Pahana Edu Bookshop</div>
    <form class="search-box" method="get" action="products.jsp">
        <input type="text" name="q" placeholder="Search for products..." value="<%= request.getParameter("q") != null ? request.getParameter("q") : "" %>">
        <button type="submit"><i class="fa fa-search"></i></button>
    </form>
    <div class="user-buttons">
        <a href="viewProfile" class="profile-btn">Profile</a>
        <a href="logout" class="logout-btn">Logout</a>
    </div>
</header>

<h2 style="text-align:center;margin-top:20px;">All Products</h2>

<div class="product-grid">
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false","root","2001");
        Statement st = con.createStatement();

        // Handle search
        String q = request.getParameter("q");
        String sql = "SELECT * FROM products";
        if(q != null && !q.trim().isEmpty()){
            sql += " WHERE name LIKE '%" + q + "%' OR description LIKE '%" + q + "%'";
        }

        ResultSet rs = st.executeQuery(sql);
        while(rs.next()) {
            String imagePath = rs.getString("image"); 
%>
    <div class="product-card">
        <img src="<%= imagePath %>" alt="<%= rs.getString("name") %>">
        <h3><%= rs.getString("name") %></h3>
        <p>Price: Rs. <%= rs.getDouble("price") %></p>
        <a href="addToCart?id=<%= rs.getInt("id") %>">Add to Cart</a>
    </div>
<%
        }
        con.close();
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</div>

<!-- Floating Buttons -->
<a href="viewCart" class="floating-btn cart-btn" data-tooltip="View Cart">
  <i class="fa fa-shopping-cart"></i>
</a>
<a href="index.jsp" class="floating-btn home-btn" data-tooltip="Home">
  <i class="fa fa-home"></i>
</a>

</body>
</html>
