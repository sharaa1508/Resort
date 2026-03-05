package patterns;

import com.oceanview.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.LinkedHashMap;
import java.util.Map;

public class RoomTypeReport implements Report {
    @Override
    public String getReportTitle() {
        return "Demand Analysis by Room Type";
    }

    @Override
    public Map<String, Object> generateData() {
        Map<String, Object> data = new LinkedHashMap<>();
        
        String sql = "SELECT room_type, COUNT(*) as count FROM reservations GROUP BY room_type ORDER BY count DESC";
        
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                String type = rs.getString("room_type");
                int count = rs.getInt("count");
                data.put(type + " Bookings", count);
            }
            
            if (data.isEmpty()) {
                data.put("Status", "No room type data recorded yet.");
            }
            
        } catch (Exception e) {
            data.put("Error", "Could not process room type metrics: " + e.getMessage());
        }
        
        return data;
    }
}
