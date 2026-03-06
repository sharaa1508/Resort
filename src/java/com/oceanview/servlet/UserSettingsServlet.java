package com.oceanview.servlet;

import com.oceanview.service.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/user-settings")
public class UserSettingsServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"USER".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if ("updatePassword".equals(action)) {
            try {
                int userId = (Integer) session.getAttribute("userId");
                String newPassword = req.getParameter("newPassword");
                String confirmPassword = req.getParameter("confirmPassword");

                if (newPassword == null || newPassword.length() < 6 || !newPassword.equals(confirmPassword)) {
                    resp.sendRedirect("profile.jsp?error=Passwords+must+match+and+be+at+least+6+characters");
                    return;
                }

                boolean success = authService.resetUserPassword(userId, newPassword);
                if (success) {
                    resp.sendRedirect("profile.jsp?success=Password+successfully+updated.");
                } else {
                    resp.sendRedirect("profile.jsp?error=Failed+to+update+password.");
                }
            } catch (Exception e) {
                resp.sendRedirect("profile.jsp?error=An+error+occurred:+" + e.getMessage());
            }
        } else {
            resp.sendRedirect("user_dashboard.jsp");
        }
    }
}
