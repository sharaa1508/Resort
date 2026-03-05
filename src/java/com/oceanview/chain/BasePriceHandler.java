package com.oceanview.chain;

import com.oceanview.model.Reservation;
import com.oceanview.factory.RoomFactory;
import com.oceanview.model.Room;
import java.time.temporal.ChronoUnit;

public class BasePriceHandler extends BillHandler {
    @Override
    public double handle(Reservation res, double currentTotal) {
        Room room = RoomFactory.getRoom(res.getRoomType());
        if (room == null) return 0;

        long nights = ChronoUnit.DAYS.between(res.getCheckInDate(), res.getCheckOutDate());
        if (nights <= 0) nights = 1;

        double basePrice = nights * room.getPricePerNight();
        
        if (nextHandler != null) {
            return nextHandler.handle(res, basePrice);
        }
        return basePrice;
    }
}
