<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.oceanview.model.Reservation" %>
            <%@ page import="java.text.SimpleDateFormat" %>
                <% String role=(String) session.getAttribute("role"); if (role==null) {
                    response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName");
                    String email=(String) session.getAttribute("email"); String initial=name !=null && !name.isEmpty() ?
                    String.valueOf(name.charAt(0)).toUpperCase() : "U" ; @SuppressWarnings("unchecked")
                    List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
                        SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, yyyy");
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <title>My Bookings | Ocean View Resort</title>
                            <link rel="stylesheet" href="css/dashboard_new.css">
                            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css"
                                rel="stylesheet">
                            <style>
                                :root {
                                    --glass-bg: rgba(30, 41, 59, 0.7);
                                    --glass-border: rgba(255, 255, 255, 0.08);
                                }

                                .table-container {
                                    background: var(--surface-color);
                                    border-radius: 24px;
                                    padding: 2rem;
                                    border: 1px solid var(--glass-border);
                                    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
                                    margin-top: 1.5rem;
                                    animation: slideUp 0.6s cubic-bezier(0.16, 1, 0.3, 1);
                                }

                                .table-header {
                                    display: flex;
                                    justify-content: space-between;
                                    align-items: center;
                                    margin-bottom: 2rem;
                                    padding-bottom: 1rem;
                                    border-bottom: 1px solid var(--glass-border);
                                }

                                .table-header h2 {
                                    font-size: 1.5rem;
                                    display: flex;
                                    align-items: center;
                                    gap: 12px;
                                    color: #fff;
                                }

                                .premium-table {
                                    width: 100%;
                                    border-collapse: separate;
                                    border-spacing: 0 12px;
                                    margin-top: -12px;
                                }

                                .premium-table th {
                                    padding: 15px 20px;
                                    text-align: left;
                                    color: var(--text-secondary);
                                    font-size: 0.8rem;
                                    text-transform: uppercase;
                                    letter-spacing: 1.5px;
                                    font-weight: 700;
                                }

                                .premium-table tr.data-row td {
                                    background: rgba(255, 255, 255, 0.02);
                                    padding: 20px;
                                    transition: all 0.3s ease;
                                    border-top: 1px solid var(--glass-border);
                                    border-bottom: 1px solid var(--glass-border);
                                }

                                .premium-table tr.data-row td:first-child {
                                    border-left: 1px solid var(--glass-border);
                                    border-radius: 12px 0 0 12px;
                                }

                                .premium-table tr.data-row td:last-child {
                                    border-right: 1px solid var(--glass-border);
                                    border-radius: 0 12px 12px 0;
                                }

                                .premium-table tr.data-row:hover td {
                                    background: rgba(255, 255, 255, 0.05);
                                    transform: scale(1.005);
                                    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
                                    color: #fff;
                                }

                                .res-no {
                                    font-family: 'Monaco', 'Consolas', monospace;
                                    color: var(--primary-color);
                                    font-weight: 600;
                                    font-size: 0.9rem;
                                }

                                .action-btns {
                                    display: flex;
                                    gap: 10px;
                                }

                                .btn-action {
                                    padding: 10px 18px;
                                    border-radius: 10px;
                                    font-size: 0.8rem;
                                    font-weight: 700;
                                    text-transform: uppercase;
                                    letter-spacing: 0.5px;
                                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                                    display: inline-flex;
                                    align-items: center;
                                    gap: 6px;
                                    text-decoration: none;
                                    border: none;
                                    cursor: pointer;
                                }

                                .btn-confirm {
                                    background: rgba(16, 185, 129, 0.1);
                                    color: #10b981;
                                    border: 1px solid rgba(16, 185, 129, 0.2);
                                }

                                .btn-confirm:hover {
                                    background: #10b981;
                                    color: #fff;
                                    transform: translateY(-2px);
                                }

                                .btn-delete {
                                    background: rgba(239, 68, 68, 0.1);
                                    color: #ef4444;
                                    border: 1px solid rgba(239, 68, 68, 0.2);
                                }

                                .btn-delete:hover {
                                    background: #ef4444;
                                    color: #fff;
                                    transform: translateY(-2px);
                                }

                                @keyframes slideUp {
                                    from {
                                        opacity: 0;
                                        transform: translateY(30px);
                                    }

                                    to {
                                        opacity: 1;
                                        transform: translateY(0);
                                    }
                                }
                            </style>
                        </head>

                        <body>
                            <aside class="sidebar">
                                <div class="brand">
                                    <div class="brand-icon"><i class="ri-hotel-fill"></i></div> Ocean View
                                </div>
                                <ul class="nav-links">
                                    <% if ("ADMIN".equals(role)) { %>
                                        <li><a href="admin_dashboard.jsp" class="nav-link"><i
                                                    class="ri-dashboard-line"></i> Dashboard</a></li>
                                        <% } else if ("RECEPTIONIST".equals(role)) { %>
                                            <li><a href="receptionist_dashboard.jsp" class="nav-link"><i
                                                        class="ri-customer-service-2-line"></i> Dashboard</a></li>
                                            <% } else { %>
                                                <li><a href="user_dashboard.jsp" class="nav-link"><i
                                                            class="ri-user-line"></i> Dashboard</a></li>
                                                <% } %>
                                                    <li><a href="addReservation.jsp" class="nav-link"><i
                                                                class="ri-calendar-check-line"></i> Book a Room</a></li>
                                                    <li><a href="view-reservations" class="nav-link active"><i
                                                                class="ri-list-check"></i>
                                                            <%= "USER" .equals(role) ? "My Bookings"
                                                                : "All Reservations" %>
                                                        </a></li>
                                                    <% if (!"USER".equals(role)) { %>
                                                        <li><a href="generate-bill" class="nav-link"><i
                                                                    class="ri-file-list-3-line"></i> Generate Bill</a>
                                                        </li>
                                                        <li><a href="view-bills" class="nav-link"><i
                                                                    class="ri-history-line"></i> Billing History</a>
                                                        </li>
                                                        <% if ("ADMIN".equals(role)) { %>
                                                            <li><a href="view-reports" class="nav-link"><i
                                                                        class="ri-bar-chart-box-line"></i> View
                                                                    Reports</a>
                                                            </li>
                                                            <% } %>
                                                                <% } else { %>
                                                                    <li><a href="view-bills" class="nav-link"><i
                                                                                class="ri-receipt-line"></i> My
                                                                            Bills</a>
                                                                    </li>
                                                                    <% } %>
                                </ul>
                                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
                            </aside>
                            <main class="main-content">
                                <header class="header">
                                    <div class="header-title">
                                        <h1>
                                            <%= "USER" .equals(role) ? "My Booking Requests" : "Reservation Directory"
                                                %>
                                        </h1>
                                        <p>
                                            <%= "USER" .equals(role) ? "Track your room reservation requests."
                                                : "Manage guest bookings." %>
                                        </p>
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
                                    <% if (request.getParameter("success") !=null) { %>
                                        <div class="alert alert-success animate-fade-in">
                                            <%= request.getParameter("success") %>
                                        </div>
                                        <% } else if (request.getParameter("error") !=null) { %>
                                            <div class="alert alert-error animate-fade-in">
                                                <%= request.getParameter("error") %>
                                            </div>
                                            <% } %>
                                                <div class="table-container">
                                                    <div class="table-header">
                                                        <h2><i class="ri-history-line"></i> Reservation Overview</h2>
                                                        <span class="badge bg-secondary">
                                                            <%= reservations !=null ? reservations.size() : 0 %> Total
                                                                Record(s)
                                                        </span>
                                                    </div>
                                                    <% if(reservations !=null && !reservations.isEmpty()) { %>
                                                        <table class="premium-table">
                                                            <thead>
                                                                <tr>
                                                                    <th># Ref No</th>
                                                                    <th>Guest Details</th>
                                                                    <th>Allocation</th>
                                                                    <th>Check In</th>
                                                                    <th>Check Out</th>
                                                                    <th>Estimated Bill</th>
                                                                    <th>Status</th>
                                                                    <th style="min-width: 120px;">Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <% for(Reservation r : reservations) { String
                                                                    status=r.getStatus(); String sCls="bg-primary" ; if
                                                                    ("PENDING".equals(status)) sCls="bg-warning" ; else
                                                                    if ("CONFIRMED".equals(status)) sCls="bg-success" ;
                                                                    else if ("CANCELLED".equals(status))
                                                                    sCls="bg-danger" ; %>
                                                                    <tr class="data-row">
                                                                        <td class="res-no">
                                                                            <%= r.getResNo() %>
                                                                        </td>
                                                                        <td style="font-weight: 600;">
                                                                            <%= r.getGuestName() %>
                                                                        </td>
                                                                        <td>
                                                                            <span
                                                                                style="opacity: 0.8; font-size: 0.85rem;"><i
                                                                                    class="ri-hotel-bed-line"></i>
                                                                                <%= r.getRoomType() %>
                                                                            </span>
                                                                        </td>
                                                                        <td>
                                                                            <i class="ri-calendar-event-line"
                                                                                style="color: var(--primary-color);"></i>
                                                                            <%= (r.getCheckIn() !=null ?
                                                                                sdf.format(r.getCheckIn()) : "N/A" ) %>
                                                                        </td>
                                                                        <td>
                                                                            <i class="ri-calendar-check-line"
                                                                                style="color: var(--success-color);"></i>
                                                                            <%= (r.getCheckOut() !=null ?
                                                                                sdf.format(r.getCheckOut()) : "N/A" ) %>
                                                                        </td>
                                                                        <td style="font-weight: 700;">
                                                                            Rs. <%= String.format("%.2f",
                                                                                r.getTotalBill()) %>
                                                                        </td>
                                                                        <td><span class="badge <%= sCls %>">
                                                                                <%= status %>
                                                                            </span></td>
                                                                        <td>
                                                                            <div class="action-btns">
                                                                                <% if (!"USER".equals(role) && "PENDING"
                                                                                    .equals(status)) { %>
                                                                                    <form action="view-reservations"
                                                                                        method="post">
                                                                                        <input type="hidden"
                                                                                            name="action"
                                                                                            value="confirm"><input
                                                                                            type="hidden" name="id"
                                                                                            value="<%= r.getId() %>">
                                                                                        <button type="submit"
                                                                                            class="btn-action btn-confirm"><i
                                                                                                class="ri-check-double-line"></i></button>
                                                                                    </form>
                                                                                    <% } %>

                                                                                        <% if (!"USER".equals(role) ||
                                                                                            ("USER".equals(role)
                                                                                            && "PENDING"
                                                                                            .equals(status))) { %>
                                                                                            <form
                                                                                                action="view-reservations"
                                                                                                method="post"
                                                                                                onsubmit="return confirm('Are you sure you want to proceed?');">
                                                                                                <input type="hidden"
                                                                                                    name="action"
                                                                                                    value="delete"><input
                                                                                                    type="hidden"
                                                                                                    name="id"
                                                                                                    value="<%= r.getId() %>">
                                                                                                <button type="submit"
                                                                                                    class="btn-action btn-delete">
                                                                                                    <i
                                                                                                        class="ri-close-circle-line"></i>
                                                                                                    <%= "USER"
                                                                                                        .equals(role)
                                                                                                        ? "Cancel"
                                                                                                        : "Delete" %>
                                                                                                </button>
                                                                                            </form>
                                                                                            <% } %>
                                                                            </div>
                                                                        </td>
                                                                    </tr>
                                                                    <% } %>
                                                            </tbody>
                                                        </table>
                                                        <% } else { %>
                                                            <div class="empty-state">
                                                                <i class="ri-calendar-close-line"></i>
                                                                <h3>No Records Found</h3>
                                                                <p>You haven't made any reservation requests yet. Once
                                                                    you book a room, it will appear here.</p>
                                                                <a href="addReservation.jsp" class="btn-card">Book a
                                                                    Room Now</a>
                                                            </div>
                                                            <% } %>
                                                </div>
                                </div>
                            </main>
                        </body>

                        </html>