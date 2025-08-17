package org.workspace.Servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.workspace.Utils.DBConnection;
import org.workspace.Utils.PasswordUtils;
import org.workspace.Utils.DatabaseInitializer;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    @Override
    public void init() throws ServletException {
        super.init();
        // This will run once when the application starts, creating all tables
        DatabaseInitializer.initialize();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Basic server-side validation
        if (username == null || email == null || password == null || confirmPassword == null ||
                username.trim().isEmpty() || email.trim().isEmpty() || password.trim().isEmpty() || confirmPassword.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            // Check if the username or email already exists
            String checkSql = "SELECT COUNT(*) FROM users WHERE username = ? OR email = ?";
            try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                checkStmt.setString(1, username);
                checkStmt.setString(2, email);
                try (ResultSet rs = checkStmt.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        request.setAttribute("error", "Username or email already exists. Please log in.");
                        request.getRequestDispatcher("signup.jsp").forward(request, response);
                        return;
                    }
                }
            }

            // If username and email are available, create the new user
            String hashedPassword = PasswordUtils.hashPassword(password);
            String insertSql = "INSERT INTO users (username, email, password) VALUES (?, ?, ?)";
            // Use Statement.RETURN_GENERATED_KEYS to get the new user's ID
            HttpSession session;
            try (PreparedStatement insertStmt = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
                insertStmt.setString(1, username);
                insertStmt.setString(2, email);
                insertStmt.setString(3, hashedPassword);
                insertStmt.executeUpdate();

                // Automatically log in the new user after successful signup
                session = request.getSession();
                session.setAttribute("username", username);
                // Fetch the new userId and set it in the session
                try (ResultSet generatedKeys = insertStmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int userId = generatedKeys.getInt(1);
                        session.setAttribute("userId", userId);
                    }
                }
            }
            // Set a success message in the session and redirect
            session.setAttribute("success", "Account created successfully! Welcome, " + username);
            response.sendRedirect("Home.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during signup. Please try again.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}
