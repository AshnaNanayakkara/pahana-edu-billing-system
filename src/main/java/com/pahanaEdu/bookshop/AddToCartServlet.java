package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {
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

        int productId = Integer.parseInt(request.getParameter("id"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM cart WHERE user_id=? AND product_id=?");
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                PreparedStatement ps2 = con.prepareStatement(
                    "UPDATE cart SET quantity = quantity + 1 WHERE user_id=? AND product_id=?");
                ps2.setInt(1, userId);
                ps2.setInt(2, productId);
                ps2.executeUpdate();
                ps2.close();
            } else {
                PreparedStatement ps3 = con.prepareStatement(
                    "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, 1)");
                ps3.setInt(1, userId);
                ps3.setInt(2, productId);
                ps3.executeUpdate();
                ps3.close();
            }

            rs.close();
            ps.close();
            con.close();
            response.sendRedirect("viewCart");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error adding to cart");
        }
    }
}
