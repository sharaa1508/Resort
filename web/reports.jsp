<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="java.util.Map" %>
        <% String role=(String) session.getAttribute("role"); if (role==null || !"ADMIN".equals(role)) {
            response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
            initial=(name !=null && !name.isEmpty()) ? String.valueOf(name.charAt(0)).toUpperCase() : "A" ; String
            activeType=request.getAttribute("activeType") !=null ? (String) request.getAttribute("activeType") : "DAILY"
            ; String reportTitle=(String) request.getAttribute("reportTitle"); @SuppressWarnings("unchecked")
            Map<String, Object> reportData = (Map<String, Object>) request.getAttribute("reportData");
                String error = (String) request.getAttribute("error");

                // Classes for tabs
                String dailyAct = "DAILY".equals(activeType) ? "active" : "";
                String revAct = "REVENUE".equals(activeType) ? "active" : "";
                String occAct = "OCCUPANCY".equals(activeType) ? "active" : "";
                String typeAct = "ROOM_TYPE".equals(activeType) ? "active" : "";
                String guestAct = "GUEST".equals(activeType) ? "active" : "";
                %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <title>Analytics Reports | Admin</title>
                    <link rel="stylesheet" href="css/dashboard_new.css">
                    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
                    <style>
                        .report-nav {
                            display: flex;
                            gap: 15px;
                            margin-bottom: 25px;
                            flex-wrap: wrap;
                        }

                        .report-tab {
                            padding: 12px 20px;
                            background: rgba(255, 255, 255, 0.05);
                            color: var(--text-secondary);
                            border-radius: 10px;
                            text-decoration: none;
                            font-weight: 600;
                            transition: all 0.3s ease;
                            display: flex;
                            align-items: center;
                            gap: 8px;
                            border: 1px solid var(--border-color);
                        }

                        .report-tab:hover {
                            background: rgba(255, 255, 255, 0.1);
                            color: #fff;
                        }

                        .report-tab.active {
                            background: var(--primary-color);
                            color: white;
                            border-color: var(--primary-color);
                            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.3);
                        }

                        .report-grid {
                            display: grid;
                            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                            gap: 20px;
                        }

                        .metric-card {
                            background: rgba(255, 255, 255, 0.03);
                            padding: 24px;
                            border-radius: 12px;
                            border: 1px solid var(--border-color);
                            border-top: 4px solid var(--primary-color);
                            transition: all 0.3s ease;
                        }

                        .metric-card:hover {
                            transform: translateY(-5px);
                            background: rgba(255, 255, 255, 0.05);
                            border-color: rgba(255, 255, 255, 0.1);
                        }

                        .metric-card h4 {
                            color: var(--text-secondary);
                            font-size: 0.85rem;
                            margin-bottom: 15px;
                            text-transform: uppercase;
                            letter-spacing: 1px;
                        }

                        .metric-card p {
                            color: #fff;
                            font-size: 2rem;
                            font-weight: 700;
                            margin: 0;
                        }
                    </style>
                </head>

                <body>
                    <aside class="sidebar">
                        <div class="brand">
                            <div class="brand-icon"><i class="ri-hotel-fill"></i></div>Ocean View
                        </div>
                        <ul class="nav-links">
                            <li><a href="admin_dashboard.jsp" class="nav-link"><i class="ri-dashboard-line"></i>
                                    Dashboard</a></li>
                            <li><a href="manage-users" class="nav-link"><i class="ri-group-line"></i> Manage Users</a>
                            </li>
                            <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                                    Reservation</a></li>
                            <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View
                                    Reservations</a></li>
                            <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i> Generate
                                    Bill</a></li>
                            <li><a href="view-reports" class="nav-link active"><i class="ri-bar-chart-box-line"></i>
                                    View Reports</a></li>
                            <li><a href="settings" class="nav-link"><i class="ri-settings-4-line"></i> Settings</a></li>
                        </ul>
                        <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
                    </aside>
                    <main class="main-content">
                        <header class="header">
                            <div class="header-title">
                                <h1>Analytics Reports</h1>
                                <p>Generate operational analytics.</p>
                            </div>
                            <div class="user-profile"><span>Welcome, <br><strong>
                                        <%= name %>
                                    </strong></span>
                                <div class="avatar">
                                    <%= initial %>
                                </div>
                            </div>
                        </header>
                        <div class="content">
                            <% if (error !=null) { %>
                                <div class="alert alert-error">
                                    <%= error %>
                                </div>
                                <% } %>
                                    <div class="report-nav">
                                        <a href="view-reports?type=DAILY" class="report-tab <%= dailyAct %>"><i
                                                class="ri-calendar-line"></i> Daily Booking</a>
                                        <a href="view-reports?type=REVENUE" class="report-tab <%= revAct %>"><i
                                                class="ri-money-dollar-circle-line"></i> Revenue</a>
                                        <a href="view-reports?type=OCCUPANCY" class="report-tab <%= occAct %>"><i
                                                class="ri-building-4-line"></i> Occupancy</a>
                                        <a href="view-reports?type=ROOM_TYPE" class="report-tab <%= typeAct %>"><i
                                                class="ri-hotel-bed-line"></i> Room Type</a>
                                        <a href="view-reports?type=GUEST" class="report-tab <%= guestAct %>"><i
                                                class="ri-heart-pulse-line"></i> Loyalty</a>
                                    </div>
                                    <div class="glass-card" style="margin-top: 1rem;">
                                        <% if (reportData !=null) { %>
                                            <h2 style="margin-bottom: 25px; color: #fff;">
                                                <%= reportTitle %>
                                            </h2>
                                            <div class="report-grid">
                                                <% for (Map.Entry<String, Object> entry : reportData.entrySet()) { %>
                                                    <div class="metric-card">
                                                        <h4>
                                                            <%= entry.getKey() %>
                                                        </h4>
                                                        <p>
                                                            <%= entry.getValue() %>
                                                        </p>
                                                    </div>
                                                    <% } %>
                                            </div>
                                            <% } else { %>
                                                <p style="text-align: center; padding: 40px;">No report selected. Choose
                                                    one from the tabs.</p>
                                                <% } %>
                                    </div>
                        </div>
                    </main>
                </body>

                </html>