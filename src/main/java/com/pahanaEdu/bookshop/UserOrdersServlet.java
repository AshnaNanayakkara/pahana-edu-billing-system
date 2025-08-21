package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class UserOrdersServlet
 */
@WebServlet("/userOrders")
public class UserOrdersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = (int) request.getSession().getAttribute("id");
        List<Map<String,Object>> orders = new ArrayList<>();

        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false", "root", "2001")) {
            String sql = "SELECT * FROM orders WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                Map<String,Object> order = new HashMap<>();
                order.put("id", rs.getInt("id"));
                order.put("total", rs.getDouble("total"));
                order.put("status", rs.getString("status"));
                orders.add(order);
            }
        } catch (Exception e) { e.printStackTrace(); }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("userOrders.jsp").forward(request, response);
    }
}
