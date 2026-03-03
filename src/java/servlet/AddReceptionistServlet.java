package com.oceanview.servlet;

import com.oceanview.service.AuthService;
import com.oceanview.dao.UserDAOImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/add-receptionist")
public class AddReceptionistServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");

        if (fullName == null || fullName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            password == null || password.isEmpty()) {

            req.setAttribute("msg", "Name, Email, and Password are required.");
            // We want to redirect back to admin dashboard with query params or forward
            req.getRequestDispatcher("admin_dashboard.jsp").forward(req, resp);
            return;
        }

        try {
            String msg = authService.addReceptionist(fullName.trim(), email.trim(), phone != null ? phone.trim() : "", password);
            if (msg.contains("successfully")) {
                resp.sendRedirect("admin_dashboard.jsp?addSuccess=1");
            } else {
                req.setAttribute("msg", msg);
                req.getRequestDispatcher("admin_dashboard.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            req.setAttribute("msg", "Server error: " + e.getMessage());
            req.getRequestDispatcher("admin_dashboard.jsp").forward(req, resp);
        }
    }
}
