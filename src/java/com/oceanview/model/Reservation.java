package com.oceanview.model;

import java.sql.Date;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class Reservation {
    private int id;
    private String resNo; // Unique alphanumeric e.g., RES-4439D5E2
    private String guestName;
    private String address;
    private String contact;
    private String roomType;
    private Date checkIn;
    private Date checkOut;
    private double totalBill;
    private String status; // PENDING, PAID, CANCELLED
    private String userEmail; 
    private String invoiceId;   // INV-2026-XXXX
    private String paymentMethod; // CASH, CARD, ONLINE
    private String issuedBy;    // Admin/Receptionist Name
    private int roomId;         // Link to rooms table index

    // Getters and Setters
    public int getRoomId() { return roomId; }
    public void setRoomId(int roomId) { this.roomId = roomId; }
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getUserEmail() { return userEmail; }
    public void setUserEmail(String userEmail) { this.userEmail = userEmail; }

    public String getResNo() { return resNo; }
    public void setResNo(String resNo) { this.resNo = resNo; }

    public String getGuestName() { return guestName; }
    public void setGuestName(String guestName) { this.guestName = guestName; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public String getRoomType() { return roomType; }
    public void setRoomType(String roomType) { this.roomType = roomType; }

    public Date getCheckIn() { return checkIn; }
    public void setCheckIn(Date checkIn) { this.checkIn = checkIn; }

    public Date getCheckOut() { return checkOut; }
    public void setCheckOut(Date checkOut) { this.checkOut = checkOut; }

    public double getTotalBill() { return totalBill; }
    public void setTotalBill(double totalBill) { this.totalBill = totalBill; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getInvoiceId() { return invoiceId; }
    public void setInvoiceId(String invoiceId) { this.invoiceId = invoiceId; }

    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

    public String getIssuedBy() { return issuedBy; }
    public void setIssuedBy(String issuedBy) { this.issuedBy = issuedBy; }

    // LocalDate Aliases for compatibility
    public LocalDate getCheckInDate() { return checkIn != null ? checkIn.toLocalDate() : null; }
    public void setCheckInDate(LocalDate date) { this.checkIn = date != null ? java.sql.Date.valueOf(date) : null; }
    
    public LocalDate getCheckOutDate() { return checkOut != null ? checkOut.toLocalDate() : null; }
    public void setCheckOutDate(LocalDate date) { this.checkOut = date != null ? java.sql.Date.valueOf(date) : null; }

    // Helper method for calculation (Number of Nights)
    public long getNumberOfNights() {
        if (checkIn == null || checkOut == null) return 0;
        LocalDate in = checkIn.toLocalDate();
        LocalDate out = checkOut.toLocalDate();
        return ChronoUnit.DAYS.between(in, out);
    }
}
