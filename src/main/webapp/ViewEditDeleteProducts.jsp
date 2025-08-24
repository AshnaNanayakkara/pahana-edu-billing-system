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
    <title>Manage Products</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    
    <style>
        table { border-collapse: collapse; width: 90%; margin: 20px auto; }
        th, td { padding: 10px; border: 1px solid #ccc; text-align: center; }
        a { text-decoration: none; padding: 5px 10px; border-radius: 4px; }
        .delete { background: red; color: white; }
        .edit { background: orange; color: white; }
        .update-form { width: 50%; margin: 20px auto; border: 1px solid #ccc; padding: 10px; }
        .update-form input { width: 100%; padding: 5px; margin: 5px 0; }
    </style>
</head>
<body>
    <h2 align="center">Manage Products</h2>

    <!-- Product Table -->
    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Description</th><th>Price</th>
            <th>Category</th><th>Stock</th><th>Image</th><th>Actions</th>
        </tr>
        <% for(Product p : products){ %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getDescription() %></td>
            <td><%= p.getPrice() %></td>
            <td><%= p.getCategory() %></td>
            <td><%= p.getStockQuantity() %></td>
            <td><img src="uploads/<%= p.getImage() %>" width="60"/></td>
            <td>
                <a href="ViewEditDeleteProducts.jsp?editId=<%= p.getId() %>" class="edit">Edit</a>
                <a href="DeleteProductServlet?id=<%= p.getId() %>" class="delete"
                   onclick="return confirm('Are you sure?')">Delete</a>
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
    <a href="adminHome.jsp" class="btn btn-secondary mt-3">Back to Dashboard</a>
    
</body>
</html>
