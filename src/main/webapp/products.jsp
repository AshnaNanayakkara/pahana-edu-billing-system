<%@ page import="java.util.*,java.sql.*" %>
<html>
<head>
    <title>Products</title>
</head>
<body>
<h2>Available Products</h2>

<table border="1" cellpadding="8" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Price</th>
        <th>Action</th>
    </tr>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false","root","2001");
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM products");
        while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getDouble("price") %></td>
        <td><a href="addToCart?id=<%= rs.getInt("id") %>">Add to Cart</a></td>
    </tr>
<%
        }
        con.close();
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</table>

<a href="viewCart.jsp">View Cart</a>
</body>
</html>
