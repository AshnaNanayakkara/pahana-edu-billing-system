<%@ page import="com.pahanaEdu.bookshop.Product,java.sql.*" %>
<%
    String idParam = request.getParameter("id");
    if(idParam == null || idParam.isEmpty()){
        out.println("<h3>No product ID provided!</h3>");
        return;
    }

    int id = Integer.parseInt(idParam);
    Product product = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false", "root", "2001"
        );

        PreparedStatement ps = con.prepareStatement("SELECT * FROM products WHERE id=?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            product = new Product();
            product.setId(rs.getInt("id"));
            product.setName(rs.getString("name"));
            product.setPrice(rs.getDouble("price"));
            product.setStockQuantity(rs.getInt("stock_quantity"));
            product.setDescription(rs.getString("description"));
            product.setCategory(rs.getString("category"));
            product.setImage(rs.getString("image"));
        } else {
            out.println("<h3>Product not found!</h3>");
            return;
        }
        con.close();
    } catch(Exception e){ e.printStackTrace(); }
%>

<form action="UpdateProductServlet" method="post">
    <input type="hidden" name="id" value="<%= product.getId() %>" />
    Name: <input type="text" name="name" value="<%= product.getName() %>" /><br>
    Price: <input type="text" name="price" value="<%= product.getPrice() %>" /><br>
    Stock Quantity: <input type="text" name="stockQuantity" value="<%= product.getStockQuantity() %>" /><br>
    Description: <input type="text" name="description" value="<%= product.getDescription() %>" /><br>
    Category: <input type="text" name="category" value="<%= product.getCategory() %>" /><br>
    Image URL: <input type="text" name="image" value="<%= product.getImage() %>" /><br>
    <input type="submit" value="Update" />
</form>
