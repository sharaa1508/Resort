<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"USER".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "U" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>User Dashboard | Ocean View Resort</title>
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
                    <li><a href="user_dashboard.jsp" class="nav-link active"><i class="ri-home-smile-line"></i>
                            Dashboard</a></li>
                    <li><a href="check-availability" class="nav-link"><i class="ri-search-eye-line"></i>
                            Check Availability</a></li>
                    <li><a href="view-reservations" class="nav-link"><i class="ri-calendar-todo-line"></i> My
                            Reservations</a></li>
                    <li><a href="view-bills" class="nav-link"><i class="ri-receipt-line"></i> My Bills</a></li>
                    <li><a href="profile.jsp" class="nav-link"><i class="ri-user-settings-line"></i> Profile
                            Settings</a></li>
                    <li><a href="guidelines.jsp" class="nav-link"><i class="ri-question-line"></i> Help & Guidelines</a>
                    </li>
                </ul>

                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Guest Portal</h1>
                        <p>Review your stays and access billing details.</p>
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
                            <div class="card-icon icon-blue"><i class="ri-hotel-bed-fill"></i></div>
                            <h3>Book a Room</h3>
                            <p>Make a new reservation request for your upcoming stay.</p>
                            <a href="addReservation.jsp" class="btn-card">Book Now</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.2s;">
                            <div class="card-icon icon-blue"><i class="ri-calendar-todo-fill"
                                    style="color: #6366f1;"></i></div>
                            <h3>My Reservations</h3>
                            <p>Check the status of your upcoming and past bookings.</p>
                            <a href="view-reservations" class="btn-card">View Bookings</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.2s;">
                            <div class="card-icon icon-green"><i class="ri-receipt-fill"></i></div>
                            <h3>My Bills</h3>
                            <p>View and print detailed digital receipts for your previous stays.</p>
                            <a href="myBills.jsp" class="btn-card">View & Print Bills</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.3s;">
                            <div class="card-icon icon-purple"><i class="ri-user-settings-fill"></i></div>
                            <h3>Profile & Security</h3>
                            <p>Update your personal information and change your account password securely.</p>
                            <a href="profile.jsp" class="btn-card">Manage Profile</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.4s;">
                            <div class="card-icon" style="background: rgba(245, 158, 11, 0.2); color: #f59e0b;"><i
                                    class="ri-questionnaire-fill"></i></div>
                            <h3>Help & Guidelines</h3>
                            <p>Access system instructions, FAQs, and support on how to manage your bookings.</p>
                            <a href="guidelines.jsp" class="btn-card" style="background: #f59e0b; color: white;">View
                                Guidelines</a>
                        </div>
                    </div>
                </div>
            </main>

        </body>

        </html>