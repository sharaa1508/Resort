package com.oceanview.factory;

import com.oceanview.model.*;

public class RoomFactory {
    public static Room getRoom(String type) {
        if (type == null) return null;
        return switch (type.toUpperCase()) {
            case "SINGLE" -> new SingleRoom();
            case "DOUBLE" -> new DoubleRoom();
            case "SUITE" -> new SuiteRoom();
            default -> null;
        };
    }
}
