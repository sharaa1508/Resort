package com.oceanview.dao;

import com.oceanview.model.Reservation;
import com.oceanview.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAOImpl implements ReservationDAO {

    @Override
    public boolean addReservation(Reservation r) throws Exception {
        String sql = "INSERT INTO reservations (res_no, guest_name, address, contact, room_type, check_in, check_out, total_bill, status, user_email, room_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             
            ps.setString(1, r.getResNo());
            ps.setString(2, r.getGuestName());
            ps.setString(3, r.getAddress());
            ps.setString(4, r.getContact());
            ps.setString(5, r.getRoomType());
            ps.setDate(6, r.getCheckIn());
            ps.setDate(7, r.getCheckOut());
            ps.setDouble(8, r.getTotalBill());
            ps.setString(9, r.getStatus());
            ps.setString(10, r.getUserEmail());
            ps.setInt(11, r.getRoomId());

            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public Reservation getReservationById(int id) throws Exception {
        String sql = "SELECT * FROM reservations WHERE id = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractReservation(rs);
                }
            }
        }
        return null;
    }

    @Override
    public Reservation getReservationByResNo(String resNo) throws Exception {
        String sql = "SELECT * FROM reservations WHERE LOWER(res_no) = LOWER(?)";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             
            ps.setString(1, resNo.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractReservation(rs);
                }
            }
        }
        return null;
    }

    @Override
    public List<Reservation> getAllReservations() throws Exception {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations ORDER BY check_in DESC";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
             
            while (rs.next()) {
                list.add(extractReservation(rs));
            }
        }
        return list;
    }

    @Override
    public List<Reservation> getReservationsByEmail(String email) throws Exception {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations WHERE user_email = ? ORDER BY check_in DESC";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractReservation(rs));
                }
            }
        }
        return list;
    }

    @Override
    public boolean updateReservation(Reservation r) throws Exception {
        String sql = "UPDATE reservations SET guest_name=?, address=?, contact=?, room_type=?, check_in=?, check_out=?, total_bill=?, status=? WHERE id=?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             
            ps.setString(1, r.getGuestName());
            ps.setString(2, r.getAddress());
            ps.setString(3, r.getContact());
            ps.setString(4, r.getRoomType());
            ps.setDate(5, r.getCheckIn());
            ps.setDate(6, r.getCheckOut());
            ps.setDouble(7, r.getTotalBill());
            ps.setString(8, r.getStatus());
            ps.setInt(9, r.getId());

            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean deleteReservation(int id) throws Exception {
        String sql = "DELETE FROM reservations WHERE id = ?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean confirmPayment(Reservation r) throws Exception {
        String sql = "UPDATE reservations SET status=?, invoice_id=?, payment_method=?, issued_by=? WHERE id=?";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
             
            ps.setString(1, "PAID");
            ps.setString(2, r.getInvoiceId());
            ps.setString(3, r.getPaymentMethod());
            ps.setString(4, r.getIssuedBy());
            ps.setInt(5, r.getId());

            return ps.executeUpdate() > 0;
        }
    }

    // Helper map DB rows to Object
    private Reservation extractReservation(ResultSet rs) throws Exception {
        Reservation r = new Reservation();
        r.setId(rs.getInt("id"));
        r.setResNo(rs.getString("res_no"));
        r.setGuestName(rs.getString("guest_name"));
        r.setAddress(rs.getString("address"));
        r.setContact(rs.getString("contact"));
        r.setRoomType(rs.getString("room_type"));
        r.setCheckIn(rs.getDate("check_in"));
        r.setCheckOut(rs.getDate("check_out"));
        r.setTotalBill(rs.getDouble("total_bill"));
        r.setStatus(rs.getString("status"));
        r.setUserEmail(rs.getString("user_email"));
        r.setRoomId(rs.getInt("room_id"));
        r.setInvoiceId(rs.getString("invoice_id"));
        r.setPaymentMethod(rs.getString("payment_method"));
        r.setIssuedBy(rs.getString("issued_by"));
        return r;
    }
}
