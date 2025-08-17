<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Sidebar.jsp -->

<div class="sidebar">
    <div class="sidebar-header">
        <h2>Sidebar</h2>
        <p>Welcome, <%= session.getAttribute("username") != null ? session.getAttribute("username") : "User" %></p>
    </div>

    <div class="sidebar-buttons">
        <a href="Progress.jsp" class="sidebar-btn">Progress</a>
        <a href="taskmanager.jsp" class="sidebar-btn">Tasks</a>
        <a href="study.jsp" class="sidebar-btn">Study</a>
        <a href="scheduler.jsp" class="sidebar-btn">Schedule</a>
        <a href="logout.jsp" class="sidebar-btn logout-btn">Logout</a>
    </div>
</div>

<style>
    /* Sidebar Container */
    .sidebar {
        width: 220px;
        height: 100vh;
        background-color: #1f2430;
        color: #fff;
        padding: 20px;
        display: flex;
        flex-direction: column;
        justify-content: flex-start;
    }

    /* Sidebar Header */
    .sidebar-header h2 {
        font-size: 1.5em;
        margin-bottom: 5px;
        color: #7c7cff;
    }

    .sidebar-header p {
        font-size: 0.9em;
        color: #b0b0c3;
    }

    /* Buttons Container */
    .sidebar-buttons {
        margin-top: 30px;
        display: flex;
        flex-direction: column;
        gap: 15px;
    }

    /* Buttons Styling */
    .sidebar-btn {
        display: block;
        padding: 12px 15px;
        text-decoration: none;
        color: #fff;
        background-color: #2a2f44;
        border-radius: 8px;
        transition: all 0.3s ease;
        font-weight: 500;
    }

    .sidebar-btn:hover {
        background-color: #4b4ff2;
        color: #fff;
        transform: translateX(5px);
    }

    /* Logout Button Special Style */
    .logout-btn {
        margin-top: auto;
        background-color: #ff4b5c;
    }

    .logout-btn:hover {
        background-color: #ff2c3d;
        transform: translateX(5px);
    }
</style>
