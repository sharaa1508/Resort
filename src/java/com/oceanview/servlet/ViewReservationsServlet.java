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
import java.util.List;

@WebServlet("/view-reservations")
public class ViewReservationsServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAOImpl();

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
            List<Reservation> reservations;
            
            if ("USER".equals(role)) {
                reservations = reservationDAO.getReservationsByEmail(email);
            } else {
                reservations = reservationDAO.getAllReservations();
            }
            
            req.setAttribute("reservations", reservations);
            req.getRequestDispatcher("viewReservation.jsp").forward(req, resp);
        } catch (Exception e) {
            String role = (String) session.getAttribute("role");
            req.setAttribute("error", "Failed to load reservations: " + e.getMessage());
            if ("ADMIN".equals(role)) {
                req.getRequestDispatcher("admin_dashboard.jsp").forward(req, resp);
            } else if ("RECEPTIONIST".equals(role)) {
                req.getRequestDispatcher("receptionist_dashboard.jsp").forward(req, resp);
            } else {
                req.getRequestDispatcher("user_dashboard.jsp").forward(req, resp);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        String role = session != null ? (String) session.getAttribute("role") : null;
        String email = session != null ? (String) session.getAttribute("email") : null;
        
        if (session == null || role == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        try {
            if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                Reservation r = reservationDAO.getReservationById(id);
                
                // Guests can only delete their own PENDING reservations
                if ("USER".equals(role)) {
                    if (r != null && r.getUserEmail().equals(email) && "PENDING".equals(r.getStatus())) {
                        reservationDAO.deleteReservation(id);
                        resp.sendRedirect("view-reservations?success=Request+cancelled+successfully");
                    } else {
                        resp.sendRedirect("view-reservations?error=Unauthorized+or+Booking+already+processed");
                    }
                } else {
                    // Admins/Receptionists can delete any reservation
                    reservationDAO.deleteReservation(id);
                    resp.sendRedirect("view-reservations?success=Reservation+deleted+successfully");
                }
            } else if ("update".equals(action) && !"USER".equals(role)) {
                // Update logic... (keep existing)
                int id = Integer.parseInt(req.getParameter("id"));
                Reservation r = reservationDAO.getReservationById(id);
                if (r != null) {
                    try {
                        String newRoomType = req.getParameter("roomType");
                        java.sql.Date newCheckIn = java.sql.Date.valueOf(req.getParameter("checkIn"));
                        java.sql.Date newCheckOut = java.sql.Date.valueOf(req.getParameter("checkOut"));
                        
                        r.setRoomType(newRoomType);
                        r.setCheckIn(newCheckIn);
                        r.setCheckOut(newCheckOut);
                        
                        // Recalculate bill
                        long nights = java.time.temporal.ChronoUnit.DAYS.between(newCheckIn.toLocalDate(), newCheckOut.toLocalDate());
                        double ratePerNight = 5000.00;
                        switch(newRoomType.toUpperCase()) {
                            case "SINGLE": ratePerNight = 5000.00; break;
                            case "DOUBLE": ratePerNight = 8800.00; break;
                            case "DELUXE": ratePerNight = 12000.00; break;
                            case "SUITE": ratePerNight = 25000.00; break;
                        }
                        r.setTotalBill(Math.max(1, nights) * ratePerNight);
                        reservationDAO.updateReservation(r);
                        resp.sendRedirect("view-reservations?success=Reservation+updated+successfully");
                    } catch (Exception ex) {
                        resp.sendRedirect("view-reservations?error=Failed+to+update+data");
                    }
                } else {
                    resp.sendRedirect("view-reservations?error=Reservation+not+found");
                }
            } else if ("confirm".equals(action) && !"USER".equals(role)) {
                int id = Integer.parseInt(req.getParameter("id"));
                Reservation r = reservationDAO.getReservationById(id);
                if (r != null) {
                    r.setStatus("CONFIRMED");
                    reservationDAO.updateReservation(r);
                    resp.sendRedirect("view-reservations?success=Reservation+confirmed+successfully");
                } else {
                    resp.sendRedirect("view-reservations?error=Reservation+not+found");
                }
            } else {
                resp.sendRedirect("view-reservations");
            }
        } catch (Exception e) {
            resp.sendRedirect("view-reservations?error=An+unexpected+error+occurred");
        }
    }
}
