package com.oceanview.observer;

import com.oceanview.model.Reservation;

public class EmailNotificationService implements BookingObserver {
    @Override
    public void update(Reservation reservation) {
        // Simulating sending an email alert as per requirements
        System.out.println("ALERT [Observer]: Sending confirmation email to " + reservation.getGuestName());
        System.out.println("Details: Reservation #" + reservation.getReservationNumber() + " confirmed.");
    }
}
