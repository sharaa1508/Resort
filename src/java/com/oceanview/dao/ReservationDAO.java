package com.oceanview.dao;

import com.oceanview.model.Reservation;
import java.util.List;

public interface ReservationDAO {
    boolean addReservation(Reservation reservation) throws Exception;
    Reservation getByNumber(String reservationNumber) throws Exception;
    List<Reservation> getAll() throws Exception;
}
