package com.oceanview.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {
    
    // 1. Create a private static instance of the class (Singleton Pattern)
    private static DBUtil instance;

    private static final String URL = "jdbc:mysql://localhost:3306/ocean_view_resort?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = ""; 

    // 2. Make the constructor private to hide it from other classes
    private DBUtil() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); 
            ensureColumnsExist();
        } catch (Exception e) {
            System.err.println("DB Initialization Error: " + e.getMessage());
        }
    }

    private void ensureColumnsExist() {
        try (Connection con = getConnection();
             java.sql.Statement stmt = con.createStatement()) {
            
            // 1. Create Rooms Table if not exists
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS rooms (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "room_number VARCHAR(20) UNIQUE NOT NULL, " +
                    "type VARCHAR(50) NOT NULL, " +
                    "price DOUBLE NOT NULL, " +
                    "status VARCHAR(30) DEFAULT 'AVAILABLE', " +
                    "description TEXT)");
            System.out.println("Migration: Checked 'rooms' table existence.");

            // 2. Add room_id to reservations if not exists
            try {
                stmt.executeUpdate("ALTER TABLE reservations ADD COLUMN room_id INT");
                System.out.println("Migration: Added room_id column to reservations table.");
            } catch (SQLException e) {
                // If it already exists, ignore (42S21)
                if (!e.getSQLState().equals("42S21")) {
                     System.err.println("Migration check (room_id) failed: " + e.getMessage());
                }
            }

            // 3. Add user_email to reservations if not exists (existing migration)
            try {
                stmt.executeUpdate("ALTER TABLE reservations ADD COLUMN user_email VARCHAR(100)");
            } catch (SQLException e) {
                if (!e.getSQLState().equals("42S21")) {
                    System.err.println("Migration check (user_email) failed: " + e.getMessage());
                }
            }
        } catch (SQLException e) {
            System.err.println("Could not connect to database for migration: " + e.getMessage());
        }
    }

    // 3. Provide a global point of access to the instance
    public static synchronized DBUtil getInstance() {
        if (instance == null) {
            instance = new DBUtil();
        }
        return instance;
    }

    // Method to generate database connections
    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}