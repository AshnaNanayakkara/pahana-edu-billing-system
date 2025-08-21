package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateProductServlet")
public class UpdateProductServlet extends HttpServlet {
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        int stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String image = request.getParameter("image");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);

            String sql = "UPDATE products SET name=?, price=?, stock_quantity=?, description=?, category=?, image=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setInt(3, stockQuantity);
            ps.setString(4, description);
            ps.setString(5, category);
            ps.setString(6, image);
            ps.setInt(7, id);
            ps.executeUpdate();
            ps.close();
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("ViewEditDeleteProducts.jsp");
    }
}
