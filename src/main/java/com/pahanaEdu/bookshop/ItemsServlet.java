package com.pahanaEdu.bookshop;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/items")
public class ItemsServlet extends HttpServlet {
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Product> productList = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM products");

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getDouble("price"));
                p.setImage(rs.getString("image"));
                p.setCategory(rs.getString("category"));
                p.setStockQuantity(rs.getInt("stock_quantity"));
                productList.add(p);
            }

            rs.close();
            stmt.close();
            con.close();

            // Debug
            System.out.println("Products fetched: " + productList.size());

            request.setAttribute("products", productList);
            RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error fetching items.");
        }
    }
}
