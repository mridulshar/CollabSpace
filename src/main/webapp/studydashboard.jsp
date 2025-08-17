<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="globalheader.jsp" %>
<%
    // --- Session Check ---
    String rawUsername = (String) session.getAttribute("username");
    if (rawUsername == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // --- Page Selection Logic ---
    // Get the 'page' parameter from the URL (e.g., "ai", "timer", "notes").
    String pageToInclude = request.getParameter("page");

    // If no parameter is present (e.g., first visit), default to 'ai'.
    if (pageToInclude == null || pageToInclude.isEmpty()) {
        pageToInclude = "ai";
    }

    // Determine the full path of the JSP file to include based on the parameter.
    String contentFile = "";
    switch (pageToInclude) {
        case "ai":
            contentFile = "AI.jsp";
            break;
        case "timer":
            contentFile = "timer.jsp";
            break;
        case "notes":
            contentFile = "Notes.jsp";
            break;
        default:
            // Fallback to AI.jsp if the parameter is something unexpected.
            contentFile = "AI.jsp";
            break;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Study Dashboard</title>
    <style>
        html, body { height: 100%; margin: 0; padding: 0; overflow: hidden; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', sans-serif; }
        .study-container { display: flex; height: 100vh; width: 100%; background-color: #1a1b26; color: #e0e0e0; }
        .study-sidebar { width: 250px; background-color: #16161e; padding: 20px; display: flex; flex-direction: column; gap: 15px; border-right: 1px solid #2a2a37; flex-shrink: 0; }

        /* Style the links to look like buttons */
        .sidebar-link {
            padding: 15px;
            border: none;
            background-color: #2a2a37;
            color: #a9b1d6;
            cursor: pointer;
            border-radius: 8px;
            text-align: left;
            font-size: 1rem;
            font-weight: 500;
            transition: background-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none; /* Remove underline from links */
        }
        .sidebar-link:hover { background-color: #2e3350; }

        /* Style for the active link */
        .sidebar-link.active {
            background-color: #3d59a1;
            color: #ffffff;
            box-shadow: 0 4px 15px rgba(61, 89, 161, 0.3);
            transform: translateY(-2px);
        }

        .study-content { flex: 1; padding: 25px; overflow-y: auto; height: 100%; box-sizing: border-box; }
    </style>
</head>
<body>
<div class="study-container">
    <div class="study-sidebar">
        <a href="studydashboard.jsp?page=ai" class="sidebar-link <%= "ai".equals(pageToInclude) ? "active" : "" %>">
            <i class="fas fa-robot"></i> AI Chat
        </a>

        <a href="studydashboard.jsp?page=timer" class="sidebar-link <%= "timer".equals(pageToInclude) ? "active" : "" %>">
            <i class="fas fa-clock"></i> Timer
        </a>

        <a href="studydashboard.jsp?page=notes" class="sidebar-link <%= "notes".equals(pageToInclude) ? "active" : "" %>">
            <i class="fas fa-sticky-note"></i> Notes
        </a>
    </div>

    <div class="study-content" id="study-content">
        <jsp:include page="<%= contentFile %>" />
    </div>
</div>
</body>
</html>