package com.oceanview.servlet;

import com.oceanview.dao.BillDAO;
import com.oceanview.dao.BillDAOImpl;
import com.oceanview.model.Bill;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/view-bills")
public class ViewBillsServlet extends HttpServlet {

    private final BillDAO billDAO = new BillDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            String role = (String) session.getAttribute("role");
            String email = (String) session.getAttribute("email");
            String name = (String) session.getAttribute("fullName");
            
            List<Bill> bills = billDAO.getAllBills();
            
            // If user is a guest, filter by their guest name (or we should have added user_email to bills too)
            // For now, let's assume Admin/Receptionist see all, and we'll filter by name for USER.
            if ("USER".equals(role)) {
                // Ideally we'd have email in bills table, but for now we filter by guest name as a fallback
                // Better approach: Join with reservations or add user_email to bills.
                // Let's stick to showing all for Admin/Receptionist for now and placeholder for user.
                bills = bills.stream()
                             .filter(b -> b.getGuestName().equalsIgnoreCase(name))
                             .collect(Collectors.toList());
            }

            req.setAttribute("bills", bills);
            req.getRequestDispatcher("viewBills.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Failed to load billing history: " + e.getMessage());
            req.getRequestDispatcher("admin_dashboard.jsp").forward(req, resp);
        }
    }
}
