package com.oceanview.servlet;

import com.oceanview.service.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/settings")
public class SettingsServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if ("changePassword".equals(action)) {
            try {
                int userId = (Integer) session.getAttribute("userId");
                String newPassword = req.getParameter("newPassword");
                String confirmPassword = req.getParameter("confirmPassword");

                if (newPassword == null || newPassword.length() < 6 || !newPassword.equals(confirmPassword)) {
                    req.setAttribute("error", "Passwords must match and be at least 6 characters.");
                    req.getRequestDispatcher("settings.jsp").forward(req, resp);
                    return;
                }

                boolean success = authService.resetUserPassword(userId, newPassword);
                if (success) {
                    req.setAttribute("success", "Admin password successfully updated.");
                } else {
                    req.setAttribute("error", "Failed to update password in database.");
                }
            } catch (Exception e) {
                req.setAttribute("error", "An error occurred: " + e.getMessage());
            }
            req.getRequestDispatcher("settings.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("admin_dashboard.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }
        req.getRequestDispatcher("settings.jsp").forward(req, resp);
    }
}
