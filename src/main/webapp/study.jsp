<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="globalheader.jsp" %>
<%
    // Ensure user is logged in
    String rawUsername = (String) session.getAttribute("username");
    if (rawUsername == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    // Sanitize username for safe display
    String safeUsername = rawUsername
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;");
%>

<style>
    /* Main layout container */
    .study-container {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        width: 100%;
        background-color: #1a1b26;
        color: #e0e0e0;
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
        padding: 2rem;
    }

    /* Main content area */
    .study-content {
        padding: 40px;
        text-align: center;
        max-width: 950px;
        width: 100%;
    }

    /* Styles for the welcome message */
    .welcome-message h1 {
        font-size: 3.2rem;
        font-weight: 700;
        color: #c0caf5;
        margin: 0;
        text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
    }

    .welcome-message span {
        color: #7aa2f7;
        font-weight: 700;
    }

    .welcome-message p {
        font-size: 1.25rem;
        color: #a9b1d6;
        margin-top: 15px;
        margin-bottom: 60px;
        max-width: 600px;
        margin-left: auto;
        margin-right: auto;
    }

    /* A 3-column grid for the cards */
    .features-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 30px;
        margin-bottom: 70px;
    }

    /* Enhanced card styling */
    .feature-card {
        background-color: #24283b;
        padding: 35px 25px;
        border-radius: 16px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        cursor: pointer;
    }

    .feature-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 10px 30px rgba(122, 162, 247, 0.2);
    }

    .feature-card i {
        font-size: 2.8rem;
        margin-bottom: 20px;
        color: #7aa2f7;
        transition: color 0.3s ease;
    }

    .feature-card:hover i {
        color: #9ece6a;
    }

    .feature-card h3 {
        font-size: 1.6rem;
        color: #c0caf5;
        margin-bottom: 12px;
    }

    .feature-card p {
        font-size: 1rem;
        color: #a9b1d6;
        line-height: 1.6;
    }

    /* Redesigned Start Study button */
    #startStudyBtn {
        padding: 18px 50px;
        font-size: 1.2rem;
        font-weight: 600;
        color: #ffffff;
        background: linear-gradient(90deg, #7aa2f7, #3d59a1);
        border: none;
        border-radius: 50px;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 5px 20px rgba(61, 89, 161, 0.4);
    }

    #startStudyBtn:hover {
        transform: translateY(-4px) scale(1.05);
        box-shadow: 0 8px 30px rgba(122, 162, 247, 0.5);
    }
</style>

<div class="study-container">
    <div class="study-content" id="study-content">
        <div class="welcome-message">
            <h1>Welcome, <span><%= safeUsername %></span>!</h1>
            <p>Your journey to mastery begins now. Choose your tool or dive into a deep work session.</p>
        </div>

        <div class="features-grid">
            <div class="feature-card" data-target="ai">
                <i class="fas fa-robot"></i>
                <h3>AI Assistant</h3>
                <p>Get instant help, explanations, and ideas.</p>
            </div>
            <div class="feature-card" data-target="timer">
                <i class="fas fa-clock"></i>
                <h3>Focus Timer</h3>
                <p>Manage time effectively with proven techniques.</p>
            </div>
            <div class="feature-card" data-target="notes">
                <i class="fas fa-sticky-note"></i>
                <h3>Digital Notes</h3>
                <p>Jot down thoughts and organize study material.</p>
            </div>
        </div>

        <button id="startStudyBtn">🚀 Start Focused Session</button>
    </div>
</div>

<script>
    const baseUrl = '<%= request.getContextPath() %>/studydashboard.jsp';
    const dashboardWindowName = 'studyDashboardWindow';

    /**
     * Opens or focuses the study dashboard window.
     * This function now opens the base URL without any parameters.
     */
    function openDashboard() {
        const windowFeatures = 'width=1400,height=900,resizable=yes,scrollbars=yes,status=yes';

        // Open the window with a fixed name. This reuses the window if it exists.
        const studyWindow = window.open(baseUrl, dashboardWindowName, windowFeatures);

        // If the window was already open, focus it to bring it to the front.
        if (window.focus && studyWindow) {
            studyWindow.focus();
        }
    }

    // Add a click listener for the main 'Start Study' button
    document.getElementById('startStudyBtn').addEventListener('click', function() {
        openDashboard();
    });

    // --- THIS IS THE FIX ---
    // Add click listeners for each feature card.
    // They now call the exact same function as the button.
    document.querySelectorAll('.feature-card').forEach(card => {
        card.addEventListener('click', function() {
            openDashboard();
        });
    });
</script>