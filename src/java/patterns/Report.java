package patterns;

import java.util.HashMap;
import java.util.Map;

// 1. the Interface
public interface Report {
    String getReportTitle();
    Map<String, Object> generateData();
}
