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

            // 2. Create Reservations Table if not exists
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS reservations (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "res_no VARCHAR(50) UNIQUE NOT NULL, " +
                    "guest_name VARCHAR(100), " +
                    "address TEXT, " +
                    "contact VARCHAR(20), " +
                    "room_type VARCHAR(50), " +
                    "check_in DATE, " +
                    "check_out DATE, " +
                    "total_bill DOUBLE, " +
                    "status VARCHAR(20), " +
                    "user_email VARCHAR(100), " +
                    "room_id INT, " +
                    "invoice_id VARCHAR(50), " +
                    "payment_method VARCHAR(30), " +
                    "issued_by VARCHAR(100))");

            // 3. Migration: Add missing columns if they weren't added before
            String[] columns = {
                "ALTER TABLE reservations ADD COLUMN user_email VARCHAR(100)",
                "ALTER TABLE reservations ADD COLUMN room_id INT",
                "ALTER TABLE reservations ADD COLUMN invoice_id VARCHAR(50)",
                "ALTER TABLE reservations ADD COLUMN payment_method VARCHAR(30)",
                "ALTER TABLE reservations ADD COLUMN issued_by VARCHAR(100)"
            };

            for (String sql : columns) {
                try {
                    stmt.executeUpdate(sql);
                } catch (SQLException e) {
                    // Ignore if column already exists
                    if (!"42S21".equals(e.getSQLState())) {
                        System.err.println("Migration failed for: " + sql + " -> " + e.getMessage());
                    }
                }
            }
            // 4. Create Bills Table if not exists
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS bills (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "res_no VARCHAR(50) NOT NULL, " +
                    "guest_name VARCHAR(100), " +
                    "invoice_id VARCHAR(50), " +
                    "subtotal DOUBLE, " +
                    "tax DOUBLE, " +
                    "grand_total DOUBLE, " +
                    "payment_method VARCHAR(30), " +
                    "issued_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                    "issued_by VARCHAR(100))");

            // Migration for existing bills table
            try {
                stmt.executeUpdate("ALTER TABLE bills ADD COLUMN invoice_id VARCHAR(50)");
            } catch (SQLException e) {
                if (!"42S21".equals(e.getSQLState())) {
                    System.err.println("Migration failed for bills (invoice_id): " + e.getMessage());
                }
            }

            System.out.println("Migration: Database schema check completed.");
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