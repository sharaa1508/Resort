package com.oceanview.model;

public class DoubleRoom implements Room {
    @Override
    public String getType() { return "DOUBLE"; }
    @Override
    public double getPricePerNight() { return 8000.0; }
}
