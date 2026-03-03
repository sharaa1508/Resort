<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"RECEPTIONIST".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Receptionist Dashboard | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard.css">
        </head>

        <body>
            <div class="dashboard-container">
                <header class="header">
                    <div class="brand">
                        <h1>Ocean View Resort</h1>
                        <span class="badge recep">Receptionist</span>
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
                                <li><a href="receptionist_dashboard.jsp" class="active">🏠 Dashboard</a></li>
                                <li><a href="add_reservation.jsp">➕ New Reservation</a></li>
                                <li><a href="view_reservations.jsp">📋 View Reservations</a></li>
                                <li><a href="generate_bill.jsp">💵 Calculate Bill</a></li>
                                <li><a href="help.jsp">❓ Help Section</a></li>
                            </ul>
                        </nav>
                    </aside>

                    <section class="content">
                        <h2>Reception Desk</h2>
                        <div class="actions-section">
                            <h3>Today's Tasks</h3>
                            <div class="card-menu">
                                <a href="add_reservation.jsp" class="menu-item">
                                    <span class="icon">📝</span>
                                    <h4>Create Reservation</h4>
                                    <p>Book a room for a new guest</p>
                                </a>
                                <a href="view_reservations.jsp" class="menu-item">
                                    <span class="icon">🔍</span>
                                    <h4>Search Bookings</h4>
                                    <p>Check status of existing reservations</p>
                                </a>
                                <a href="generate_bill.jsp" class="menu-item">
                                    <span class="icon">🧾</span>
                                    <h4>Bill & Print</h4>
                                    <p>Calculate total and print invoice</p>
                                </a>
                            </div>
                        </div>
                    </section>
                </main>
            </div>
        </body>

        </html>