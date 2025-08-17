package org.workspace.Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.workspace.Utils.DBConnection;

@WebServlet("/ProgressDataServlet")
public class ProgressDataServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set response headers
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");

        PrintWriter out = response.getWriter();

        try {
            // Get user ID from session
            Long userId = getUserIdFromSession(request);
            if (userId == null) {
                sendErrorResponse(out, "User not logged in");
                return;
            }

            // Fetch data
            List<Map<String, Object>> tasks = fetchUserTasks(userId);
            Map<String, List<Map<String, Object>>> events = fetchUserEvents(userId);

            // Send success response
            sendSuccessResponse(out, tasks, events);

        } catch (Exception e) {
            e.printStackTrace();
            sendErrorResponse(out, "Failed to fetch data: " + e.getMessage());
        }
    }

    private Long getUserIdFromSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) {
            return null;
        }

        Object userIdObj = session.getAttribute("userId");
        if (userIdObj instanceof Integer) {
            return ((Integer) userIdObj).longValue();
        } else if (userIdObj instanceof Long) {
            return (Long) userIdObj;
        }
        return null;
    }

    private void sendErrorResponse(PrintWriter out, String message) {
        out.print("{\"status\":\"error\",\"error\":\"" + escapeJson(message) + "\"}");
        out.flush();
    }

    private void sendSuccessResponse(PrintWriter out, List<Map<String, Object>> tasks,
                                     Map<String, List<Map<String, Object>>> events) {
        StringBuilder json = new StringBuilder();
        json.append("{\"status\":\"success\",");
        json.append("\"tasks\":").append(tasksToJson(tasks)).append(",");
        json.append("\"events\":").append(eventsToJson(events));
        json.append("}");

        out.print(json.toString());
        out.flush();
    }

    private String tasksToJson(List<Map<String, Object>> tasks) {
        StringBuilder json = new StringBuilder("[");

        for (int i = 0; i < tasks.size(); i++) {
            if (i > 0) json.append(",");

            Map<String, Object> task = tasks.get(i);
            json.append("{");
            json.append("\"id\":").append(task.get("id")).append(",");
            json.append("\"text\":\"").append(escapeJson(getString(task, "text"))).append("\",");
            json.append("\"priority\":\"").append(escapeJson(getString(task, "priority"))).append("\",");
            json.append("\"completed\":").append(task.get("completed")).append(",");
            json.append("\"created_at\":").append(getJsonString(task, "created_at")).append(",");
            json.append("\"completed_at\":").append(getJsonString(task, "completed_at")).append(",");
            json.append("\"status\":\"").append(task.get("completed").equals(true) ? "completed" : "pending").append("\"");
            json.append("}");
        }

        json.append("]");
        return json.toString();
    }

    private String eventsToJson(Map<String, List<Map<String, Object>>> events) {
        StringBuilder json = new StringBuilder("{");
        boolean first = true;

        for (Map.Entry<String, List<Map<String, Object>>> entry : events.entrySet()) {
            if (!first) json.append(",");
            first = false;

            json.append("\"").append(escapeJson(entry.getKey())).append("\":[");
            List<Map<String, Object>> eventList = entry.getValue();

            for (int i = 0; i < eventList.size(); i++) {
                if (i > 0) json.append(",");

                Map<String, Object> event = eventList.get(i);
                json.append("{");
                json.append("\"id\":").append(event.get("id")).append(",");
                json.append("\"text\":\"").append(escapeJson(getString(event, "text"))).append("\",");
                json.append("\"priority\":\"").append(escapeJson(getString(event, "priority"))).append("\",");
                json.append("\"created_at\":").append(getJsonString(event, "created_at"));
                json.append("}");
            }
            json.append("]");
        }

        json.append("}");
        return json.toString();
    }

    private String getString(Map<String, Object> map, String key) {
        Object value = map.get(key);
        return value != null ? value.toString() : "";
    }

    private String getJsonString(Map<String, Object> map, String key) {
        Object value = map.get(key);
        return value != null ? "\"" + escapeJson(value.toString()) + "\"" : "null";
    }

    private String escapeJson(String text) {
        if (text == null) return "";
        return text.replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t")
                .replace("\\", "\\\\");
    }

    private List<Map<String, Object>> fetchUserTasks(long userId) throws SQLException {
        List<Map<String, Object>> tasks = new ArrayList<>();
        String sql = "SELECT id, text, priority, completed, created_at, completed_at " +
                "FROM tasks WHERE user_id = ? ORDER BY created_at DESC LIMIT 10";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setLong(1, userId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> task = new HashMap<>();
                    task.put("id", rs.getLong("id"));
                    task.put("text", rs.getString("text"));
                    task.put("priority", rs.getString("priority"));
                    task.put("completed", rs.getBoolean("completed"));

                    // Handle timestamps safely
                    if (rs.getTimestamp("created_at") != null) {
                        task.put("created_at", rs.getTimestamp("created_at").toString());
                    } else {
                        task.put("created_at", null);
                    }

                    if (rs.getTimestamp("completed_at") != null) {
                        task.put("completed_at", rs.getTimestamp("completed_at").toString());
                    } else {
                        task.put("completed_at", null);
                    }

                    tasks.add(task);
                }
            }
        }
        return tasks;
    }

    private Map<String, List<Map<String, Object>>> fetchUserEvents(long userId) throws SQLException {
        Map<String, List<Map<String, Object>>> events = new HashMap<>();
        String sql = "SELECT id, event_date, text, priority, created_at " +
                "FROM events WHERE user_id = ? ORDER BY event_date DESC, created_at DESC LIMIT 20";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setLong(1, userId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    String eventDate = rs.getString("event_date");
                    if (eventDate == null) eventDate = "No Date";

                    Map<String, Object> event = new HashMap<>();
                    event.put("id", rs.getLong("id"));
                    event.put("text", rs.getString("text"));
                    event.put("priority", rs.getString("priority"));

                    if (rs.getTimestamp("created_at") != null) {
                        event.put("created_at", rs.getTimestamp("created_at").toString());
                    } else {
                        event.put("created_at", null);
                    }

                    // Group events by date
                    events.computeIfAbsent(eventDate, k -> new ArrayList<>()).add(event);
                }
            }
        }
        return events;
    }
}