package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/buyCart")
public class BuyCartServlet extends HttpServlet {
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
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

            // Get cart items
            PreparedStatement ps = con.prepareStatement(
                "SELECT c.product_id, c.quantity, p.price FROM cart c JOIN products p ON c.product_id = p.id WHERE c.user_id=?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            List<CartItem> cartItems = new ArrayList<>();
            double total = 0.0;

            while (rs.next()) {
                CartItem item = new CartItem();
                item.setCartId(rs.getInt("product_id")); // use product id here
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                cartItems.add(item);

                total += rs.getDouble("price") * rs.getInt("quantity");
            }

            if (cartItems.isEmpty()) {
                con.close();
                response.sendRedirect("viewCart");
                return;
            }

            // Insert into orders table
            ps = con.prepareStatement("INSERT INTO orders (user_id, total) VALUES (?, ?)", Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, userId);
            ps.setDouble(2, total);
            ps.executeUpdate();

            ResultSet generatedKeys = ps.getGeneratedKeys();
            int orderId = 0;
            if (generatedKeys.next()) {
                orderId = generatedKeys.getInt(1);
            }

            // Insert into order_items table
            ps = con.prepareStatement("INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)");
            for (CartItem item : cartItems) {
                ps.setInt(1, orderId);
                ps.setInt(2, item.getCartId());
                ps.setInt(3, item.getQuantity());
                ps.setDouble(4, item.getPrice());
                ps.addBatch();
            }
            ps.executeBatch();

            // Clear user's cart
            ps = con.prepareStatement("DELETE FROM cart WHERE user_id=?");
            ps.setInt(1, userId);
            ps.executeUpdate();

            con.close();

            response.sendRedirect("orderSuccess.jsp"); // you can create a success page

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewCart");
        }
    }
}
