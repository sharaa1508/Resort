package servlet;

import java.io.IOException;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import patterns.Report;
import patterns.ReportFactory;

@WebServlet("/view-reports")
public class ReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get report type parameter from client request wrapper
        String reportType = request.getParameter("type");
        
        // Defaulting to "DAILY" if no explicit parameter was declared 
        if (reportType == null || reportType.isEmpty()) {
            reportType = "DAILY";
        }

        try {
            // Apply Factory Pattern: decouple specific instantiations to dynamic injection
            Report requestedReport = ReportFactory.getReport(reportType);
            Map<String, Object> dataSet = requestedReport.generateData();
            
            // Set objects for the View (JSP render parameters)
            request.setAttribute("reportTitle", requestedReport.getReportTitle());
            request.setAttribute("reportData", dataSet);
            request.setAttribute("activeType", reportType);

        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Invalid report requested.");
        }

        request.getRequestDispatcher("reports.jsp").forward(request, response);
    }
}
