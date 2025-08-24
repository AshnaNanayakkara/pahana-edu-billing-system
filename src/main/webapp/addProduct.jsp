<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f9fafb;
        margin: 0;
        padding: 0;
    }

    h2 {
        text-align: center;
        padding: 20px;
        margin: 0;
        background: #1e3a8a;
        color: #fff;
        font-size: 26px;
    }

    .container {
        width: 50%;
        margin: 30px auto;
        background: #fff;
        padding: 25px 30px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    label {
        font-weight: 600;
        margin-top: 10px;
        display: block;
    }

    input, textarea {
        width: 100%;
        padding: 10px;
        margin: 6px 0 12px 0;
        border-radius: 6px;
        border: 1px solid #d1d5db;
    }

    button {
        background: #2563eb;
        color: #fff;
        padding: 10px 18px;
        border: none;
        border-radius: 6px;
        font-weight: 600;
        cursor: pointer;
        margin-top: 10px;
    }

    button:hover {
        background: #1e40af;
    }

    .back-btn {
        display: block;
        text-align: center;
        margin-top: 20px;
        padding: 10px;
        background: #6b7280;
        color: white;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 500;
    }

    .back-btn:hover {
        background: #4b5563;
    }

    .alert {
        padding: 10px 15px;
        border-radius: 6px;
        margin-bottom: 15px;
        font-weight: 500;
    }

    .success { background: #16a34a; color: white; }
    .error { background: #dc2626; color: white; }
</style>
</head>
<body>

<h2>➕ Add New Product</h2>

<div class="container">
    <% String success = request.getParameter("success"); 
       String error = request.getParameter("error"); %>

    <% if (success != null) { %>
        <div class="alert success"><%= success %></div>
    <% } %>
    <% if (error != null) { %>
        <div class="alert error"><%= error %></div>
    <% } %>

    <form action="AddProductServlet" method="post">
        <label>Product Name</label>
        <input type="text" name="name" required>

        <label>Description</label>
        <textarea name="description" required></textarea>

        <label>Price</label>
        <input type="number" name="price" step="0.01" required>

        <label>Category</label>
        <input type="text" name="category">

        <label>Stock Quantity</label>
        <input type="number" name="stockQuantity" required>

        <label>Image URL</label>
        <input type="text" name="image">

        <button type="submit">Add Product</button>
    </form>

    <a href="adminHome.jsp" class="back-btn">⬅ Back to Dashboard</a>
</div>

</body>
</html>
