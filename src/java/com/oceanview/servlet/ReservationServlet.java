package com.oceanview.servlet;

import com.oceanview.model.Reservation;
import com.oceanview.service.HotelFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/reservation")
public class ReservationServlet extends HttpServlet {
    private final HotelFacade hotelFacade = new HotelFacade();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            try {
                Reservation res = new Reservation();
                res.setGuestName(req.getParameter("guestName"));
                res.setAddress(req.getParameter("address"));
                res.setContactNumber(req.getParameter("contact"));
                res.setRoomType(req.getParameter("roomType"));
                res.setCheckInDate(LocalDate.parse(req.getParameter("checkIn")));
                res.setCheckOutDate(LocalDate.parse(req.getParameter("checkOut")));

                boolean success = hotelFacade.createReservation(res);
                if (success) {
                    resp.sendRedirect("view_reservations.jsp?msg=Reservation+Added+Successfully");
                } else {
                    req.setAttribute("error", "Failed to add reservation.");
                    req.getRequestDispatcher("add_reservation.jsp").forward(req, resp);
                }
            } catch (Exception e) {
                req.setAttribute("error", "Error: " + e.getMessage());
                req.getRequestDispatcher("add_reservation.jsp").forward(req, resp);
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Implementation for searching/viewing single reservation by number
        String resNo = req.getParameter("resNo");
        if (resNo != null) {
            try {
                Reservation res = hotelFacade.getReservation(resNo);
                req.setAttribute("reservation", res);
                req.getRequestDispatcher("view_reservation_detail.jsp").forward(req, resp);
            } catch (Exception e) {
                resp.sendRedirect("view_reservations.jsp?error=NotFound");
            }
        }
    }
}
