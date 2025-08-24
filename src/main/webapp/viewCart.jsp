<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
   <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<title>Your Cart</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f9fafb;
    margin: 0;
    padding: 0;
}

h2 {
    text-align: center; 
    margin-top: 20px;
    color: #2563eb;
}

table { 
    width: 80%; 
    margin: 20px auto; 
    border-collapse: collapse; 
    background: #fff; 
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}
th, td { 
    padding: 12px; 
    border: 1px solid #ddd; 
    text-align: center; 
}
th { 
    background: #0f172a; 
    color: #fff; 
}
img { 
    width: 80px; 
    height: 80px; 
    object-fit: cover; 
}
.actions a, .actions button { 
    padding: 6px 12px; 
    background:#ef4444; 
    color:#fff; 
    border-radius:6px; 
    text-decoration:none; 
    border: none;
    cursor: pointer;
}
.actions a:hover, .actions button:hover { 
    opacity:0.8; 
}

/* Total and Buy Now Button */
.total-buy-container {
    width: 80%;
    margin: 30px auto;
    text-align: right;
    display: flex;
    justify-content: flex-end;
    align-items: center;
    gap: 15px;
}

.total-text {
    font-size: 20px;
    font-weight: bold;
    color: #111827;
}

.buy-btn {
    padding: 12px 25px;
    background-color: #10b981; /* green */
    color: #fff;
    font-size: 16px;
    border: none;
    border-radius: 50px;
    cursor: pointer;
    transition: background 0.3s;
}

.buy-btn:hover {
    background-color: #059669;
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
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    cursor: pointer;
    text-decoration: none;
    transition: background 0.2s;
}
.cart-btn {
    right: 20px;
    background: #f59e0b; /* amber */
}
.cart-btn:hover { background: #b45309; }
.home-btn {
    right: 80px;
    background: #2563eb;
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
.floating-btn:hover::after {
    opacity: 1;
}
</style>
</head>
<body>

<h2>Your Shopping Cart</h2>

<table>
<tr>
    <th>Image</th>
    <th>Name</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Subtotal</th>
    <th>Actions</th>
</tr>
<c:forEach var="item" items="${cartItems}">
<tr>
    <td><img src="${item.image}" alt="${item.name}"/></td>
    <td>${item.name}</td>
    <td>LKR ${item.price}</td>
    <td>
        <form action="updateCart" method="post" style="display:inline;">
            <input type="hidden" name="cartId" value="${item.cartId}"/>
            <input type="number" name="quantity" value="${item.quantity}" min="1"/>
            <button type="submit">Update</button>
        </form>
    </td>
    <td>LKR ${item.price * item.quantity}</td>
    <td class="actions"><a href="deleteCart?cartId=${item.cartId}">Delete</a></td>
</tr>
</c:forEach>
</table>

<!-- Total and Buy Now -->
<div class="total-buy-container">
    <span class="total-text">Total: LKR ${total}</span>
    <form action="buyCart" method="post" style="display:inline;">
        <button type="submit" class="buy-btn">Buy Now</button>
    </form>
</div>

<!-- Floating Buttons -->
<a href="products.jsp" class="floating-btn cart-btn" data-tooltip="View Products">
  <i class="fa fa-shopping-cart"></i>
</a>
<a href="index.jsp" class="floating-btn home-btn" data-tooltip="Home">
  <i class="fa fa-home"></i>
</a>

</body>
</html>
