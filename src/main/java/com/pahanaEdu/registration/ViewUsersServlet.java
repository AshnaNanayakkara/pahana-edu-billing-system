package com.pahanaEdu.registration;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewUsersServlet")
public class ViewUsersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminName") == null) {
            response.sendRedirect("adminlogin.jsp");
            return;
        }

        List<User> usersList = new ArrayList<>();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
                 PreparedStatement pst = con.prepareStatement("SELECT * FROM users")) {

                ResultSet rs = pst.executeQuery();
                while (rs.next()) {
                    User u = new User();
                    u.setId(rs.getInt("id"));
                    u.setUname(rs.getString("uname"));
                    u.setUemail(rs.getString("uemail"));
                    u.setUnic(rs.getString("unic"));
                    u.setUmobile(rs.getString("umobile"));
                    u.setUaddress(rs.getString("uaddress"));
                    usersList.add(u);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("usersList", usersList);
        RequestDispatcher rd = request.getRequestDispatcher("viewUsers.jsp");
        rd.forward(request, response);
    }
}
