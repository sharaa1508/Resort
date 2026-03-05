<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"ADMIN".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "A" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Admin Guidelines | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard_new.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
            <style>
                .guideline-card {
                    background: var(--surface-color);
                    border-radius: 15px;
                    padding: 25px;
                    margin-bottom: 25px;
                    border: 1px solid var(--border-color);
                    transition: all 0.3s Paradox;
                }

                .guideline-card:hover {
                    transform: translateY(-5px);
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                    border-color: rgba(255, 255, 255, 0.2);
                }

                .guideline-card h3 {
                    color: #fff;
                    margin-bottom: 15px;
                    font-size: 1.25rem;
                    display: flex;
                    align-items: center;
                    gap: 12px;
                }

                .guideline-card p {
                    color: var(--text-secondary);
                    line-height: 1.7;
                    margin-bottom: 15px;
                }

                .step-list {
                    list-style: none;
                    padding: 0;
                }

                .step-list li {
                    color: var(--text-secondary);
                    margin-bottom: 10px;
                    display: flex;
                    align-items: flex-start;
                    gap: 10px;
                }

                .step-list li i {
                    color: #ef4444;
                    margin-top: 4px;
                }
            </style>
        </head>

        <body>
            <aside class="sidebar">
                <div class="brand">
                    <div class="brand-icon"><i class="ri-hotel-fill"></i></div>
                    Ocean View
                </div>
                <ul class="nav-links">
                    <li><a href="admin_dashboard.jsp" class="nav-link"><i class="ri-dashboard-line"></i> Dashboard</a>
                    </li>
                    <li><a href="manage-users" class="nav-link"><i class="ri-group-line"></i> Manage Users</a></li>
                    <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                            Reservation</a></li>
                    <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View Reservations</a>
                    </li>
                    <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i> Generate Bill</a>
                    </li>
                    <li><a href="view-reports" class="nav-link"><i class="ri-bar-chart-box-line"></i> View Reports</a>
                    </li>
                    <li><a href="settings" class="nav-link"><i class="ri-settings-4-line"></i> Settings</a></li>
                    <li><a href="admin_guidelines.jsp" class="nav-link active"><i class="ri-book-open-line"></i> Help &
                            Guidelines</a></li>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Administrator Guidelines</h1>
                        <p>High-level system oversight and management instructions.</p>
                    </div>

                    <div style="display: flex; align-items: center; gap: 1.5rem;">
                        <!-- Premium Real-time Clock Pill -->
                        <div class="realtime-clock animate-fade-in"
                            style="background: rgba(255, 255, 255, 0.03); padding: 0.6rem 1.2rem; border-radius: 50px; border: 1px solid rgba(255, 255, 255, 0.08); backdrop-filter: blur(10px); display: flex; align-items: center; gap: 1rem; box-shadow: 0 4px 15px rgba(0,0,0,0.1);">
                            <div
                                style="display: flex; align-items: center; gap: 0.5rem; color: var(--text-secondary); border-right: 1px solid rgba(255,255,255,0.1); padding-right: 1rem;">
                                <i class="ri-calendar-line" style="color: #3b82f6;"></i>
                                <span id="clock-date"
                                    style="font-size: 0.85rem; font-weight: 500; white-space: nowrap;"></span>
                            </div>
                            <div style="display: flex; align-items: center; gap: 0.5rem; color: #fff;">
                                <i class="ri-time-line" style="color: #10b981;"></i>
                                <span id="clock-time"
                                    style="font-size: 1.1rem; font-weight: 700; letter-spacing: 0.5px;"></span>
                            </div>
                        </div>

                        <div class="user-profile">
                            <span>Welcome, <br><strong>
                                    <%= name %>
                                </strong></span>
                            <div class="avatar">
                                <%= initial %>
                            </div>
                        </div>
                    </div>
                </header>

                <div class="content animate-fade-in">
                    <div class="guideline-card">
                        <h3><i class="ri-shield-user-fill" style="color: #ef4444;"></i> User & Staff Management</h3>
                        <p>As an admin, you control system accessibility:</p>
                        <ul class="step-list">
                            <li><i class="ri-arrow-right-s-line"></i> Use "Manage Users" to view all registered
                                accounts.</li>
                            <li><i class="ri-arrow-right-s-line"></i> You can add new Receptionists directly from the
                                main dashboard "Add Receptionist" form.</li>
                            <li><i class="ri-arrow-right-s-line"></i> To disable an account, navigate to the specific
                                user row and use the "Deactivate" action.</li>
                        </ul>
                    </div>

                    <div class="guideline-card">
                        <h3><i class="ri-pie-chart-2-fill" style="color: #10b981;"></i> Analytics & Business
                            Intelligence</h3>
                        <p>Monitor the resort's performance through the "View Reports" section:</p>
                        <ul class="step-list">
                            <li><i class="ri-arrow-right-s-line"></i> Daily/Monthly Trends: Tracks booking volume and
                                revenue growth.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Room Occupancy: Displays how many rooms are
                                currently live vs vacant.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Frequent Guest Index: Identifies loyal customers
                                for VIP treatment.</li>
                        </ul>
                    </div>

                    <div class="guideline-card">
                        <h3><i class="ri-settings-5-fill" style="color: #3b82f6;"></i> Global System Settings</h3>
                        <p>Configure core parameters of the Ocean View system:</p>
                        <ul class="step-list">
                            <li><i class="ri-arrow-right-s-line"></i> Update the Resort contact information and
                                beachfront address.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Modify service tax percentages for automated
                                billing.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Change your master password in the "Settings" tab
                                for security.</li>
                        </ul>
                    </div>
                </div>
            </main>

            <script>
                function updateClock() {
                    const now = new Date();
                    const dateOptions = { weekday: 'short', month: 'short', day: 'numeric' };
                    const timeOptions = { hour: '2-digit', minute: '2-digit', hour12: true };
                    document.getElementById('clock-date').innerText = now.toLocaleDateString('en-US', dateOptions);
                    document.getElementById('clock-time').innerText = now.toLocaleTimeString('en-US', timeOptions);
                }
                setInterval(updateClock, 1000);
                updateClock();
            </script>
        </body>

        </html>