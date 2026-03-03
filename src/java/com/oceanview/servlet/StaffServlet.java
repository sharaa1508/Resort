package com.oceanview.servlet;

import com.oceanview.service.HotelFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/staff")
public class StaffServlet extends HttpServlet {
    private final HotelFacade hotelFacade = new HotelFacade();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession(false);

        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        if ("add".equals(action)) {
            String name = req.getParameter("fullName");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String password = req.getParameter("password");
            String role = req.getParameter("role");

            try {
                boolean success = hotelFacade.addStaff(name, email, phone, password, role);
                if (success) {
                    resp.sendRedirect("manage_receptionists.jsp?msg=Staff+Added+Successfully");
                } else {
                    resp.sendRedirect("manage_receptionists.jsp?error=Failed+to+add+staff+or+email+exists");
                }
            } catch (Exception e) {
                resp.sendRedirect("manage_receptionists.jsp?error=" + e.getMessage());
            }
        }
    }
}
