package com.pahanaEdu.registration;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        // Get parameters matching signup form / DB
        String uname = request.getParameter("uname");
        String uemail = request.getParameter("uemail");
        String upwd = request.getParameter("upwd");
        String re_upwd = request.getParameter("re_upwd");
        String umobile = request.getParameter("umobile");
        String uaddress = request.getParameter("uaddress");
        String unic = request.getParameter("unic");

        RequestDispatcher dispatcher = request.getRequestDispatcher("registration.jsp");

        // Validate empty fields
        if (uname == null || uname.trim().isEmpty() ||
            uemail == null || uemail.trim().isEmpty() ||
            upwd == null || upwd.trim().isEmpty() ||
            re_upwd == null || re_upwd.trim().isEmpty() ||
            umobile == null || umobile.trim().isEmpty() ||
            uaddress == null || uaddress.trim().isEmpty() ||
            unic == null || unic.trim().isEmpty()) {

            request.setAttribute("status", "empty");
            dispatcher.forward(request, response);
            return;
        }

        // Validate passwords match
        if (!upwd.equals(re_upwd)) {
            request.setAttribute("status", "password_mismatch");
            dispatcher.forward(request, response);
            return;
        }

        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false", "root", "2001"
            );

            PreparedStatement pst = con.prepareStatement(
                "INSERT INTO users(uname, upwd, uemail, unic, umobile, uaddress) VALUES(?, ?, ?, ?, ?, ?)"
            );

            pst.setString(1, uname);
            pst.setString(2, upwd);  // plain password like old servlet
            pst.setString(3, uemail);
            pst.setString(4, unic);
            pst.setString(5, umobile);
            pst.setString(6, uaddress);

            int rowCount = pst.executeUpdate();

            if (rowCount > 0) {
                request.setAttribute("status", "success");
            } else {
                request.setAttribute("status", "failed");
            }

            dispatcher.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("status", "error");
            dispatcher.forward(request, response);
        } finally {
            try {
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
