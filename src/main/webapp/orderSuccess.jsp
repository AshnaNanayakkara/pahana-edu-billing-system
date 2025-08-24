<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f9;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        flex-direction: column;
        text-align: center;
    }

    .success-box {
        background-color: #fff;
        padding: 40px 60px;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    }

    h2 {
        color: #2563eb;
        margin-bottom: 20px;
    }

    p {
        color: #333;
        font-size: 18px;
        margin-bottom: 30px;
    }

    .btn-home {
        display: inline-block;
        padding: 12px 25px;
        background-color: #10b981;
        color: #fff;
        border: none;
        border-radius: 50px;
        text-decoration: none;
        font-size: 16px;
        transition: background 0.3s;
    }

    .btn-home:hover {
        background-color: #059669;
    }

    /* Floating Home Button */
    .floating-home {
        position: fixed;
        bottom: 20px;
        right: 20px;
        width: 60px;
        height: 60px;
        background-color: #2563eb;
        color: white;
        border-radius: 50%;
        text-align: center;
        line-height: 60px;
        font-size: 24px;
        text-decoration: none;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        transition: background 0.3s;
    }

    .floating-home:hover {
        background-color: #1e40af;
    }
</style>
</head>
<body>

<div class="success-box">
    <h2>Thank you! 🎉</h2>
    <p>Your order has been placed successfully.</p>
    <a class="btn-home" href="viewCart.jsp">Back to Shop</a>
</div>

<a class="floating-home" href="index.jsp" title="Home">🏠</a>

</body>
</html>
