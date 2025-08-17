<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="org.workspace.Utils.DBConnection" %>

<%
    // Get username from session.
    String rawUsername = (String) session.getAttribute("username");
    String userEmail = "";
    String userMessage = "";

    // Check if the user is logged in
    if (rawUsername != null) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // Get connection from your utility class
            conn = DBConnection.getConnection();

            // First, find the user's ID to use in subsequent queries
            String findIdSql = "SELECT id, email FROM users WHERE username = ?";
            pstmt = conn.prepareStatement(findIdSql);
            pstmt.setString(1, rawUsername);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                userEmail = rs.getString("email");
                session.setAttribute("userId", rs.getLong("id")); // Store user ID in session
            } else {
                userMessage = "User profile not found.";
            }

        } catch (Exception e) {
            e.printStackTrace();
            userMessage = "Error loading profile data: " + e.getMessage();
        } finally {
            // Close resources
            try { if (rs != null) rs.close(); } catch (SQLException se) {}
            try { if (pstmt != null) pstmt.close(); } catch (SQLException se) {}
            try { if (conn != null) conn.close(); } catch (SQLException se) {}
        }
    } else {
        userMessage = "Please log in to view this page.";
    }
%>

<style>
    /* Base styles from your provided images */
    :root {
        --bg-color: #16161e;
        --card-bg-color: #24283b;
        --text-color: #c0caf5;
        --heading-color: #7aa2f7;
        --border-color: #3b4261;
        --success-color: #9ece6a;
        --error-color: #f7768e;
        --button-bg-1: #3d59a1;
        --button-bg-2: #5675c9;
        --button-bg-3: #56b6c2;
        --button-bg-4: #4b9baf;
    }

    body, html {
        background-color: var(--bg-color);
        color: var(--text-color);
        font-family: 'Inter', sans-serif;
        margin: 0;
        padding: 0;
        height: 100%;
        overflow-x: hidden;
    }

    .profile-wrapper {
        height: 100%;
        width: 100%;
        padding: 20px 40px;
        box-sizing: border-box;
        overflow-y: auto;
    }

    .profile-header h2 {
        margin: 0 0 30px 0;
        color: var(--heading-color);
        font-size: 2rem;
        font-weight: 600;
        border-bottom: 1px solid var(--border-color);
        padding-bottom: 15px;
    }

    .profile-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 40px;
    }

    .profile-section {
        background-color: var(--card-bg-color);
        padding: 30px;
        border-radius: 16px;
    }

    .profile-section h3 {
        margin-top: 0;
        margin-bottom: 25px;
        color: var(--heading-color);
        font-size: 1.4rem;
    }

    .form-group {
        margin-bottom: 20px;
        display: flex;
        flex-direction: column;
    }

    .form-group label {
        color: var(--text-color);
        margin-bottom: 8px;
        font-size: 0.9rem;
        font-weight: 500;
    }

    .form-group input {
        padding: 12px 15px;
        font-size: 1rem;
        background-color: var(--card-bg-color);
        border: 1px solid var(--border-color);
        border-radius: 8px;
        color: var(--text-color);
        font-family: inherit;
        transition: border-color 0.3s ease;
    }

    .form-group input:focus {
        outline: none;
        border-color: var(--heading-color);
    }

    .form-group input[disabled] {
        background-color: #2a2a37;
        cursor: not-allowed;
    }

    .profile-btn {
        width: 100%;
        padding: 14px;
        font-size: 1.1rem;
        font-weight: 600;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 10px;
    }

    #updateProfileBtn {
        background: linear-gradient(90deg, var(--button-bg-1), var(--button-bg-2));
        color: #ffffff;
    }
    #updateProfileBtn:hover {
        box-shadow: 0 5px 15px rgba(61, 89, 161, 0.4);
    }

    #changePasswordBtn {
        background: linear-gradient(90deg, var(--button-bg-3), var(--button-bg-4));
        color: #ffffff;
    }
    #changePasswordBtn:hover {
        box-shadow: 0 5px 15px rgba(86, 182, 194, 0.3);
    }

    /* --- Toast Notification --- */
    .toast {
        position: fixed;
        bottom: 30px;
        left: 50%;
        transform: translateX(-50%) translateY(100px);
        padding: 15px 25px;
        border-radius: 8px;
        font-weight: 500;
        color: #ffffff;
        opacity: 0;
        visibility: hidden;
        transition: transform 0.4s ease, opacity 0.4s ease;
        z-index: 1000;
    }
    .toast.show {
        transform: translateX(-50%) translateY(0);
        opacity: 1;
        visibility: visible;
    }
    .toast.success { background-color: var(--success-color); }
    .toast.error { background-color: var(--error-color); }

    /* Responsive adjustments */
    @media (max-width: 900px) {
        .profile-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="profile-wrapper">
    <div class="profile-header">
        <h2>Account Settings</h2>
    </div>

    <% if (rawUsername == null) { %>
    <div class="profile-section" style="text-align: center;">
        <p><%= userMessage %></p>
    </div>
    <% } else { %>
    <div class="profile-grid">
        <!-- Personal Information Section -->
        <div class="profile-section">
            <h3>Personal Information</h3>
            <form id="profileForm" action="ProfileServlet" method="post">
                <input type="hidden" name="action" value="updateProfile">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" value="<%= rawUsername %>" disabled>
                </div>
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" value="<%= userEmail %>">
                </div>
                <button type="submit" id="updateProfileBtn" class="profile-btn">Update Profile</button>
            </form>
        </div>

        <!-- Security Section -->
        <div class="profile-section">
            <h3>Security</h3>
            <form id="passwordForm" action="ProfileServlet" method="post">
                <input type="hidden" name="action" value="changePassword">
                <div class="form-group">
                    <label for="currentPassword">Current Password</label>
                    <input type="password" id="currentPassword" name="currentPassword">
                </div>
                <div class="form-group">
                    <label for="newPassword">New Password</label>
                    <input type="password" id="newPassword" name="newPassword">
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm New Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword">
                </div>
                <button type="submit" id="changePasswordBtn" class="profile-btn">Change Password</button>
            </form>
        </div>
    </div>
    <% } %>
</div>

<!-- Toast Notification Element -->
<div id="toast" class="toast"></div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        const profileForm = document.getElementById('profileForm');
        const passwordForm = document.getElementById('passwordForm');
        const newPasswordInput = document.getElementById('newPassword');
        const confirmPasswordInput = document.getElementById('confirmPassword');
        const toast = document.getElementById('toast');

        function showToast(message, type = 'success') {
            toast.textContent = message;
            toast.className = 'toast show ' + type;
            setTimeout(() => {
                toast.className = 'toast ' + type;
            }, 3000);
        }

        if (profileForm) {
            profileForm.addEventListener('submit', async (e) => {
                e.preventDefault();
                const formData = new FormData(profileForm);

                const response = await fetch(profileForm.action, {
                    method: 'POST',
                    body: new URLSearchParams(formData)
                });
                const result = await response.json();

                if (result.success) {
                    showToast(result.message, "success");
                } else {
                    showToast(result.message, "error");
                }
            });
        }

        if (passwordForm) {
            passwordForm.addEventListener('submit', async (e) => {
                e.preventDefault();
                const newPassword = newPasswordInput.value;
                const confirmPassword = confirmPasswordInput.value;

                if (newPassword.length < 6) {
                    showToast("New password must be at least 6 characters.", "error");
                    return;
                }

                if (newPassword !== confirmPassword) {
                    showToast("New passwords do not match.", "error");
                    return;
                }

                const formData = new FormData(passwordForm);

                const response = await fetch(passwordForm.action, {
                    method: 'POST',
                    body: new URLSearchParams(formData)
                });
                const result = await response.json();

                if (result.success) {
                    showToast(result.message, "success");
                    passwordForm.reset();
                } else {
                    showToast(result.message, "error");
                }
            });
        }
    });
</script>
