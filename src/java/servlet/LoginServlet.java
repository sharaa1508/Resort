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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            req.setAttribute("msg", "Email and password are required.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
            return;
        }

        try {
            AppUser user = authService.login(email.trim(), password);
            if (user == null) {
                req.setAttribute("msg", "Invalid email or password.");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
                return;
            }

            String role = user.getRole();
            HttpSession session = req.getSession(true);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("fullName", user.getFullName());
            session.setAttribute("email", user.getEmail());
            session.setAttribute("role", role);

          if ("ADMIN".equals(role)) {
                resp.sendRedirect("admin_dashboard.jsp");
            } else if ("RECEPTIONIST".equals(role)) {
                resp.sendRedirect("receptionist_dashboard.jsp");
            } else {
                resp.sendRedirect("user_dashboard.jsp");
            }
         } catch (Exception e) {
            req.setAttribute("msg", "Server error: " + e.getMessage());
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}