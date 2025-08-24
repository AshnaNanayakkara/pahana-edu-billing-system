package com.pahanaEdu.registration;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);

            // ✅ Correct column names
            String sql = "SELECT * FROM admins WHERE admin_email=? AND admin_password=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, email);
            pst.setString(2, password);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("adminName", rs.getString("admin_name")); 
                session.setAttribute("adminEmail", rs.getString("admin_email"));
                session.setAttribute("adminId", rs.getInt("admin_id"));

                response.sendRedirect("adminHome.jsp"); // Redirect to dashboard
            } else {
                request.setAttribute("error", "Invalid email or password!");
                RequestDispatcher rd = request.getRequestDispatcher("adminlogin.jsp");
                rd.forward(request, response);
            }

            rs.close();
            pst.close();
            con.close();
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
