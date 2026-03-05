package com.oceanview.servlet;

import com.oceanview.dao.RoomDAO;
import com.oceanview.dao.RoomDAOImpl;
import com.oceanview.model.Room;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/manage-rooms")
public class ManageRoomsServlet extends HttpServlet {
    private RoomDAO roomDAO = new RoomDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        if (role == null || !"ADMIN".equals(role)) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Room> rooms = roomDAO.getAllRooms();
        request.setAttribute("rooms", rooms);
        request.getRequestDispatcher("manageRooms.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        if (role == null || !"ADMIN".equals(role)) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            String roomNumber = request.getParameter("roomNumber");
            String type = request.getParameter("type");
            double price = Double.parseDouble(request.getParameter("price"));
            String status = request.getParameter("status");
            String description = request.getParameter("description");

            Room room = new Room(0, roomNumber, type, price, status, description);
            if (roomDAO.addRoom(room)) {
                response.sendRedirect("manage-rooms?success=1");
            } else {
                request.setAttribute("msg", "Error adding room. Possible duplicate room number.");
                doGet(request, response);
            }
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            roomDAO.deleteRoom(id);
            response.sendRedirect("manage-rooms?deleted=1");
        }
    }
}
