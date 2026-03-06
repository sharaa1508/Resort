package com.oceanview.servlet;

import com.oceanview.model.AppUser;
import com.oceanview.service.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/manage-users")
public class ManageUsersServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            List<AppUser> users = authService.getAllUsers();
            req.setAttribute("users", users);
            req.getRequestDispatcher("manageUsers.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("msg", "Error loading users: " + e.getMessage());
            req.getRequestDispatcher("admin_dashboard.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        String userIdStr = req.getParameter("userId");

        if (action == null || userIdStr == null) {
            resp.sendRedirect("manage-users?error=Missing+parameters");
            return;
        }

        try {
            int userId = Integer.parseInt(userIdStr);
            if ("updateRole".equals(action)) {
                String newRole = req.getParameter("newRole");
                if (newRole != null && (newRole.equals("ADMIN") || newRole.equals("RECEPTIONIST") || newRole.equals("USER"))) {
                    authService.updateRole(userId, newRole);
                }
            } else if ("deactivate".equals(action)) {
                authService.deactivateUser(userId);
            } else if ("resetPassword".equals(action)) {
                String newPassword = req.getParameter("newPassword");
                if (newPassword != null && !newPassword.isEmpty()) {
                    authService.resetUserPassword(userId, newPassword);
                }
            }
            resp.sendRedirect("manage-users?success=User+updated+successfully");
        } catch (Exception e) {
            resp.sendRedirect("manage-users?error=Operation+failed");
        }
    }
}
