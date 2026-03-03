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
                    <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                            Reservation</a></li>
                    <li><a href="viewReservation.jsp" class="nav-link"><i class="ri-list-check"></i> View
                            Reservations</a></li>
                    <li><a href="generateBill.jsp" class="nav-link"><i class="ri-file-list-3-line"></i> Generate
                            Bill</a></li>
                </ul>

                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Reception Desk</h1>
                        <p>Assist guests, process check-ins, and manage bills.</p>
                    </div>
                    <div class="user-profile">
                        <span>Welcome, <br><strong>
                                <%= name %>
                            </strong></span>
                        <div class="avatar">
                            <%= initial %>
                        </div>
                    </div>
                </header>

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
                            <a href="viewReservation.jsp" class="btn-card">View List</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.3s;">
                            <div class="card-icon icon-orange"><i class="ri-printer-fill"></i></div>
                            <h3>Check Out & Billing</h3>
                            <p>Generate and print bills for departing guests.</p>
                            <a href="generateBill.jsp" class="btn-card">Billing</a>
                        </div>
                    </div>
                </div>
            </main>

        </body>

        </html>