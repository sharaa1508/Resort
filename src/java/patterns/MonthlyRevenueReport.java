package patterns;

import com.oceanview.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

public class MonthlyRevenueReport implements Report {
    @Override
    public String getReportTitle() {
        return "Financial Revenue Summary";
    }

    @Override
    public Map<String, Object> generateData() {
        Map<String, Object> data = new HashMap<>();
        
        String sqlTotal = "SELECT COALESCE(SUM(total_bill), 0) FROM reservations";
        String sqlMonthly = "SELECT COALESCE(SUM(total_bill), 0) FROM reservations WHERE MONTH(check_in) = MONTH(CURDATE()) AND YEAR(check_in) = YEAR(CURDATE())";
        String sqlAvg = "SELECT COALESCE(AVG(total_bill), 0) FROM reservations";
        
        try (Connection con = DBUtil.getInstance().getConnection()) {
            
            try (PreparedStatement ps = con.prepareStatement(sqlTotal); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) data.put("Gross System Revenue", String.format("Rs. %.2f", rs.getDouble(1)));
            }
            
            try (PreparedStatement ps = con.prepareStatement(sqlMonthly); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) data.put("Revenue this Month", String.format("Rs. %.2f", rs.getDouble(1)));
            }
            
            try (PreparedStatement ps = con.prepareStatement(sqlAvg); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) data.put("Average Bill Value", String.format("Rs. %.2f", rs.getDouble(1)));
            }
            
        } catch (Exception e) {
            data.put("Error", "Financial data calculation failed: " + e.getMessage());
        }
        
        return data;
    }
}
