package com.oceanview.dao;

import com.oceanview.model.Room;
import com.oceanview.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAOImpl implements RoomDAO {

    @Override
    public boolean addRoom(Room room) {
        String sql = "INSERT INTO rooms (room_number, type, price, status, description) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, room.getRoomNumber());
            ps.setString(2, room.getType());
            ps.setDouble(3, room.getPrice());
            ps.setString(4, room.getStatus());
            ps.setString(5, room.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error adding room: " + e.getMessage());
            return false;
        }
    }

    @Override
    public List<Room> getAllRooms() {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT * FROM rooms";
        try (Connection con = DBUtil.getInstance().getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                rooms.add(new Room(
                    rs.getInt("id"),
                    rs.getString("room_number"),
                    rs.getString("type"),
                    rs.getDouble("price"),
                    rs.getString("status"),
                    rs.getString("description")
                ));
            }
        } catch (SQLException e) {
            System.err.println("Error getting rooms: " + e.getMessage());
        }
        return rooms;
    }

    @Override
    public List<Room> getAvailableRooms(Date checkIn, Date checkOut) {
        List<Room> rooms = new ArrayList<>();
        // Query logic: Select rooms whose IDs are NOT in the reservations table overlapping the specified dates
        String sql = "SELECT * FROM rooms WHERE status = 'AVAILABLE' AND id NOT IN (" +
                     "SELECT room_id FROM reservations WHERE room_id IS NOT NULL AND status != 'CANCELLED' AND (" +
                     "checkIn < ? AND checkOut > ?))";
        
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, checkOut); // requested_checkout > existing_checkin
            ps.setDate(2, checkIn);  // requested_checkin < existing_checkout
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    rooms.add(new Room(
                        rs.getInt("id"),
                        rs.getString("room_number"),
                        rs.getString("type"),
                        rs.getDouble("price"),
                        rs.getString("status"),
                        rs.getString("description")
                    ));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error filtering available rooms: " + e.getMessage());
        }
        return rooms;
    }

    @Override
    public boolean deleteRoom(int id) {
        String sql = "DELETE FROM rooms WHERE id = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error deleting room: " + e.getMessage());
            return false;
        }
    }

    @Override
    public Room getRoomById(int id) {
        String sql = "SELECT * FROM rooms WHERE id = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Room(
                        rs.getInt("id"),
                        rs.getString("room_number"),
                        rs.getString("type"),
                        rs.getDouble("price"),
                        rs.getString("status"),
                        rs.getString("description")
                    );
                }
            }
        } catch (SQLException e) {
            System.err.println("Error getting room by ID: " + e.getMessage());
        }
        return null;
    }
}
