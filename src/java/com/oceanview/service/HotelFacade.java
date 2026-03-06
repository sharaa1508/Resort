package com.oceanview.service;

import com.oceanview.model.*;
import com.oceanview.dao.*;
import com.oceanview.factory.RoomFactory;
import com.oceanview.observer.BookingObserver;
import com.oceanview.observer.EmailNotificationService;
import com.oceanview.chain.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class HotelFacade {
    private final AuthService authService = new AuthService();
    private final ReservationDAO reservationDAO = new ReservationDAOImpl();
    private final List<BookingObserver> observers = new ArrayList<>();

    public HotelFacade() {
        // Register default observers
        observers.add(new EmailNotificationService());
    }

    public AppUser login(String email, String password) throws Exception {
        return authService.login(email, password);
    }

    public String signup(String name, String email, String phone, String password) throws Exception {
        return authService.registerStaff(name, email, phone, password, "USER") 
               ? "Signup successful. Please login." : "Signup failed.";
    }

    public boolean addStaff(String name, String email, String phone, String password, String role) throws Exception {
        return authService.registerStaff(name, email, phone, password, role);
    }

    public double calculateBill(Reservation res) {
        // Initialize Chain of Responsibility
        BillHandler base = new BasePriceHandler();
        BillHandler tax = new TaxHandler();
        
        base.setNext(tax);
        
        return base.handle(res, 0);
    }

    public double calculateBill(String roomType, String checkIn, String checkOut) {
        Reservation temp = new Reservation();
        temp.setRoomType(roomType);
        temp.setCheckInDate(LocalDate.parse(checkIn));
        temp.setCheckOutDate(LocalDate.parse(checkOut));
        return calculateBill(temp);
    }

    public boolean createReservation(Reservation res) throws Exception {
        // Generate unique reservation number
        String resNo = "RES-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
        res.setReservationNumber(resNo);
        
        // Calculate total bill before saving
        double bill = calculateBill(res.getRoomType(), res.getCheckInDate().toString(), res.getCheckOutDate().toString());
        res.setTotalBill(bill);
        
        boolean saved = reservationDAO.addReservation(res);
        
        if (saved) {
            // Notify observers (Observer Pattern)
            for (BookingObserver observer : observers) {
                observer.update(res);
            }
        }
        
        return saved;
    }

    public List<Reservation> getAllReservations() throws Exception {
        return reservationDAO.getAllReservations();
    }

    public Reservation getReservation(String resNo) throws Exception {
        return reservationDAO.getReservationByResNo(resNo);
    }
}
