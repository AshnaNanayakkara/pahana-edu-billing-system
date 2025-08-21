<%@ page import="java.util.*" %>
<html>
<head>
    <title>Cart</title>
</head>
<body>
<h2>Your Cart</h2>

<%
    HttpSession session1 = request.getSession();
    List<Integer> cart = (List<Integer>) session1.getAttribute("cart");

    if (cart == null || cart.isEmpty()) {
        out.println("<p>Cart is empty!</p>");
    } else {
%>
    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>Product ID</th>
        </tr>
        <% for(Integer pid : cart) { %>
            <tr>
                <td><%= pid %></td>
            </tr>
        <% } %>
    </table>
<%
    }
%>

<a href="products.jsp">Back to Products</a>
</body>
</html>
