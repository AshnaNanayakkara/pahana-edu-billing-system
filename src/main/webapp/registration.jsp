<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Pahana Bookshop - Sign Up</title>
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
            width: 400px;
            z-index: 1;
        }

        h2 {
            margin-bottom: 20px;
            color: #0f172a;
        }

        input[type="text"], input[type="email"], input[type="password"] {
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

        .login-link {
            margin-top: 15px;
            font-size: 14px;
            color: #0f172a;
        }

        .login-link a {
            color: #1e3262;
            font-weight: bold;
            text-decoration: none;
        }

        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <!-- Bookshop Header -->
    <div class="header">📚 Pahana Bookshop</div>

    <!-- Sign Up Box -->
    <div class="container">
        <h2>Sign Up</h2>
        <form action="register" method="post">
            <input type="text" name="uname" placeholder="Your Name" required><br>
            <input type="email" name="uemail" placeholder="Your Email" required><br>
            <input type="text" name="umobile" placeholder="Mobile Number" required><br>
            <input type="text" name="uaddress" placeholder="Address" required><br>
            <input type="text" name="unic" placeholder="Unique Account Number" required><br>
            <input type="password" name="upwd" placeholder="Password" required><br>
            <input type="password" name="re_upwd" placeholder="Repeat Password" required><br>
            <div style="margin:10px 0;text-align:left;">
                <input type="checkbox" name="agree-term" id="agree-term" required>
                <label for="agree-term" style="color:#0f172a;font-size:13px;">
                    I agree to all <a href="#" style="color:#1e3262;font-weight:bold;text-decoration:none;">Terms of Service</a>
                </label>
            </div>
            <button type="submit">Register</button>
        </form>

        <!-- Login link -->
        <div class="login-link">
            Already have an account? <a href="login.jsp">Login here</a>
        </div>
    </div>

    <!-- Hidden status for SweetAlert -->
    <input type="hidden" id="status" value="<%= request.getAttribute("status") %>">

    <!-- SweetAlert -->
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
<script type="text/javascript">
    var statusElem = document.getElementById("status");
    var status = statusElem ? statusElem.value : "";

    if (status === "success") {
        swal({
            title: "Congrats!",
            text: "Account Created Successfully",
            icon: "success"
        }).then(() => {
            window.location.href = "login.jsp";
        });
    } else if (status === "empty") {
        swal("Warning", "Please fill in all fields!", "warning");
    } else if (status === "password_mismatch") {
        swal("Error", "Passwords do not match!", "error");
    } else if (status === "failed" || status === "error") {
        swal("Error", "Something went wrong, please try again!", "error");
    }
</script>

</body>
</html>
