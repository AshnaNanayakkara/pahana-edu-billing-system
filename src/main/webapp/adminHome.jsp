<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Check if admin is logged in
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) {
        response.sendRedirect("login.jsp"); // not logged in, redirect to login
        return;
    }

    // Logout action
    if ("logout".equals(request.getParameter("action"))) {
        session.invalidate();
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Pahana Edu eBill — Admin Home</title>
  <style>
    :root{
      --bg:#0f172a; --panel:#111827; --muted:#94a3b8; --text:#e5e7eb;
      --brand:#22d3ee; --brand-2:#60a5fa; --accent:#34d399; --danger:#f87171;
      --card:#0b1224; --ring: rgba(34,211,238,.35); --shadow: 0 10px 30px rgba(0,0,0,.35);
      --radius: 16px;
    }
    *{box-sizing:border-box}
    html,body{height:100%}
    body{
      margin:0; font-family: Arial, sans-serif; color:var(--text);
      background: radial-gradient(1000px 600px at 80% -200px, rgba(34,211,238,.15), transparent 60%),
                  radial-gradient(800px 500px at -10% 30%, rgba(96,165,250,.15), transparent 60%),
                  var(--bg);
      line-height:1.55;
    }
    a{color:inherit;text-decoration:none}
    .container{max-width:1100px;margin:0 auto;padding:0 20px}

    header{
      position:sticky; top:0; z-index:10; backdrop-filter: blur(8px);
      background: linear-gradient(to right, rgba(15,23,42,.85), rgba(17,24,39,.85));
      border-bottom:1px solid rgba(148,163,184,.15);
    }
    .nav{
      display:flex; align-items:center; justify-content:space-between; padding:14px 0;
    }
    .brand{
      display:flex; align-items:center; gap:12px; font-weight:700; letter-spacing:.4px;
    }
    .logo{
      width:36px; height:36px; border-radius:10px;
      background: conic-gradient(from 210deg, var(--brand), var(--brand-2), var(--accent), var(--brand));
      box-shadow: 0 6px 16px rgba(34,211,238,.35);
    }
    .navlinks a{padding:8px 12px; border-radius:10px; color:var(--muted);}
    .navlinks a:hover{color:var(--text); background:rgba(148,163,184,.10);}
    .logout-btn{
      padding:10px 14px; border-radius:12px; font-weight:600; border:1px solid rgba(148,163,184,.25);
      background: linear-gradient(135deg, rgba(240, 52, 52,.22), rgba(240, 52, 52,.15));
      color:white;
    }
    .logout-btn:hover{
      border-color: var(--danger);
      transform: translateY(-1px);
      transition: .15s ease;
    }

    .hero{padding:72px 0 36px;text-align:center;}
    .eyebrow{display:inline-block;margin-bottom:14px;font-size:13px;color:var(--muted);}
    h1{font-size: clamp(28px, 4.8vw, 44px); margin:10px 0 8px; line-height:1.15;}
    .sub{color:var(--muted); max-width:820px; margin:0 auto 22px;}
    .cta{display:flex; gap:12px; justify-content:center; flex-wrap:wrap; margin-top:8px;}
    .btn{padding:12px 16px; border-radius:12px; font-weight:600; border:1px solid rgba(148,163,184,.25);
        background: linear-gradient(135deg, rgba(34,211,238,.22), rgba(52,211,153,.22));
        box-shadow: var(--shadow);}
    .btn.secondary{background: linear-gradient(135deg, rgba(17,24,39,.85), rgba(11,18,36,.85));}
    .btn:hover{transform: translateY(-1px); transition: .15s ease; border-color:var(--ring);}
  </style>
</head>
<body>
  <!-- Top Navigation -->
  <header>
    <div class="container nav">
      <div class="brand">
        <div class="logo" aria-hidden="true"></div>
        <div>Pahana Edu <span style="color:var(--brand)">eBill</span></div>
      </div>
      <nav class="navlinks" aria-label="Primary">
        <a href="#features">Features</a>
        <a href="#quick">Quick Actions</a>
        <a href="#help">Help</a>
      </nav>
      <form method="get" action="adminHome.jsp">
          <button type="submit" name="action" value="logout" class="logout-btn">Logout</button>
      </form>
    </div>
  </header>

  <!-- Hero -->
  <section class="hero container">
    <span class="eyebrow">Welcome Admin</span>
    <h1>Hello, <strong><%= adminName %></strong> 👋</h1>
    <p class="sub">You are now logged in to Pahana Edu eBill. Use the menu above or quick actions below to manage the system.</p>
  </section>

  <!-- Quick Actions -->
  <section id="quick" class="section container">
    <div style="display:grid; gap:14px; grid-template-columns: repeat(12,1fr); margin-top:14px;">
      <a class="tile btn" href="customers.html" style="grid-column: span 3;">Customers</a>
      <a class="tile btn" href="items.html" style="grid-column: span 3;">Items</a>
      <a class="tile btn" href="billing.html" style="grid-column: span 3;">Create Bill</a>
      <a class="tile btn" href="reports.html" style="grid-column: span 3;">Reports</a>
      <a class="tile btn" href="settings.html" style="grid-column: span 6;">Settings</a>
      <a class="tile btn secondary" href="#help" style="grid-column: span 6;">Help & Guide</a>
    </div>
  </section>
</body>
</html>
