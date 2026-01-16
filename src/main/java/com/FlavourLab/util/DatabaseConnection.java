package com.FlavourLab.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {

	private static final String URL =
		    "jdbc:mysql://localhost:3306/flavourlabdb";

    private static final String USERNAME = "root";
    private static final String PASSWORD = "sathu123";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() {
        try {
            Connection connection =
                DriverManager.getConnection(URL, USERNAME, PASSWORD);
            System.out.println("Database connected successfully!");
            return connection;
        } catch (SQLException e) {
            throw new RuntimeException("Database connection failed", e);
        }
    }
}
