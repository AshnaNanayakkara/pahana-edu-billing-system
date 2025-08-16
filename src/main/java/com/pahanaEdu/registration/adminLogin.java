package com.pahanaEdu.registration;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class adminLogin {
    
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";
    
    // Returns admin name if valid, otherwise null
    public String validateAdmin(String adminEmail, String adminPassword) {
        String adminName = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
            
            String query = "SELECT admin_name FROM admin WHERE admin_email = ? AND admin_password = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, adminEmail);
            pst.setString(2, adminPassword);
            
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                adminName = rs.getString("admin_name");
            }
            
            rs.close();
            pst.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return adminName;
    }
}
