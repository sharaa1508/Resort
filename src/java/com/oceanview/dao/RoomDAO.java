package com.oceanview.dao;

import com.oceanview.model.Room;
import java.util.List;
import java.sql.Date;

public interface RoomDAO {
    boolean addRoom(Room room);
    boolean deleteRoom(int id);
    List<Room> getAllRooms();
    List<Room> getAvailableRooms(Date checkIn, Date checkOut);
    Room getRoomById(int id);
}
