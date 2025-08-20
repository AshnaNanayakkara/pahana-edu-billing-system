package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddProductServlet")
public class AddProductServlet extends HttpServlet {
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String category = request.getParameter("category");
        int stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        String image = request.getParameter("image"); // can be file name or URL

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
            String sql = "INSERT INTO products(name, description, price, category, stock_quantity, image) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, description);
            pst.setDouble(3, price);
            pst.setString(4, category);
            pst.setInt(5, stockQuantity);
            pst.setString(6, image);

            int row = pst.executeUpdate();

            pst.close();
            con.close();

            if (row > 0) {
                response.sendRedirect("addProduct.jsp?success=Product added successfully!");
            } else {
                response.sendRedirect("addProduct.jsp?error=Failed to add product.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addProduct.jsp?error=Error: " + e.getMessage());
        }
    }
}
