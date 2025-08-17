package org.workspace.Utils; // Or your equivalent utility package

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // JDBC URL for a PostgreSQL server running on localhost
    private static final String JDBC_URL = "jdbc:postgresql://localhost:5432/CollabSpace";
    // Your PostgreSQL username
    private static final String JDBC_USER = "postgres";
    // Your PostgreSQL password
    private static final String JDBC_PASSWORD = "00mridul$$";

    // Static block to load the driver once when the class is loaded
    static {
        try {
            // Load the PostgreSQL JDBC driver
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Failed to load PostgreSQL JDBC driver.", e);
        }
    }

    // Private constructor to prevent instantiation
    private DBConnection() {}

    /**
     * Gets a new connection to the database.
     * The calling method is responsible for closing this connection.
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
    }
}