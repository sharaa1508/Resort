package com.oceanview.observer;

import com.oceanview.model.Reservation;

public interface BookingObserver {
    void update(Reservation reservation);
}
