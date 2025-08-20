package com.pahanaEdu.registration;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewAdminProfileServlet")
public class ViewAdminProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String adminEmail = (session != null) ? (String) session.getAttribute("adminEmail") : null;

        if (adminEmail == null) {
            response.sendRedirect("adminlogin.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
                 PreparedStatement pst = con.prepareStatement("SELECT * FROM admin WHERE admin_email = ?")) {

                pst.setString(1, adminEmail);
                try (ResultSet rs = pst.executeQuery()) {
                    if (rs.next()) {
                        session.setAttribute("adminName", rs.getString("admin_name")); // update session in case name changed
                        request.setAttribute("adminEmail", rs.getString("admin_email"));
                    }
                }
            }

            RequestDispatcher dispatcher = request.getRequestDispatcher("adminProfile.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }
}
