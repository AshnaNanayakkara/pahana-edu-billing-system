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
 * Servlet implementation class AdminOrdersServlet
 */
@WebServlet("/adminOrders")
public class AdminOrdersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Map<String,Object>> orders = new ArrayList<>();

        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false", "root", "2001")) {
            String sql = "SELECT o.id, u.uname, o.total, o.status FROM orders o JOIN users u ON o.user_id=u.id";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                Map<String,Object> order = new HashMap<>();
                order.put("id", rs.getInt("id"));
                order.put("uname", rs.getString("uname"));
                order.put("total", rs.getDouble("total"));
                order.put("status", rs.getString("status"));
                orders.add(order);
            }
        } catch (Exception e) { e.printStackTrace(); }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("adminOrders.jsp").forward(request, response);
    }
}
