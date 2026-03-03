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
                    <li><a href="myReservations.jsp" class="nav-link"><i class="ri-calendar-todo-line"></i> My
                            Reservations</a></li>
                    <li><a href="myBills.jsp" class="nav-link"><i class="ri-bill-line"></i> My Bills</a></li>
                </ul>

                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Guest Portal</h1>
                        <p>Review your stays and access billing details.</p>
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
                            <div class="card-icon icon-blue"><i class="ri-hotel-bed-fill"></i></div>
                            <h3>My Reservations</h3>
                            <p>Check the status of your upcoming and past bookings in our resort.</p>
                            <a href="myReservations.jsp" class="btn-card">View Bookings</a>
                        </div>

                        <div class="glass-card animate-fade-in" style="animation-delay: 0.2s;">
                            <div class="card-icon icon-green"><i class="ri-receipt-fill"></i></div>
                            <h3>My Bills</h3>
                            <p>Access and print digital receipts for your previous stays.</p>
                            <a href="myBills.jsp" class="btn-card">View History</a>
                        </div>
                    </div>
                </div>
            </main>

        </body>

        </html>