package patterns;

import com.oceanview.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

public class RoomOccupancyReport implements Report {
    @Override
    public String getReportTitle() {
        return "Logistical Room Occupancy";
    }

    @Override
    public Map<String, Object> generateData() {
        Map<String, Object> data = new HashMap<>();
        int totalPhysicalRooms = 150; // System constant based on requirements
        
        String sqlOccupied = "SELECT COUNT(*) FROM reservations WHERE CURDATE() BETWEEN check_in AND check_out";
        
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sqlOccupied);
             ResultSet rs = ps.executeQuery()) {
            
            int occupied = 0;
            if (rs.next()) {
                occupied = rs.getInt(1);
            }
            
            data.put("Total Physical Rooms", totalPhysicalRooms);
            data.put("Occupied Tonight", occupied);
            data.put("Available Tonight", totalPhysicalRooms - occupied);
            
            double rate = ((double) occupied / totalPhysicalRooms) * 100;
            data.put("Current Occupancy Rate", String.format("%.1f%%", rate));
            
        } catch (Exception e) {
            data.put("Error", "Failed to calculate occupancy: " + e.getMessage());
        }
        
        return data;
    }
}
