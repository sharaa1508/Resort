<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"ADMIN".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "A" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Admin Dashboard | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard_new.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
        </head>

        <body>

            <aside class="sidebar">
                <div class="brand">
                    <div class="brand-icon"><i class="ri-hotel-fill"></i></div>
                    Ocean View
                </div>

                <ul class="nav-links">
                    <li><a href="admin_dashboard.jsp" class="nav-link active"><i class="ri-dashboard-line"></i>
                            Dashboard</a></li>
                    <li><a href="manage-rooms" class="nav-link"><i class="ri-door-open-line"></i> Manage Rooms</a></li>
                    <li><a href="manage-users" class="nav-link"><i class="ri-group-line"></i> Manage Users</a></li>
                    <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                            Reservation</a></li>
                    <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View
                            Reservations</a></li>
                    <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i> Manage Bills</a>
                    </li>
                    <li><a href="view-bills" class="nav-link"><i class="ri-history-line"></i> Billing History</a></li>
                    <li><a href="view-reports" class="nav-link"><i class="ri-bar-chart-box-line"></i> View Reports</a>
                    </li>
                    <li><a href="settings" class="nav-link"><i class="ri-settings-4-line"></i> Settings</a></li>
                    <li><a href="admin_guidelines.jsp" class="nav-link"><i class="ri-book-open-line"></i> Help &
                            Guidelines</a></li>
                </ul>

                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Admin Control Panel</h1>
                        <p>Manage reservations, staff, and analytics.</p>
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

                <div class="content">
                    <% String addSuccess=request.getParameter("addSuccess"); String msg=(String)
                        request.getAttribute("msg"); if ("1".equals(addSuccess)) { %>
                        <div class="alert alert-success animate-fade-in"><i class="ri-checkbox-circle-line"></i>
                            Receptionist added successfully.</div>
                        <% } else if (msg !=null && !msg.isEmpty()) { %>
                            <div class="alert alert-error animate-fade-in"><i class="ri-error-warning-line"></i>
                                <%= msg %>
                            </div>
                            <% } %>

                                <div class="dashboard-grid">
                                    <div class="glass-card animate-fade-in" style="animation-delay: 0.1s;">
                                        <div class="card-icon icon-blue"><i class="ri-hotel-bed-fill"></i></div>
                                        <h3>Reservations</h3>
                                        <p>Book a new room or check existing reservations and details.</p>
                                        <a href="view-reservations" class="btn-card">Manage</a>
                                    </div>

                                    <div class="glass-card animate-fade-in" style="animation-delay: 0.2s;">
                                        <div class="card-icon icon-purple"><i class="ri-file-text-fill"></i></div>
                                        <h3>Billing</h3>
                                        <p>Generate final bills for guests checking out of the hotel.</p>
                                        <a href="generate-bill" class="btn-card">Process</a>
                                    </div>

                                    <div class="glass-card animate-fade-in" style="animation-delay: 0.3s;">
                                        <div class="card-icon icon-green"><i class="ri-pie-chart-2-fill"></i></div>
                                        <h3>Reports</h3>
                                        <p>View occupancy, revenue, and other analytical reports.</p>
                                        <a href="view-reports" class="btn-card">View</a>
                                    </div>

                                    <div class="glass-card animate-fade-in" style="animation-delay: 0.35s;">
                                        <div class="card-icon"
                                            style="background: rgba(59, 130, 246, 0.2); color: #3b82f6;"><i
                                                class="ri-door-open-fill"></i></div>
                                        <h3>Room Inventory</h3>
                                        <p>Add, edit, or remove rooms and manage prices.</p>
                                        <a href="manage-rooms" class="btn-card"
                                            style="background: #3b82f6; color: white;">Manage Rooms</a>
                                    </div>

                                    <div class="glass-card animate-fade-in" style="animation-delay: 0.4s;">
                                        <div class="card-icon"
                                            style="background: rgba(239, 68, 68, 0.2); color: #ef4444;"><i
                                                class="ri-group-fill"></i></div>
                                        <h3>Users Directory</h3>
                                        <p>View, modify, and deactivate system users or receptionists.</p>
                                        <a href="manage-users" class="btn-card"
                                            style="background: #ef4444; color: white;">Manage Users</a>
                                    </div>
                                </div>

                                <div class="form-card animate-fade-in" style="animation-delay: 0.4s; margin-top: 1rem;">
                                    <h2><i class="ri-user-add-line"></i> Add Receptionist</h2>
                                    <p style="color: var(--text-secondary); margin-bottom: 1.5rem;">Create a new
                                        receptionist account (limit: 1 or 2 extra).</p>

                                    <form action="add-receptionist" method="post">
                                        <div class="form-group">
                                            <label>Full Name</label>
                                            <input type="text" name="fullName" required placeholder="John Doe">
                                        </div>
                                        <div class="form-group">
                                            <label>Email Address</label>
                                            <input type="email" name="email" required placeholder="john@oceanview.com">
                                        </div>
                                        <div class="form-group">
                                            <label>Phone Number (Optional)</label>
                                            <input type="text" name="phone" placeholder="+1234567890">
                                        </div>
                                        <div class="form-group">
                                            <label>Password</label>
                                            <input type="password" name="password" required
                                                placeholder="Secure Password">
                                        </div>
                                        <button type="submit" class="btn-submit">Add Receptionist</button>
                                    </form>
                                </div>

                </div>
            </main>

        </body>

        </html>