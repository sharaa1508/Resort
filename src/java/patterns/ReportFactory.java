package patterns;

public class ReportFactory {

    /**
     * Factory method to generate specific report objects dynamically
     * avoiding hardcoupled initializations in the presentation layer.
     */
    public static Report getReport(String type) {
        if (type == null) {
            return null;
        }
        
        // Normalize strings to avoid case sensitivity exceptions
        switch (type.toUpperCase()) {
            case "DAILY":
                return new DailyBookingReport();
            case "REVENUE":
                return new MonthlyRevenueReport();
            case "OCCUPANCY":
                return new RoomOccupancyReport();
            case "ROOM_TYPE":
                return new RoomTypeReport();
            case "GUEST":
                return new FrequentGuestReport();
            default:
                throw new IllegalArgumentException("Unknown Report Type requested: " + type);
        }
    }
}
