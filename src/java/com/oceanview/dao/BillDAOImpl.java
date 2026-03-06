package com.oceanview.dao;

import com.oceanview.model.Bill;
import com.oceanview.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BillDAOImpl implements BillDAO {

    @Override
    public boolean addBill(Bill bill) throws Exception {
        String sql = "INSERT INTO bills (res_no, guest_name, invoice_id, subtotal, tax, grand_total, payment_method, issued_by) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, bill.getResNo());
            ps.setString(2, bill.getGuestName());
            ps.setString(3, bill.getInvoiceId());
            ps.setDouble(4, bill.getSubtotal());
            ps.setDouble(5, bill.getTax());
            ps.setDouble(6, bill.getGrandTotal());
            ps.setString(7, bill.getPaymentMethod());
            ps.setString(8, bill.getIssuedBy());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public Bill getBillByResNo(String resNo) throws Exception {
        String sql = "SELECT * FROM bills WHERE LOWER(res_no) = LOWER(?)";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, resNo);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractBill(rs);
                }
            }
        }
        return null;
    }

    @Override
    public List<Bill> getAllBills() throws Exception {
        List<Bill> list = new ArrayList<>();
        String sql = "SELECT * FROM bills ORDER BY issued_at DESC";
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractBill(rs));
            }
        }
        return list;
    }

    private Bill extractBill(ResultSet rs) throws Exception {
        Bill b = new Bill();
        b.setId(rs.getInt("id"));
        b.setResNo(rs.getString("res_no"));
        b.setGuestName(rs.getString("guest_name"));
        b.setInvoiceId(rs.getString("invoice_id"));
        b.setSubtotal(rs.getDouble("subtotal"));
        b.setTax(rs.getDouble("tax"));
        b.setGrandTotal(rs.getDouble("grand_total"));
        b.setPaymentMethod(rs.getString("payment_method"));
        b.setIssuedAt(rs.getTimestamp("issued_at"));
        b.setIssuedBy(rs.getString("issued_by"));
        return b;
    }
}
