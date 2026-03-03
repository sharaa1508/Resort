package com.oceanview.model;

public class SingleRoom implements Room {
    @Override
    public String getType() { return "SINGLE"; }
    @Override
    public double getPricePerNight() { return 5000.0; } // LKR or USD
}
