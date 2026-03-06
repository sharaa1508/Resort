package com.oceanview.servlet;

import com.oceanview.service.AuthService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirmPassword");

        if (fullName == null || fullName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            password == null || password.isEmpty()) {

            req.setAttribute("msg", "All fields are required.");
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
            return;
        }

        if (!password.equals(confirm)) {
            req.setAttribute("msg", "Passwords do not match.");
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
            return;
        }

        try {
            String msg = authService.signupUser(fullName.trim(), email.trim(), phone.trim(), password);

            // ✅ If signup successful → go to login page
            if (msg != null && msg.toLowerCase().contains("successful")) {
                resp.sendRedirect("login.jsp?success=1");
                return;
            }

            // ❌ If failed → stay on signup page & show message
            req.setAttribute("msg", msg);
            req.getRequestDispatcher("signup.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("msg", "Server error: " + e.getMessage());
            req.getRequestDispatcher("signup.jsp").forward(req, resp);
        }
    }
}