<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bookshop Login</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        /* Background image */
        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url("images/bookshop.jpg") no-repeat center center/cover;
            z-index: -2;
        }

        /* Dark overlay */
        body::after {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(15, 23, 42, 0.5); /* #0f172a with 50% opacity */
            z-index: -1;
        }

        /* Bookshop Header */
        .header {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            padding: 20px;
            text-align: center;
            background: rgba(15, 23, 42, 0.7); /* semi-transparent dark bar */
            color: #fff;
            font-size: 32px;
            font-weight: bold;
            letter-spacing: 1px;
            z-index: 1;
            box-shadow: 0 2px 10px rgba(0,0,0,0.5);
        }

        .container {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 6px 18px rgba(0, 0, 0, 0.5);
            text-align: center;
            width: 350px;
            z-index: 1;
        }

        h2 {
            margin-bottom: 20px;
            color: #0f172a;
        }

        input[type="text"], input[type="password"] {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #aaa;
            border-radius: 8px;
            font-size: 14px;
        }

        button {
            width: 95%;
            padding: 12px;
            background: #0f172a; /* dark color */
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #1e3262;
        }

        .error {
            color: red;
            font-size: 14px;
            margin-top: 8px;
        }

        .register-link {
            margin-top: 15px;
            font-size: 14px;
            color: #0f172a;
        }

        .register-link a {
            color: #1e3262;
            font-weight: bold;
            text-decoration: none;
        }

        .register-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <!-- Bookshop Header -->
    <div class="header">📚 Pahana Bookshop </div>

    <!-- Login Box -->
    <div class="container">
        <h2>Login</h2>
        <form action="login" method="post">
            <input type="text" name="username" placeholder="Email" required><br>
            <input type="password" name="password" placeholder="Password" required><br>
            <button type="submit">Login</button>
            <%
                String status = (String) request.getAttribute("status");
                if ("failed".equals(status)) {
            %>
                <p class="error">Invalid username or password</p>
            <%
                }
            %>
        </form>

        <!-- Register link -->
        <div class="register-link">
            Don’t have an account? <a href="registration.jsp">Register here</a>
        </div>
    </div>
</body>
</html>
