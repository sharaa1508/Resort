package com.oceanview.test;

import com.oceanview.factory.RoomFactory;
import com.oceanview.model.Room;
import org.junit.Test;
import static org.junit.Assert.*;

public class RoomFactoryTest {

    @Test
    public void testFactoryReturnsCorrectRoom() {
        Room single = RoomFactory.getRoom("SINGLE");
        Room doubleRoom = RoomFactory.getRoom("DOUBLE");
        Room suite = RoomFactory.getRoom("SUITE");

        assertEquals("SINGLE", single.getType());
        assertEquals(5000.0, single.getPricePerNight(), 0.01);

        assertEquals("DOUBLE", doubleRoom.getType());
        assertEquals(8000.0, doubleRoom.getPricePerNight(), 0.01);

        assertEquals("SUITE", suite.getType());
        assertEquals(15000.0, suite.getPricePerNight(), 0.01);
    }

    @Test
    public void testFactoryInvalidType() {
        Room invalid = RoomFactory.getRoom("PENTHOUSE");
        assertNull(invalid);
    }
}
