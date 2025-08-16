<% 
    // Redirect to login if no active session
    if (session.getAttribute("name") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String customerName = (String) session.getAttribute("name");
%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Customer Dashboard - Pahana Edu eBill</title>
  <style>
    :root{
      --bg:#0f172a;
      --panel:#111827;
      --text:#e5e7eb;
      --muted:#94a3b8;
      --accent:#22d3ee;
      --accent2:#60a5fa;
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
    .user-info{display:flex;align-items:center;gap:16px;color:var(--muted);}
    .logout-btn{padding:8px 14px;border-radius:8px;background:var(--accent2);color:#fff;font-weight:600;}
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

    /* Quick Links grid inside card */
    .quick-links{display:grid;grid-template-columns:1fr 1fr;gap:8px;margin-top:12px;}
    .quick-links a{padding:6px 10px;background:var(--accent2);color:#fff;border-radius:6px;font-size:14px;text-align:center;}
    .quick-links a:hover{opacity:0.9;}
  </style>
</head>
<body>
  <header class="container">
    <div class="brand">Pahana Edu eBill</div>
    <div class="user-info">
      <span>👤 <%= customerName %></span>
      <a class="logout-btn" href="logout">Logout</a>
    </div>
  </header>

  <div class="container">
    <h1>Welcome, <%= customerName %></h1>
    <p class="sub">Here is your account summary and quick access to your bills, payments, and profile.</p>

    <div class="grid">
      <!-- Current Bill -->
      <div class="card">
        <h3>Current Bill</h3>
        <p>Amount Due: <strong>LKR 12,500</strong></p>
        <p>Due Date: 25-Aug-2025</p>
        <a href="view-bill.jsp">View & Pay</a>
      </div>

      <!-- Bill History -->
      <div class="card">
        <h3>Bill History</h3>
        <p>Check previous bills and download invoices.</p>
        <a href="bill-history.jsp">View History</a>
      </div>

      <!-- Usage Summary -->
      <div class="card">
        <h3>Usage Summary</h3>
        <p>Monitor your electricity consumption trends.</p>
        <a href="usage.jsp">View Usage</a>
      </div>

      <!-- Profile Management -->
      <div class="card">
        <h3>Profile</h3>
        <p>Update your contact info and password.</p>
        <div class="quick-links">
          <a href="profile.jsp">Edit Profile</a>
          <a href="change-password.jsp">Change Password</a>
        </div>
      </div>

      <!-- Service Requests -->
      <div class="card">
        <h3>Service Requests</h3>
        <p>Report issues or request new connections.</p>
        <div class="quick-links">
          <a href="report-issue.jsp">Report Issue</a>
          <a href="request-service.jsp">New Service</a>
        </div>
      </div>

      <!-- Help -->
      <div class="card">
        <h3>Help & Support</h3>
        <p>Need assistance? Access FAQs or contact support.</p>
        <div class="quick-links">
          <a href="help.jsp">FAQs</a>
          <a href="contact-support.jsp">Contact Support</a>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
