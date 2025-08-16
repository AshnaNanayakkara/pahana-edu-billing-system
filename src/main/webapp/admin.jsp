<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard — Pahana Edu eBill</title>
  <style>
    :root{
      --bg:#0f172a;
      --panel:#111827;
      --muted:#94a3b8;
      --text:#e5e7eb;
      --accent:#22d3ee;
      --card:#1e293b;
      --radius:12px;
      --shadow:0 6px 16px rgba(0,0,0,.35);
    }
    *{box-sizing:border-box;}
    body{margin:0;font-family:ui-sans-serif,sans-serif;background:var(--bg);color:var(--text);}
    a{text-decoration:none;color:inherit;}
    .container{max-width:1100px;margin:0 auto;padding:20px;}

    /* Header */
    header{padding:16px 0;background:var(--panel);display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid rgba(148,163,184,.15);}
    .brand{font-size:20px;font-weight:700;color:var(--accent);}
    .logout-btn{padding:8px 14px;border-radius:8px;background:#f87171;color:#fff;font-weight:600;}
    .logout-btn:hover{opacity:0.9;}

    /* Dashboard Grid */
    .grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:16px;margin-top:24px;}
    .card{background:var(--card);border-radius:var(--radius);padding:16px;box-shadow:var(--shadow);transition:transform .15s ease;border:1px solid rgba(148,163,184,.15);}
    .card:hover{transform:translateY(-3px);border-color:var(--accent);}
    .card h3{margin:0 0 10px;font-size:18px;}
    .card p{margin:0;color:var(--muted);}
    .card a{display:inline-block;margin-top:10px;padding:8px 12px;border-radius:8px;background:var(--accent);color:#fff;font-weight:600;}
    .card a:hover{opacity:0.9;}

    /* Section Titles */
    h1{font-size:28px;margin-top:16px;text-align:center;}
    .sub{color:var(--muted);text-align:center;margin-bottom:20px;}
  </style>
</head>
<body>
  <header class="container">
    <div class="brand">Pahana Edu Admin</div>
    <a class="logout-btn" href="login.html">Logout</a>
  </header>

  <div class="container">
    <h1>Welcome, Admin</h1>
    <p class="sub">Access all core functionalities of the Pahana eBill System below.</p>

    <div class="grid">
      <!-- User Authentication -->
      <div class="card">
        <h3>User Authentication</h3>
        <p>Secure login and session management for all users.</p>
        <a href="login.html">Login Page</a>
      </div>

      <!-- Add New Customer -->
      <div class="card">
        <h3>Add New Customer</h3>
        <p>Register new customer accounts with account number, name, address, and phone.</p>
        <a href="add-customer.html">Add Customer</a>
      </div>

      <!-- Edit Customer -->
      <div class="card">
        <h3>Edit Customer Information</h3>
        <p>Update existing customer details securely.</p>
        <a href="edit-customer.html">Edit Customer</a>
      </div>

      <!-- Manage Items -->
      <div class="card">
        <h3>Manage Item Information</h3>
        <p>Add, update, or delete items in the inventory.</p>
        <a href="manage-items.html">Manage Items</a>
      </div>

      <!-- Display Account Details -->
      <div class="card">
        <h3>Display Account Details</h3>
        <p>Retrieve and view customer account information quickly.</p>
        <a href="view-accounts.html">View Accounts</a>
      </div>

      <!-- Calculate & Print Bill -->
      <div class="card">
        <h3>Calculate & Print Bill</h3>
        <p>Compute bills based on units consumed and print invoices.</p>
        <a href="billing.html">Generate Bill</a>
      </div>

      <!-- Help Section -->
      <div class="card">
        <h3>Help Section</h3>
        <p>System usage guidelines for new users and administrators.</p>
        <a href="help.html">Help</a>
      </div>

      <!-- Exit System -->
      <div class="card">
        <h3>Exit System</h3>
        <p>Close the application or log out securely.</p>
        <a href="logout.html">Exit</a>
      </div>
    </div>
  </div>
</body>
</html>
