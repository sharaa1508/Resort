package com.oceanview.model;

public class Room {
    private int id;
    private String roomNumber;
    private String type; // STANDARD, DELUXE, SUITE
    private double price;
    private String status; // AVAILABLE, MAINTENANCE, OCCUPIED
    private String description;

    public Room() {}

    public Room(int id, String roomNumber, String type, double price, String status, String description) {
        this.id = id;
        this.roomNumber = roomNumber;
        this.type = type;
        this.price = price;
        this.status = status;
        this.description = description;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getRoomNumber() { return roomNumber; }
    public void setRoomNumber(String roomNumber) { this.roomNumber = roomNumber; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
