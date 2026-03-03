<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"USER".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>My Dashboard | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard.css">
        </head>

        <body>
            <div class="dashboard-container">
                <header class="header">
                    <div class="brand">
                        <h1>Ocean View Resort</h1>
                        <span class="badge user">Guest</span>
                    </div>
                    <div class="user-info">
                        Welcome, <strong>
                            <%= name %>
                        </strong>
                        <a href="logout" class="logout-btn">Logout</a>
                    </div>
                </header>

                <main class="grid-layout">
                    <aside class="sidebar">
                        <nav>
                            <ul>
                                <li><a href="user_dashboard.jsp" class="active">🏠 My Dashboard</a></li>
                                <li><a href="my_reservations.jsp">📅 My Bookings</a></li>
                                <li><a href="my_bills.jsp">🧾 My Bills</a></li>
                                <li><a href="profile.jsp">👤 My Profile</a></li>
                            </ul>
                        </nav>
                    </aside>

                    <section class="content">
                        <h2>Welcome to Ocean View Resort</h2>
                        <div class="welcome-card">
                            <h3>Enjoy your stay!</h3>
                            <p>You can manage your reservations and view your invoices from this portal.</p>
                        </div>

                        <div class="history-section">
                            <h3>Recent Bookings</h3>
                            <p>You have no active reservations. <a href="#">Book Now</a></p>
                        </div>
                    </section>
                </main>
            </div>
        </body>

        </html>