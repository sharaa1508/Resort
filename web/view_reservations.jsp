<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="com.oceanview.model.Reservation" %>
        <%@ page import="com.oceanview.service.HotelFacade" %>
            <%@ page import="java.util.List" %>
                <% String role=(String) session.getAttribute("role"); if (role==null || (!"RECEPTIONIST".equals(role) &&
                    !"ADMIN".equals(role))) { response.sendRedirect("login.jsp"); return; } HotelFacade facade=new
                    HotelFacade(); List<Reservation> reservations = null;
                    try {
                    reservations = facade.getAllReservations();
                    } catch (Exception e) {}
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>View Reservations | Ocean View Resort</title>
                        <link rel="stylesheet" href="css/dashboard.css">
                        <link rel="stylesheet" href="css/tables.css">
                    </head>

                    <body>
                        <div class="dashboard-container">
                            <header class="header">
                                <div class="brand">
                                    <h1>Ocean View Resort</h1>
                                </div>
                                <div class="user-info"><a href="logout" class="logout-btn">Logout</a></div>
                            </header>

                            <main class="grid-layout">
                                <aside class="sidebar">
                                    <nav>
                                        <ul>
                                            <li><a href="<%= " ADMIN".equals(role) ? "admin_dashboard.jsp"
                                                    : "receptionist_dashboard.jsp" %>">🏠 Dashboard</a></li>
                                            <li><a href="add_reservation.jsp">➕ New Reservation</a></li>
                                        </ul>
                                    </nav>
                                </aside>

                                <section class="content">
                                    <div class="list-card">
                                        <div class="table-header">
                                            <h2>All Reservations</h2>
                                            <a href="add_reservation.jsp" class="btn primary btn-sm">Add New</a>
                                        </div>

                                        <% String msg=request.getParameter("msg"); if(msg !=null){ %>
                                            <div class="alert success">
                                                <%= msg %>
                                            </div>
                                            <% } %>

                                                <table class="data-table">
                                                    <thead>
                                                        <tr>
                                                            <th>Res No</th>
                                                            <th>Guest Name</th>
                                                            <th>Room Type</th>
                                                            <th>Check-in</th>
                                                            <th>Check-out</th>
                                                            <th>Total Bill</th>
                                                            <th>Actions</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% if(reservations !=null && !reservations.isEmpty()) {
                                                            for(Reservation r : reservations) { %>
                                                            <tr>
                                                                <td><strong>
                                                                        <%= r.getReservationNumber() %>
                                                                    </strong></td>
                                                                <td>
                                                                    <%= r.getGuestName() %>
                                                                </td>
                                                                <td>
                                                                    <%= r.getRoomType() %>
                                                                </td>
                                                                <td>
                                                                    <%= r.getCheckInDate() %>
                                                                </td>
                                                                <td>
                                                                    <%= r.getCheckOutDate() %>
                                                                </td>
                                                                <td>LKR <%= String.format("%.2f", r.getTotalBill()) %>
                                                                </td>
                                                                <td>
                                                                    <a href="reservation?resNo=<%= r.getReservationNumber() %>"
                                                                        class="btn-text">View Details</a>
                                                                </td>
                                                            </tr>
                                                            <% } } else { %>
                                                                <tr>
                                                                    <td colspan="7"
                                                                        style="text-align:center; padding: 3rem;">No
                                                                        reservations found.</td>
                                                                </tr>
                                                                <% } %>
                                                    </tbody>
                                                </table>
                                    </div>
                                </section>
                            </main>
                        </div>
                    </body>

                    </html>