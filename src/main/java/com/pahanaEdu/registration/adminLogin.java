package com.pahanaEdu.registration;

import java.sql.*;

public class adminLogin {
    private static final String URL = "jdbc:mysql://localhost:3306/pahanaEdu?useSSL=false";
    private static final String USER = "root";
    private static final String PASSWORD = "2001";

    // Returns admin name if credentials are valid, else null
    public String validateAdmin(String adminEmail, String adminPassword) {
        String adminName = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
                 PreparedStatement pst = con.prepareStatement(
                     "SELECT admin_name FROM admin WHERE admin_email = ? AND admin_password = ?")) {

                pst.setString(1, adminEmail);
                pst.setString(2, adminPassword);

                try (ResultSet rs = pst.executeQuery()) {
                    if (rs.next()) {
                        adminName = rs.getString("admin_name");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return adminName;
    }
}
