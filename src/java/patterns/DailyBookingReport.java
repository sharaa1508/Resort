package patterns;

import com.oceanview.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

public class DailyBookingReport implements Report {
    @Override
    public String getReportTitle() {
        return "Daily Booking & Activity Report";
    }

    @Override
    public Map<String, Object> generateData() {
        Map<String, Object> data = new HashMap<>();
        
        String sqlTotal = "SELECT COUNT(*) FROM reservations";
        String sqlCheckinToday = "SELECT COUNT(*) FROM reservations WHERE check_in = CURDATE()";
        String sqlCheckoutToday = "SELECT COUNT(*) FROM reservations WHERE check_out = CURDATE()";
        
        try (Connection con = DBUtil.getInstance().getConnection()) {
            
            try (PreparedStatement ps = con.prepareStatement(sqlTotal); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) data.put("Total Lifetime Bookings", rs.getInt(1));
            }
            
            try (PreparedStatement ps = con.prepareStatement(sqlCheckinToday); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) data.put("Check-Ins Today", rs.getInt(1));
            }
            
            try (PreparedStatement ps = con.prepareStatement(sqlCheckoutToday); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) data.put("Check-Outs Today", rs.getInt(1));
            }
            
        } catch (Exception e) {
            data.put("Error", "Failed to load DB metrics: " + e.getMessage());
        }
        
        return data;
    }
}
