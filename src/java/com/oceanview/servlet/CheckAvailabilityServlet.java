package com.oceanview.servlet;

import com.oceanview.dao.RoomDAO;
import com.oceanview.dao.RoomDAOImpl;
import com.oceanview.model.Room;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/check-availability")
public class CheckAvailabilityServlet extends HttpServlet {
    private RoomDAO roomDAO = new RoomDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String checkInStr = request.getParameter("checkIn");
        String checkOutStr = request.getParameter("checkOut");

        if (checkInStr != null && checkOutStr != null && !checkInStr.isEmpty() && !checkOutStr.isEmpty()) {
            try {
                Date checkIn = Date.valueOf(checkInStr);
                Date checkOut = Date.valueOf(checkOutStr);
                List<Room> availableRooms = roomDAO.getAvailableRooms(checkIn, checkOut);
                request.setAttribute("availableRooms", availableRooms);
                request.setAttribute("checkIn", checkInStr);
                request.setAttribute("checkOut", checkOutStr);
            } catch (IllegalArgumentException e) {
                request.setAttribute("msg", "Invalid date format.");
            }
        }
        request.getRequestDispatcher("checkAvailability.jsp").forward(request, response);
    }
}
