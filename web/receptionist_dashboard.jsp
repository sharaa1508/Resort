<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"RECEPTIONIST".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "R" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Receptionist Dashboard | Ocean View Resort</title>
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
                    <li><a href="receptionist_dashboard.jsp" class="nav-link active"><i class="ri-dashboard-line"></i>
                            Dashboard</a></li>
                    <li><a href="check-availability" class="nav-link"><i class="ri-search-eye-line"></i>
                            Availability</a></li>
                    <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                            Reservation</a></li>
                    <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View
                            Reservations</a></li>
                    <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i> Generate
                            Bill</a></li>
                    <li><a href="view-bills" class="nav-link"><i class="ri-history-line"></i> Billing History</a></li>
                    <li><a href="receptionist_guidelines.jsp" class="nav-link"><i class="ri-book-open-line"></i> Help &
                            Guidelines</a></li>
                </ul>

                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Reception Desk</h1>
                        <p>Assist guests, process check-ins, and manage bills.</p>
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
                    <div class="dashboard-grid">
                        <div class="glass-card animate-fade-in" style="animation-delay: 0.1s;">
                            <div class="card-icon icon-blue"><i class="ri-calendar-check-fill"></i></div>
                            <h3>New Reservation</h3>
                            <p>Book a room for walk-in guests or via call inquiry.</p>
                            <a href="addReservation.jsp" class="btn-card">Book Now</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.2s;">
                            <div class="card-icon icon-purple"><i class="ri-file-list-fill"></i></div>
                            <h3>View Reservations</h3>
                            <p>Find guests and check current reservation statuses.</p>
                            <a href="view-reservations" class="btn-card">View List</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.3s;">
                            <div class="card-icon icon-orange"><i class="ri-printer-fill"></i></div>
                            <h3>Check Out & Billing</h3>
                            <p>Generate and print bills for departing guests.</p>
                            <a href="generate-bill" class="btn-card">Billing</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.4s;">
                            <div class="card-icon" style="background: rgba(245, 158, 11, 0.2); color: #f59e0b;"><i
                                    class="ri-book-open-fill"></i></div>
                            <h3>Help & Guidelines</h3>
                            <p>Access system instructions and support on how to manage guest stays.</p>
                            <a href="receptionist_guidelines.jsp" class="btn-card"
                                style="background: #f59e0b; color: white;">View Guidelines</a>
                        </div>
                    </div>
                </div>
            </main>

        </body>

        </html>