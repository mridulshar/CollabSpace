package org.workspace.Servlets;

import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.workspace.Utils.DBConnection;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/TaskFetchServlet")
public class TaskFetchServlet extends HttpServlet {

    private static final Gson gson = new Gson();

    // Data classes for this servlet's use, updated with new fields
    public static class Task {
        public int id;
        public String text;
        public String priority;
        public boolean completed;
        public String created_at;
        public String completed_at;
        public String last_updated;

        public Task(int id, String text, String priority, boolean completed, String created_at, String completed_at, String last_updated) {
            this.id = id;
            this.text = text;
            this.priority = priority;
            this.completed = completed;
            this.created_at = created_at;
            this.completed_at = completed_at;
            this.last_updated = last_updated;
        }
    }

    public static class Event {
        public int id;
        public String text;
        public String priority;
        public String created_at;
        public String last_updated;

        public Event(int id, String text, String priority, String created_at, String last_updated) {
            this.id = id;
            this.text = text;
            this.priority = priority;
            this.created_at = created_at;
            this.last_updated = last_updated;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Redirect POST requests to GET
        doGet(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        // Set cache control headers to prevent caching
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        // Check authentication
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"status\":\"error\",\"error\":\"Authentication required. Please log in.\",\"tasks\":[],\"events\":{}}");
            }
            return;
        }

        int userId = (int) session.getAttribute("userId");
        System.out.println("TaskFetchServlet: Fetching data for user ID: " + userId);

        Map<String, Object> data = new HashMap<>();

        try {
            // Fetch all tasks (both completed and ongoing)
            List<Task> tasks = getAllTasksFromDB(userId);
            System.out.println("TaskFetchServlet: Retrieved " + tasks.size() + " tasks");

            // Count completed vs ongoing tasks for logging
            long completedCount = tasks.stream().filter(task -> task.completed).count();
            long ongoingCount = tasks.size() - completedCount;
            System.out.println("TaskFetchServlet: " + ongoingCount + " ongoing, " + completedCount + " completed tasks");

            // Fetch all events
            Map<String, List<Event>> events = getAllEventsFromDB(userId);
            System.out.println("TaskFetchServlet: Retrieved events for " + events.size() + " dates");

            data.put("status", "success");
            data.put("tasks", tasks);
            data.put("events", events);

        } catch (Exception e) {
            System.err.println("TaskFetchServlet: Error fetching data for user " + userId + ": " + e.getMessage());
            e.printStackTrace();

            data.put("status", "error");
            data.put("error", "Failed to fetch data from database");
            data.put("tasks", new ArrayList<>());
            data.put("events", new HashMap<>());
        }

        try (PrintWriter out = response.getWriter()) {
            String jsonResponse = gson.toJson(data);
            System.out.println("TaskFetchServlet: Sending response: " + jsonResponse.substring(0, Math.min(200, jsonResponse.length())) + "...");
            out.print(jsonResponse);
        }
    }

    private List<Task> getAllTasksFromDB(int userId) {
        List<Task> tasks = new ArrayList<>();

        // Updated query with new columns and better ordering
        String sql = "SELECT id, text, priority, completed, created_at, completed_at, last_updated FROM tasks WHERE user_id = ? ORDER BY completed ASC, id ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            System.out.println("TaskFetchServlet: Executing task query for user " + userId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String text = rs.getString("text");
                    String priority = rs.getString("priority");
                    boolean completed = rs.getBoolean("completed");
                    Timestamp createdAt = rs.getTimestamp("created_at");
                    Timestamp completedAt = rs.getTimestamp("completed_at");
                    Timestamp lastUpdated = rs.getTimestamp("last_updated");

                    // Validate data before creating task
                    if (text != null && !text.trim().isEmpty()) {
                        // Ensure priority has a valid value
                        if (priority == null || (!priority.equals("high") && !priority.equals("medium") && !priority.equals("low"))) {
                            priority = "medium"; // Default value
                        }

                        // Format Timestamps to ISO 8601 strings for consistent JSON
                        String createdAtStr = createdAt != null ? createdAt.toInstant().toString() : null;
                        String completedAtStr = completedAt != null ? completedAt.toInstant().toString() : null;
                        String lastUpdatedStr = lastUpdated != null ? lastUpdated.toInstant().toString() : null;

                        Task task = new Task(id, text.trim(), priority, completed, createdAtStr, completedAtStr, lastUpdatedStr);
                        tasks.add(task);

                        System.out.println("TaskFetchServlet: Loaded task - ID: " + id + ", Text: '" + text + "', Priority: " + priority + ", Completed: " + completed);
                    } else {
                        System.err.println("TaskFetchServlet: Skipping task with ID " + id + " due to null/empty text");
                    }
                }
            }

        } catch (SQLException e) {
            System.err.println("TaskFetchServlet: Database error while fetching tasks for user " + userId + ": " + e.getMessage());
            e.printStackTrace();
        }

        return tasks;
    }

    private Map<String, List<Event>> getAllEventsFromDB(int userId) {
        Map<String, List<Event>> events = new HashMap<>();

        // Updated query with new columns and better ordering
        String sql = "SELECT id, event_date, text, priority, created_at, last_updated FROM events WHERE user_id = ? ORDER BY event_date ASC, id ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            System.out.println("TaskFetchServlet: Executing event query for user " + userId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String date = rs.getString("event_date");
                    String text = rs.getString("text");
                    String priority = rs.getString("priority");
                    Timestamp createdAt = rs.getTimestamp("created_at");
                    Timestamp lastUpdated = rs.getTimestamp("last_updated");

                    // Validate data before creating event
                    if (date != null && !date.trim().isEmpty() && text != null && !text.trim().isEmpty()) {
                        // Ensure priority has a valid value
                        if (priority == null || (!priority.equals("high") && !priority.equals("medium") && !priority.equals("low"))) {
                            priority = "medium"; // Default value
                        }

                        // Format Timestamps to ISO 8601 strings
                        String createdAtStr = createdAt != null ? createdAt.toInstant().toString() : null;
                        String lastUpdatedStr = lastUpdated != null ? lastUpdated.toInstant().toString() : null;

                        Event event = new Event(id, text.trim(), priority, createdAtStr, lastUpdatedStr);
                        events.computeIfAbsent(date.trim(), k -> new ArrayList<>()).add(event);

                        System.out.println("TaskFetchServlet: Loaded event - ID: " + id + ", Date: " + date + ", Text: '" + text + "', Priority: " + priority);
                    } else {
                        System.err.println("TaskFetchServlet: Skipping event with ID " + id + " due to null/empty date or text");
                    }
                }
            }

        } catch (SQLException e) {
            System.err.println("TaskFetchServlet: Database error while fetching events for user " + userId + ": " + e.getMessage());
            e.printStackTrace();
        }

        return events;
    }
}