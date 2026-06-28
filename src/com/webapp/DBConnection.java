package com.webapp;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection conn = null;

        try {
            // Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Create Connection
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/javaproject1?useSSL=false&serverTimezone=UTC", "root","");

            System.out.println("✅ Database Connected!");

        } catch (Exception e) {
            System.out.println("❌ Connection Error:");
            e.printStackTrace();
        }

        return conn;
    }
}