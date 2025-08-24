package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateOrderStatusServlet")
public class UpdateOrderStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String orderIdStr = request.getParameter("orderId");
        String status = request.getParameter("status");

        if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
            response.getWriter().println("Error: Order ID is missing!");
            return;
        }

        int orderId = Integer.parseInt(orderIdStr);

        String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
        String USER = "root";
        String PASSWORD = "2001";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);

            String sql = "UPDATE orders SET status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, orderId);

            int rowsUpdated = ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("manageOrders.jsp");
        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        }
    }
}
