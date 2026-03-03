package com.oceanview.chain;

import com.oceanview.model.Reservation;

public class TaxHandler extends BillHandler {
    private static final double TAX_RATE = 0.10; // 10% Tax

    @Override
    public double handle(Reservation res, double currentTotal) {
        double totalWithTax = currentTotal + (currentTotal * TAX_RATE);
        
        if (nextHandler != null) {
            return nextHandler.handle(res, totalWithTax);
        }
        return totalWithTax;
    }
}
