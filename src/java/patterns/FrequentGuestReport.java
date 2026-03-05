package patterns;

import com.oceanview.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.LinkedHashMap;
import java.util.Map;

public class FrequentGuestReport implements Report {
    @Override
    public String getReportTitle() {
        return "Loyalty & Frequent Guest Report";
    }

    @Override
    public Map<String, Object> generateData() {
        Map<String, Object> data = new LinkedHashMap<>();
        
        // Find guests with most reservations
        String sql = "SELECT guest_name, COUNT(*) as visit_count FROM reservations GROUP BY guest_name HAVING visit_count > 1 ORDER BY visit_count DESC LIMIT 5";
        
        try (Connection con = DBUtil.getInstance().getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            int rank = 1;
            while (rs.next()) {
                String name = rs.getString("guest_name");
                int visits = rs.getInt("visit_count");
                data.put("Rank #" + rank + ": " + name, visits + " Total Bookings");
                rank++;
            }
            
            if (data.isEmpty()) {
                data.put("Information", "No repeatable guests identified in current period.");
            }
            
        } catch (Exception e) {
            data.put("Error", "Could not analyze guest loyalty: " + e.getMessage());
        }
        
        return data;
    }
}
