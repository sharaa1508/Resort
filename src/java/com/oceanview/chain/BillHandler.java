package com.oceanview.chain;

import com.oceanview.model.Reservation;

public abstract class BillHandler {
    protected BillHandler nextHandler;

    public void setNext(BillHandler nextHandler) {
        this.nextHandler = nextHandler;
    }

    public abstract double handle(Reservation res, double currentTotal);
}
