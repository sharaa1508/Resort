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
import java.sql.Date;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.UUID;

@WebServlet("/add-reservation")
public class AddReservationServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAOImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            String guestName = req.getParameter("guestName");
            String address = req.getParameter("address");
            String contact = req.getParameter("contact");
            String roomType = req.getParameter("roomType");
            String checkInStr = req.getParameter("checkIn");
            String checkOutStr = req.getParameter("checkOut");

            if (guestName == null || address == null || contact == null || checkInStr == null || checkOutStr == null) {
                resp.sendRedirect("addReservation.jsp?error=All+fields+are+required");
                return;
            }

            // Convert string dates to java.sql.Date
            Date checkIn = Date.valueOf(checkInStr);
            Date checkOut = Date.valueOf(checkOutStr);

            // Validate dates
            LocalDate in = checkIn.toLocalDate();
            LocalDate out = checkOut.toLocalDate();
            long nights = ChronoUnit.DAYS.between(in, out);

            if (nights <= 0) {
                resp.sendRedirect("addReservation.jsp?error=Check-out+date+must+be+after+Check-in+date");
                return;
            }

            // Calculate Bill dynamically based on room type or specific Room ID
            double ratePerNight = 0;
            int roomId = 0;
            String roomIdStr = req.getParameter("roomId");

            if (roomIdStr != null && !roomIdStr.trim().isEmpty()) {
                roomId = Integer.parseInt(roomIdStr.trim());
                com.oceanview.dao.RoomDAO roomDAO = new com.oceanview.dao.RoomDAOImpl();
                com.oceanview.model.Room room = roomDAO.getRoomById(roomId);
                if (room != null) {
                    ratePerNight = room.getPrice();
                    roomType = room.getType(); // Override roomType based on actual room
                }
            }

            if (ratePerNight == 0) {
                switch(roomType.toUpperCase()) {
                    case "SINGLE": ratePerNight = 5000.00; break;
                    case "DOUBLE": ratePerNight = 8800.00; break;
                    case "DELUXE": ratePerNight = 12000.00; break;
                    case "SUITE": ratePerNight = 25000.00; break;
                    default: ratePerNight = 5000.00;
                }
            }
            double totalBill = nights * ratePerNight;

            // Generate unique Res-No
            String uniqueCode = UUID.randomUUID().toString().substring(0, 8).toUpperCase();
            String resNo = "RES-" + uniqueCode;

            // Construct Reservation Object
            Reservation r = new Reservation();
            r.setResNo(resNo);
            r.setRoomId(roomId);
            r.setGuestName(guestName);
            r.setAddress(address);
            r.setContact(contact);
            r.setRoomType(roomType);
            r.setCheckIn(checkIn);
            r.setCheckOut(checkOut);
            r.setTotalBill(totalBill);
            
            // Set status to PENDING as per requirement (Guest Creates Booking Request)
            r.setStatus("PENDING");
            
            // Set user email from session
            String userEmail = (String) session.getAttribute("email");
            r.setUserEmail(userEmail);

            // Insert using DAO
            boolean success = reservationDAO.addReservation(r);

            if (success) {
                resp.sendRedirect("view-reservations?success=Booking+" + resNo + "+created+successfully!");
            } else {
                resp.sendRedirect("addReservation.jsp?error=Database+insertion+failed");
            }

        } catch (Exception e) {
            resp.sendRedirect("addReservation.jsp?error=An+error+occurred:+" + e.getMessage());
        }
    }
}
