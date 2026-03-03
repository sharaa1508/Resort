package com.oceanview.test;

import com.oceanview.model.Reservation;
import com.oceanview.service.HotelFacade;
import org.junit.Test;
import java.time.LocalDate;
import static org.junit.Assert.*;

public class BillingTest {

    @Test
    public void testBillCalculationWithTax() {
        HotelFacade facade = new HotelFacade();
        Reservation res = new Reservation();
        res.setRoomType("SINGLE"); // 5000 per night
        res.setCheckInDate(LocalDate.now());
        res.setCheckOutDate(LocalDate.now().plusDays(2)); // 2 nights = 10,000

        // 10,000 + 10% tax = 11,000
        double expected = 11000.0;
        double actual = facade.calculateBill(res);
        
        assertEquals(expected, actual, 0.01);
    }
}
