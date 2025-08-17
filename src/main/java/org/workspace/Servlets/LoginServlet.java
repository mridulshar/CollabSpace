package org.workspace.Servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.workspace.Utils.DBConnection;
import org.workspace.Utils.PasswordUtils;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String rememberMe = request.getParameter("rememberMe");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT id, password FROM users WHERE username = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, username);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        String hashedPassword = rs.getString("password");
                        int userId = rs.getInt("id");

                        // Verify the entered password against the stored hash
                        if (PasswordUtils.verifyPassword(password, hashedPassword)) {
                            // Successful login
                            HttpSession session = request.getSession();
                            session.setAttribute("username", username);
                            session.setAttribute("userId", userId); // Store user ID in the session

                            // Handle "Remember me"
                            if (rememberMe != null) {
                                // Set session to 30 days (in seconds)
                                session.setMaxInactiveInterval(30 * 24 * 60 * 60);
                            } else {
                                // Default session timeout (e.g., 30 minutes)
                                session.setMaxInactiveInterval(30 * 60);
                            }

                            response.sendRedirect("Home.jsp");
                            return; // Exit the method
                        }
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        // Failed login
        request.setAttribute("error", "Invalid username or password");
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
}
