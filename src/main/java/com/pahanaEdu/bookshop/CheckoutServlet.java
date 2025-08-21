package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mysql.cj.xdevapi.Statement;

/**
 * Servlet implementation class CheckoutServlet
 */
@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int userId = (int) request.getSession().getAttribute("id");
        double total = 0;
        int orderId = 0;

        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false", "root", "2001")) {
            con.setAutoCommit(false);

            // calculate total
            PreparedStatement ps1 = con.prepareStatement("SELECT c.product_id, c.quantity, p.price FROM cart c JOIN products p ON c.product_id=p.id WHERE c.user_id=?");
            ps1.setInt(1, userId);
            ResultSet rs = ps1.executeQuery();
            List<int[]> items = new ArrayList<>();
            while(rs.next()){
                int pid = rs.getInt("product_id");
                int qty = rs.getInt("quantity");
                double price = rs.getDouble("price");
                total += qty*price;
                items.add(new int[]{pid, qty, (int)price});
            }

            // create order
            PreparedStatement ps2 = con.prepareStatement("INSERT INTO orders(user_id, total, status) VALUES (?, ?, 'Pending')", Statement.RETURN_GENERATED_KEYS);
            ps2.setInt(1, userId);
            ps2.setDouble(2, total);
            ps2.executeUpdate();
            ResultSet key = ps2.getGeneratedKeys();
            if(key.next()) orderId = key.getInt(1);

            // insert order items
            PreparedStatement ps3 = con.prepareStatement("INSERT INTO order_items(order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)");
            for(int[] it: items){
                ps3.setInt(1, orderId);
                ps3.setInt(2, it[0]);
                ps3.setInt(3, it[1]);
                ps3.setDouble(4, it[2]);
                ps3.executeUpdate();
            }

            // clear cart
            PreparedStatement ps4 = con.prepareStatement("DELETE FROM cart WHERE user_id=?");
            ps4.setInt(1, userId);
            ps4.executeUpdate();

            con.commit();
        } catch (Exception e) { e.printStackTrace(); }

        response.sendRedirect("userOrders");
    }
}
