package com.oceanview.servlet;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.dao.ReservationDAOImpl;
import com.oceanview.model.Reservation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/generate-bill")
public class GenerateBillServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // GET method simply displays the generateBill page
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null || "USER".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }
        req.getRequestDispatcher("generateBill.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null || "USER".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String resNo = req.getParameter("resNo");
        
        if (resNo == null || resNo.trim().isEmpty()) {
            req.setAttribute("error", "Please enter a valid Reservation Number");
            req.getRequestDispatcher("generateBill.jsp").forward(req, resp);
            return;
        }

        try {
            // Find Reservation by Unique RES-Number
            Reservation r = reservationDAO.getReservationByResNo(resNo.trim().toUpperCase());
            
            if (r == null) {
                req.setAttribute("error", "No booking found matching " + resNo.trim().toUpperCase());
                req.getRequestDispatcher("generateBill.jsp").forward(req, resp);
            } else {
                req.setAttribute("reservation", r);
                req.getRequestDispatcher("printBill.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            req.setAttribute("error", "Database Error: " + e.getMessage());
            req.getRequestDispatcher("generateBill.jsp").forward(req, resp);
        }
    }
}
