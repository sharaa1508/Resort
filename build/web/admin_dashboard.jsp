<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"ADMIN".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    String name = (String) session.getAttribute("fullName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | Ocean View Resort</title>
    <link rel="stylesheet" href="css/dashboard.css">
</head>
<body>
    <div class="dashboard-container">
        <header class="header">
            <div class="brand">
                <h1>Ocean View Resort</h1>
                <span class="badg admin">System Administrator</span>
            </div>
            <div class="user-info">
                Welcome, <strong><%= name %></strong>
                <a href="logout" class="logout-btn">Logout</a>
            </div>
        </header>

        <main class="grid-layout">
            <aside class="sidebar">
                <nav>
                    <ul>
                        <li><a href="admin_dashboard.jsp" class="active">🏠 Dashboard</a></li>
                        <li><a href="manage_receptionists.jsp">👤 Manage Receptionists</a></li>
                        <li><a href="view_reports.jsp">📊 System Reports</a></li>
                        <li><a href="help.jsp">❓ System Help</a></li>
                    </ul>
                </nav>
            </aside>

            <section class="content">
                <h2>Admin Control Center</h2>
                <div class="stats-grid">
                    <div class="stat-card">
                        <h3>Total Reservations</h3>
                        <p class="number">--</p>
                    </div>
                    <div class="stat-card">
                        <h3>Active Receptionists</h3>
                        <p class="number">--</p>
                    </div>
                </div>

                <div class="actions-section">
                    <h3>Quick Actions</h3>
                    <div class="btn-group">
                        <a href="manage_receptionists.jsp" class="btn primary">Add New Receptionist</a>
                        <a href="view_all_reservations.jsp" class="btn secondary">View All Bookings</a>
                    </div>
                </div>
            </section>
        </main>
    </div>
</body>
</html>
