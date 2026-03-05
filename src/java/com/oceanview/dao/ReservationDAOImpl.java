package com.oceanview.dao;

import com.oceanview.model.Reservation;
import com.oceanview.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAOImpl implements ReservationDAO {

    @Override
    public boolean addReservation(Reservation r) throws Exception {
        String sql = "INSERT INTO reservations (res_no, guest_name, address, contact, room_type, check_in, check_out, total_bill) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, r.getReservationNumber());
            ps.setString(2, r.getGuestName());
            ps.setString(3, r.getAddress());
            ps.setString(4, r.getContactNumber());
            ps.setString(5, r.getRoomType());
            ps.setDate(6, Date.valueOf(r.getCheckInDate()));
            ps.setDate(7, Date.valueOf(r.getCheckOutDate()));
            ps.setDouble(8, r.getTotalBill());
            
            return ps.executeUpdate() == 1;
        }
    }

    @Override
    public Reservation getByNumber(String resNo) throws Exception {
        String sql = "SELECT * FROM reservations WHERE res_no = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, resNo);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                return mapRow(rs);
            }
        }
    }

    @Override
    public List<Reservation> getAll() throws Exception {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    private Reservation mapRow(ResultSet rs) throws SQLException {
        Reservation r = new Reservation();
        r.setReservationNumber(rs.getString("res_no"));
        r.setGuestName(rs.getString("guest_name"));
        r.setAddress(rs.getString("address"));
        r.setContactNumber(rs.getString("contact"));
        r.setRoomType(rs.getString("room_type"));
        r.setCheckInDate(rs.getDate("check_in").toLocalDate());
        r.setCheckOutDate(rs.getDate("check_out").toLocalDate());
        r.setTotalBill(rs.getDouble("total_bill"));
        return r;
    }
}
