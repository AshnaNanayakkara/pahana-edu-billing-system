<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="java.util.*, com.pahanaEdu.bookshop.Product, java.sql.*" %>
<%
    // Database credentials
    String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    String USER = "root";
    String PASSWORD = "2001";

    // Get product list
    List<Product> products = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
        PreparedStatement ps = con.prepareStatement("SELECT * FROM products");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Product p = new Product();
            p.setId(rs.getInt("id"));
            p.setName(rs.getString("name"));
            p.setDescription(rs.getString("description"));
            p.setPrice(rs.getDouble("price"));
            p.setCategory(rs.getString("category"));
            p.setStockQuantity(rs.getInt("stock_quantity"));
            p.setImage(rs.getString("image"));
            products.add(p);
        }
        con.close();
    } catch(Exception e) {
        e.printStackTrace();
    }

    // Check if an edit is requested
    String editIdParam = request.getParameter("editId");
    Product editProduct = null;
    if(editIdParam != null){
        int editId = Integer.parseInt(editIdParam);
        for(Product p : products){
            if(p.getId() == editId){
                editProduct = p;
                break;
            }
        }
    }
%>

<html>
<head>
<meta charset="UTF-8">

    <title>Manage Products</title>
    <meta charset="UTF-8">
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
            letter-spacing: 1px;
        }

        table {
            width: 95%;
            margin: 30px auto;
            border-collapse: collapse;
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background: #2563eb;
            color: white;
            font-size: 16px;
        }

        tr:nth-child(even) {
            background: #f3f4f6;
        }

        tr:hover {
            background: #e0f2fe;
            transition: 0.2s;
        }

        img {
            border-radius: 8px;
        }

        .edit, .delete {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
        }

        .edit {
            background: #f59e0b;
            color: white;
        }
        .edit:hover {
            background: #d97706;
        }

        .delete {
            background: #dc2626;
            color: white;
        }
        .delete:hover {
            background: #b91c1c;
        }

        .update-form {
            width: 50%;
            margin: 30px auto;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            padding: 20px;
        }

        .update-form h3 {
            margin-bottom: 15px;
            text-align: center;
            color: #1e3a8a;
        }

        .update-form input {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #d1d5db;
            border-radius: 6px;
        }

        .update-form input[type="submit"] {
            background: #16a34a;
            color: white;
            border: none;
            cursor: pointer;
            font-weight: 600;
        }

        .update-form input[type="submit"]:hover {
            background: #15803d;
        }

        .back-btn {
            display: block;
            width: 200px;
            margin: 30px auto;
            padding: 12px;
            text-align: center;
            background: #2563eb;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            font-size: 16px;
            font-weight: 500;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.2);
        }

        .back-btn:hover {
            background: #1e40af;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            color: #6b7280;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <h2>🛒 Manage Products</h2>

    <!-- Product Table -->
    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Description</th><th>Price (LKR)</th>
            <th>Category</th><th>Stock</th><th>Image</th><th>Actions</th>
        </tr>
        <% for(Product p : products){ %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getDescription() %></td>
            <td>LKR <%= p.getPrice() %></td>
            <td><%= p.getCategory() %></td>
            <td><%= p.getStockQuantity() %></td>
            <td><img src="uploads/<%= p.getImage() %>" width="60"/></td>
            <td>
                <a href="ViewEditDeleteProducts.jsp?editId=<%= p.getId() %>" class="edit">✏️ Edit</a>
                <a href="DeleteProductServlet?id=<%= p.getId() %>" class="delete"
                   onclick="return confirm('Are you sure you want to delete this product?')">🗑 Delete</a>
            </td>
        </tr>
        <% } %>
    </table>

    <!-- Edit Form -->
    <% if(editProduct != null){ %>
    <div class="update-form">
        <h3>Edit Product (ID: <%= editProduct.getId() %>)</h3>
        <form action="UpdateProductServlet" method="post">
            <input type="hidden" name="id" value="<%= editProduct.getId() %>"/>
            Name: <input type="text" name="name" value="<%= editProduct.getName() %>"/><br>
            Price: <input type="text" name="price" value="<%= editProduct.getPrice() %>"/><br>
            Stock Quantity: <input type="text" name="stockQuantity" value="<%= editProduct.getStockQuantity() %>"/><br>
            Description: <input type="text" name="description" value="<%= editProduct.getDescription() %>"/><br>
            Category: <input type="text" name="category" value="<%= editProduct.getCategory() %>"/><br>
            Image URL: <input type="text" name="image" value="<%= editProduct.getImage() %>"/><br>
            <input type="submit" value="Update"/>
        </form>        
    </div>
    <% } %>

    <a href="adminHome.jsp" class="back-btn">⬅ Back to Dashboard</a>

    <div class="footer">© 2025 Pahana Edu Bookshop - Admin Panel</div>
</body>
</html>
