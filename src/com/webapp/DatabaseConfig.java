package com.webapp;

import java.sql.Connection;

public class DatabaseConfig {
    public static void main(String[] args) {

        System.out.println("Starting Connection Test...");

        Connection conn = DBConnection.getConnection();

        if (conn != null) {
            System.out.println("RESULT: Your DBConnection is working perfectly.");
        } else {
            System.out.println("RESULT: Connection failed.");
        }
    }
}