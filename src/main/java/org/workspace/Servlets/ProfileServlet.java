package org.workspace.Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.mindrot.jbcrypt.BCrypt;
import org.workspace.Utils.DBConnection;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        String action = request.getParameter("action");
        String username = (String) request.getSession().getAttribute("username");

        if (username == null) {
            out.print("<p class='error'>User not logged in.</p>");
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            long userId = -1;

            // Fetch the user's ID using their username from the session
            String findIdSql = "SELECT id FROM users WHERE username = ?";
            pstmt = conn.prepareStatement(findIdSql);
            pstmt.setString(1, username);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                userId = rs.getLong("id");
            } else {
                out.print("<p class='error'>User not found.</p>");
                return;
            }

            // Close the first statement and result set
            try { if (rs != null) rs.close(); } catch (SQLException se) {}
            try { if (pstmt != null) pstmt.close(); } catch (SQLException se) {}


            // Handle the requested action
            if ("updateProfile".equals(action)) {
                String email = request.getParameter("email");

                String sql = "UPDATE users SET email = ? WHERE id = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, email);
                pstmt.setLong(2, userId);

                int rowsAffected = pstmt.executeUpdate();
                if (rowsAffected > 0) {
                    out.print("<p class='success'>Profile updated successfully!</p>");
                } else {
                    out.print("<p class='error'>Failed to update profile.</p>");
                }
            } else if ("changePassword".equals(action)) {
                String currentPassword = request.getParameter("currentPassword");
                String newPassword = request.getParameter("newPassword");

                // 1. Fetch the stored hashed password using the user's ID
                String storedHashedPassword = null;
                String fetchSql = "SELECT password FROM users WHERE id = ?";
                pstmt = conn.prepareStatement(fetchSql);
                pstmt.setLong(1, userId);
                rs = pstmt.executeQuery();
                if (rs.next()) {
                    storedHashedPassword = rs.getString("password");
                }

                // 2. Validate the current password with the stored hash
                if (storedHashedPassword == null || !BCrypt.checkpw(currentPassword, storedHashedPassword)) {
                    out.print("<p class='error'>Incorrect current password.</p>");
                    return;
                }

                // 3. Hash the new password and update the database
                String hashedNewPassword = BCrypt.hashpw(newPassword, BCrypt.gensalt());
                String updateSql = "UPDATE users SET password = ? WHERE id = ?";
                pstmt = conn.prepareStatement(updateSql);
                pstmt.setString(1, hashedNewPassword);
                pstmt.setLong(2, userId);

                int rowsAffected = pstmt.executeUpdate();
                if (rowsAffected > 0) {
                    out.print("<p class='success'>Password changed successfully!</p>");
                } else {
                    out.print("<p class='error'>Failed to change password.</p>");
                }
            } else {
                out.print("<p class='error'>Invalid action.</p>");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            out.print("<p class='error'>Database error: " + e.getMessage() + "</p>");
        } finally {
            // Ensure all database resources are closed.
            try { if (rs != null) rs.close(); } catch (SQLException se) {}
            try { if (pstmt != null) pstmt.close(); } catch (SQLException se) {}
            try { if (conn != null) conn.close(); } catch (SQLException se) {}
        }
    }
}