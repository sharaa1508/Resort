package com.oceanview.dao;

import com.oceanview.model.Reservation;
import java.util.List;

public interface ReservationDAO {
    boolean addReservation(Reservation reservation) throws Exception;
    Reservation getReservationById(int id) throws Exception;
    Reservation getReservationByResNo(String resNo) throws Exception;
    List<Reservation> getAllReservations() throws Exception;
    List<Reservation> getReservationsByEmail(String email) throws Exception;
    boolean updateReservation(Reservation reservation) throws Exception;
    boolean deleteReservation(int id) throws Exception;
    boolean confirmPayment(Reservation reservation) throws Exception;
}
