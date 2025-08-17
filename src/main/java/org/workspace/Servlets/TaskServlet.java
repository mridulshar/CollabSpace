package org.workspace.Servlets;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.workspace.Utils.DBConnection;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.lang.reflect.Type;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Map;

@WebServlet("/TaskServlet")
public class TaskServlet extends HttpServlet {

    private static final Gson gson = new Gson();

    // These classes are not used in the servlet's logic but are good for clarity
    // public static class Task {
    //     public int id;
    //     public String text;
    //     public String priority;
    //     public boolean completed;
    //     public Task(int id, String text, String priority, boolean completed) {
    //         this.id = id; this.text = text; this.priority = priority; this.completed = completed;
    //     }
    // }

    // public static class Event {
    //     public int id;
    //     public String text;
    //     public String priority;
    //     public Event(int id, String text, String priority) {
    //         this.id = id; this.text = text; this.priority = priority;
    //     }
    // }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // This servlet no longer handles GET requests.
        response.setStatus(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.print("{\"error\":\"GET method is not supported for this servlet. Please use TaskFetchServlet instead.\"}");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        // Read request body
        StringBuilder sb = new StringBuilder();
        try (BufferedReader reader = request.getReader()) {
            String line;
            while ((line = reader.readLine()) != null) sb.append(line);
        }

        // Check authentication
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"status\":\"error\",\"error\":\"Authentication required. Please log in.\"}");
            }
            return;
        }
        int userId = (int) session.getAttribute("userId");

        // Parse JSON payload
        Map<String, Object> payload;
        try {
            Type type = new TypeToken<Map<String, Object>>(){}.getType();
            payload = gson.fromJson(sb.toString(), type);
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"status\":\"error\",\"error\":\"Invalid JSON payload.\"}");
            }
            return;
        }

        String action = (String) payload.get("action");
        if (action == null || action.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"status\":\"error\",\"error\":\"Action parameter is required.\"}");
            }
            return;
        }

        try (PrintWriter out = response.getWriter()) {
            switch (action) {
                case "addTask":
                    handleAddTask(payload, out, userId);
                    break;
                case "updateTask":
                    handleUpdateTask(payload, out, userId);
                    break;
                case "deleteTask":
                    handleDeleteTask(payload, out, userId);
                    break;
                case "addEvent":
                    handleAddEvent(payload, out, userId);
                    break;
                case "deleteEvent":
                    handleDeleteEvent(payload, out, userId);
                    break;
                default:
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"status\":\"error\",\"error\":\"Invalid action: " + action + "\"}");
                    break;
            }
        }
    }

    private void handleAddTask(Map<String, Object> payload, PrintWriter out, int userId) {
        try {
            String text = (String) payload.get("text");
            String priority = (String) payload.get("priority");

            // Validate input
            if (text == null || text.trim().isEmpty()) {
                out.print("{\"status\":\"error\",\"message\":\"Task text cannot be empty.\"}");
                return;
            }
            if (priority == null || (!priority.equals("high") && !priority.equals("medium") && !priority.equals("low"))) {
                priority = "medium"; // Default priority
            }

            String sql = "INSERT INTO tasks (user_id, text, priority, completed) VALUES (?, ?, ?, ?)";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

                pstmt.setInt(1, userId);
                pstmt.setString(2, text.trim());
                pstmt.setString(3, priority);
                pstmt.setBoolean(4, false);

                int affectedRows = pstmt.executeUpdate();
                if (affectedRows == 0) {
                    out.print("{\"status\":\"error\",\"message\":\"Failed to insert task.\"}");
                    return;
                }

                try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int newId = generatedKeys.getInt(1);
                        out.print("{\"status\":\"success\",\"id\":" + newId + ",\"message\":\"Task added successfully.\"}");
                    } else {
                        out.print("{\"status\":\"success\",\"message\":\"Task added successfully.\"}");
                    }
                }
            }
        } catch (SQLException e) {
            System.err.println("Database error in handleAddTask: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"Database error occurred while adding task.\"}");
        } catch (Exception e) {
            System.err.println("Unexpected error in handleAddTask: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"An unexpected error occurred.\"}");
        }
    }

    private void handleUpdateTask(Map<String, Object> payload, PrintWriter out, int userId) {
        try {
            // Validate input
            if (payload.get("id") == null) {
                out.print("{\"status\":\"error\",\"message\":\"Task ID is required.\"}");
                return;
            }
            if (payload.get("completed") == null) {
                out.print("{\"status\":\"error\",\"message\":\"Completed status is required.\"}");
                return;
            }

            int id = ((Number) payload.get("id")).intValue();
            boolean completed = (Boolean) payload.get("completed");

            // Use a conditional statement to update completed_at and last_updated
            String sql;
            if (completed) {
                // Set completed_at to now and last_updated to now
                sql = "UPDATE tasks SET completed = ?, completed_at = CURRENT_TIMESTAMP, last_updated = CURRENT_TIMESTAMP WHERE id = ? AND user_id = ?";
            } else {
                // Set completed_at to NULL and last_updated to now
                sql = "UPDATE tasks SET completed = ?, completed_at = NULL, last_updated = CURRENT_TIMESTAMP WHERE id = ? AND user_id = ?";
            }

            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql)) {

                pstmt.setBoolean(1, completed);
                pstmt.setInt(2, id);
                pstmt.setInt(3, userId);

                int affectedRows = pstmt.executeUpdate();
                if (affectedRows == 0) {
                    out.print("{\"status\":\"error\",\"message\":\"Task not found or you don't have permission to update it.\"}");
                } else {
                    String status = completed ? "completed" : "reopened";
                    out.print("{\"status\":\"success\",\"message\":\"Task " + status + " successfully.\"}");
                }
            }
        } catch (SQLException e) {
            System.err.println("Database error in handleUpdateTask: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"Database error occurred while updating task.\"}");
        } catch (Exception e) {
            System.err.println("Unexpected error in handleUpdateTask: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"An unexpected error occurred.\"}");
        }
    }

    private void handleDeleteTask(Map<String, Object> payload, PrintWriter out, int userId) {
        try {
            // Validate input
            if (payload.get("id") == null) {
                out.print("{\"status\":\"error\",\"message\":\"Task ID is required.\"}");
                return;
            }

            int id = ((Number) payload.get("id")).intValue();

            String sql = "DELETE FROM tasks WHERE id = ? AND user_id = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql)) {

                pstmt.setInt(1, id);
                pstmt.setInt(2, userId);

                int affectedRows = pstmt.executeUpdate();
                if (affectedRows == 0) {
                    out.print("{\"status\":\"error\",\"message\":\"Task not found or you don't have permission to delete it.\"}");
                } else {
                    out.print("{\"status\":\"success\",\"message\":\"Task deleted successfully.\"}");
                }
            }
        } catch (SQLException e) {
            System.err.println("Database error in handleDeleteTask: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"Database error occurred while deleting task.\"}");
        } catch (Exception e) {
            System.err.println("Unexpected error in handleDeleteTask: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"An unexpected error occurred.\"}");
        }
    }

    private void handleAddEvent(Map<String, Object> payload, PrintWriter out, int userId) {
        try {
            String date = (String) payload.get("date");
            String text = (String) payload.get("text");
            String priority = (String) payload.get("priority");

            // Validate input
            if (date == null || date.trim().isEmpty()) {
                out.print("{\"status\":\"error\",\"message\":\"Event date is required.\"}");
                return;
            }
            if (text == null || text.trim().isEmpty()) {
                out.print("{\"status\":\"error\",\"message\":\"Event text cannot be empty.\"}");
                return;
            }
            if (priority == null || (!priority.equals("high") && !priority.equals("medium") && !priority.equals("low"))) {
                priority = "medium"; // Default priority
            }

            String sql = "INSERT INTO events (user_id, event_date, text, priority) VALUES (?, ?, ?, ?)";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

                pstmt.setInt(1, userId);
                pstmt.setString(2, date.trim());
                pstmt.setString(3, text.trim());
                pstmt.setString(4, priority);

                int affectedRows = pstmt.executeUpdate();
                if (affectedRows == 0) {
                    out.print("{\"status\":\"error\",\"message\":\"Failed to insert event.\"}");
                    return;
                }

                try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int newId = generatedKeys.getInt(1);
                        out.print("{\"status\":\"success\",\"id\":" + newId + ",\"message\":\"Event added successfully.\"}");
                    } else {
                        out.print("{\"status\":\"success\",\"message\":\"Event added successfully.\"}");
                    }
                }
            }
        } catch (SQLException e) {
            System.err.println("Database error in handleAddEvent: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"Database error occurred while adding event.\"}");
        } catch (Exception e) {
            System.err.println("Unexpected error in handleAddEvent: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"An unexpected error occurred.\"}");
        }
    }

    private void handleDeleteEvent(Map<String, Object> payload, PrintWriter out, int userId) {
        try {
            // Validate input
            if (payload.get("id") == null) {
                out.print("{\"status\":\"error\",\"message\":\"Event ID is required.\"}");
                return;
            }

            int id = ((Number) payload.get("id")).intValue();

            String sql = "DELETE FROM events WHERE id = ? AND user_id = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement pstmt = conn.prepareStatement(sql)) {

                pstmt.setInt(1, id);
                pstmt.setInt(2, userId);

                int affectedRows = pstmt.executeUpdate();
                if (affectedRows == 0) {
                    out.print("{\"status\":\"error\",\"message\":\"Event not found or you don't have permission to delete it.\"}");
                } else {
                    out.print("{\"status\":\"success\",\"message\":\"Event deleted successfully.\"}");
                }
            }
        } catch (SQLException e) {
            System.err.println("Database error in handleDeleteEvent: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"Database error occurred while deleting event.\"}");
        } catch (Exception e) {
            System.err.println("Unexpected error in handleDeleteEvent: " + e.getMessage());
            e.printStackTrace();
            out.print("{\"status\":\"error\",\"message\":\"An unexpected error occurred.\"}");
        }
    }
}