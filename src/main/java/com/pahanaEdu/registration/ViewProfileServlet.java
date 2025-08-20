package com.pahanaEdu.registration;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/viewProfile")
public class ViewProfileServlet extends HttpServlet {
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);

            String query = "SELECT * FROM users WHERE id = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setInt(1, userId);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                request.setAttribute("uname", rs.getString("uname"));
                request.setAttribute("uemail", rs.getString("uemail"));
                request.setAttribute("umobile", rs.getString("umobile"));
                request.setAttribute("uaddress", rs.getString("uaddress"));
                request.setAttribute("unic", rs.getString("unic"));
            }

            rs.close();
            pst.close();
            con.close();

            RequestDispatcher rd = request.getRequestDispatcher("viewProfile.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error retrieving profile.");
        }
    }
}
