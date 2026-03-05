package com.oceanview.model;

public class SuiteRoom implements Room {
    @Override
    public String getType() { return "SUITE"; }
    @Override
    public double getPricePerNight() { return 15000.0; }
}
