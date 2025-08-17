package org.workspace.Utils;

import java.sql.Connection;
import java.sql.Statement;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DatabaseInitializer {

    public static void initialize() {
        // SQL statement for the 'users' table (unchanged)
        String createUsersTableSQL = "CREATE TABLE IF NOT EXISTS users (" +
                "id BIGSERIAL PRIMARY KEY," +
                "username VARCHAR(50) UNIQUE NOT NULL," +
                "email VARCHAR(255) UNIQUE NOT NULL," +
                "password VARCHAR(255) NOT NULL" +
                ");";

        // Enhanced SQL for 'tasks' table with BIGINT user_id to match users.id
        String createTasksTableSQL = "CREATE TABLE IF NOT EXISTS tasks (" +
                "id BIGSERIAL PRIMARY KEY," +
                "user_id BIGINT NOT NULL," +
                "text VARCHAR(255) NOT NULL," +
                "priority VARCHAR(50) CHECK (priority IN ('high', 'medium', 'low'))," +
                "completed BOOLEAN DEFAULT FALSE," +
                "created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP," +
                "completed_at TIMESTAMP WITH TIME ZONE," +
                "last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP," +
                "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE" +
                ");";

        // Enhanced SQL for 'events' table with BIGINT user_id to match users.id
        String createEventsTableSQL = "CREATE TABLE IF NOT EXISTS events (" +
                "id BIGSERIAL PRIMARY KEY," +
                "user_id BIGINT NOT NULL," +
                "event_date VARCHAR(10) NOT NULL," +
                "text VARCHAR(255) NOT NULL," +
                "priority VARCHAR(50) CHECK (priority IN ('high', 'medium', 'low'))," +
                "created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP," +
                "last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP," +
                "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE" +
                ");";

        // Indexes for better performance
        String createTaskIndexesSQL = "CREATE INDEX IF NOT EXISTS idx_tasks_user_id ON tasks(user_id);" +
                "CREATE INDEX IF NOT EXISTS idx_tasks_completed ON tasks(completed);" +
                "CREATE INDEX IF NOT EXISTS idx_tasks_priority ON tasks(priority);";

        String createEventIndexesSQL = "CREATE INDEX IF NOT EXISTS idx_events_user_id ON events(user_id);" +
                "CREATE INDEX IF NOT EXISTS idx_events_date ON events(event_date);";

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {

            // Create tables
            stmt.execute(createUsersTableSQL);
            stmt.execute(createTasksTableSQL);
            stmt.execute(createEventsTableSQL);

            // Create indexes
            stmt.execute(createTaskIndexesSQL);
            stmt.execute(createEventIndexesSQL);

            // Add new columns and constraints to existing tables if they don't exist
            addMissingColumns(conn);

            System.out.println("Database schema initialized successfully.");

        } catch (SQLException e) {
            System.err.println("Error initializing database schema:");
            e.printStackTrace();
            throw new RuntimeException("Failed to initialize database schema", e);
        }
    }

    /**
     * This method adds new columns and constraints to existing tables if they do not exist.
     * It uses checks against system tables to avoid syntax errors on subsequent runs.
     */
    private static void addMissingColumns(Connection conn) throws SQLException {
        try (Statement stmt = conn.createStatement()) {
            // Add missing columns to tasks table using IF NOT EXISTS syntax
            stmt.execute("ALTER TABLE tasks ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP");
            stmt.execute("ALTER TABLE tasks ADD COLUMN IF NOT EXISTS completed_at TIMESTAMP WITH TIME ZONE");
            stmt.execute("ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP");

            // Add missing columns to events table using IF NOT EXISTS syntax
            stmt.execute("ALTER TABLE events ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP");
            stmt.execute("ALTER TABLE events ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP");

            // Fix user_id column type if it's INT instead of BIGINT
            fixUserIdColumnType(conn);

            // Add foreign key constraints if they don't exist
            addForeignKeyConstraint(conn, "tasks", "fk_tasks_user", "user_id", "users", "id");
            addForeignKeyConstraint(conn, "events", "fk_events_user", "user_id", "users", "id");

            // Add check constraints if they don't exist
            addCheckConstraint(conn, "tasks", "chk_task_priority", "priority IN ('high', 'medium', 'low')");
            addCheckConstraint(conn, "events", "chk_event_priority", "priority IN ('high', 'medium', 'low')");
        }
    }

    /**
     * Fix user_id column type from INT to BIGINT if needed
     */
    private static void fixUserIdColumnType(Connection conn) throws SQLException {
        String checkTasksColumn = "SELECT data_type FROM information_schema.columns WHERE table_name='tasks' AND column_name='user_id'";
        String checkEventsColumn = "SELECT data_type FROM information_schema.columns WHERE table_name='events' AND column_name='user_id'";

        try (PreparedStatement stmt = conn.prepareStatement(checkTasksColumn);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next() && "integer".equals(rs.getString("data_type"))) {
                // Drop foreign key first, then alter column, then add it back
                try (Statement alterStmt = conn.createStatement()) {
                    alterStmt.execute("ALTER TABLE tasks DROP CONSTRAINT IF EXISTS fk_tasks_user");
                    alterStmt.execute("ALTER TABLE tasks ALTER COLUMN user_id TYPE BIGINT");
                    System.out.println("Fixed tasks.user_id column type to BIGINT");
                }
            }
        }

        try (PreparedStatement stmt = conn.prepareStatement(checkEventsColumn);
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next() && "integer".equals(rs.getString("data_type"))) {
                try (Statement alterStmt = conn.createStatement()) {
                    alterStmt.execute("ALTER TABLE events DROP CONSTRAINT IF EXISTS fk_events_user");
                    alterStmt.execute("ALTER TABLE events ALTER COLUMN user_id TYPE BIGINT");
                    System.out.println("Fixed events.user_id column type to BIGINT");
                }
            }
        }
    }

    /**
     * Helper method to add a foreign key constraint if it does not already exist.
     */
    private static void addForeignKeyConstraint(Connection conn, String tableName, String constraintName, String columnName, String foreignTable, String foreignColumn) throws SQLException {
        String checkSql = "SELECT conname FROM pg_constraint WHERE conrelid = ?::regclass AND conname = ?";
        String addSql = "ALTER TABLE " + tableName + " ADD CONSTRAINT " + constraintName + " FOREIGN KEY (" + columnName + ") REFERENCES " + foreignTable + "(" + foreignColumn + ") ON DELETE CASCADE";

        try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
            checkStmt.setString(1, tableName);
            checkStmt.setString(2, constraintName);
            try (ResultSet rs = checkStmt.executeQuery()) {
                if (!rs.next()) {
                    // Constraint does not exist, so add it
                    try (Statement addStmt = conn.createStatement()) {
                        System.out.println("Adding foreign key constraint " + constraintName + " to table " + tableName);
                        addStmt.execute(addSql);
                    }
                } else {
                    System.out.println("Foreign key constraint " + constraintName + " already exists on table " + tableName);
                }
            }
        }
    }

    /**
     * Helper method to add a check constraint if it does not already exist.
     */
    private static void addCheckConstraint(Connection conn, String tableName, String constraintName, String checkClause) throws SQLException {
        String checkSql = "SELECT conname FROM pg_constraint WHERE conrelid = ?::regclass AND conname = ?";
        String addSql = "ALTER TABLE " + tableName + " ADD CONSTRAINT " + constraintName + " CHECK (" + checkClause + ")";

        try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
            checkStmt.setString(1, tableName);
            checkStmt.setString(2, constraintName);
            try (ResultSet rs = checkStmt.executeQuery()) {
                if (!rs.next()) {
                    // Constraint does not exist, so add it
                    try (Statement addStmt = conn.createStatement()) {
                        System.out.println("Adding check constraint " + constraintName + " to table " + tableName);
                        addStmt.execute(addSql);
                    }
                } else {
                    System.out.println("Check constraint " + constraintName + " already exists on table " + tableName);
                }
            }
        }
    }
}