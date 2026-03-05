<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || "USER" .equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "U" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Billing Management | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard_new.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
            <style>
                .search-group {
                    display: flex;
                    gap: 12px;
                    margin-top: 25px;
                }

                .search-group input {
                    flex-grow: 1;
                    padding: 14px 18px;
                    border: 2px solid rgba(255, 255, 255, 0.05);
                    border-radius: 12px;
                    background: #1e293b;
                    color: #fff;
                    font-size: 1rem;
                    text-transform: uppercase;
                    transition: border-color 0.3s;
                }

                .search-group input:focus {
                    outline: none;
                    border-color: #8b5cf6;
                }

                .btn-search {
                    padding: 12px 30px;
                    background: #8b5cf6;
                    color: white;
                    border: none;
                    border-radius: 12px;
                    font-weight: bold;
                    cursor: pointer;
                    transition: all 0.3s;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }

                .btn-search:hover {
                    background: #7c3aed;
                    transform: translateY(-2px);
                    box-shadow: 0 10px 15px -3px rgba(124, 58, 237, 0.4);
                }

                .instruction-box {
                    background: rgba(255, 255, 255, 0.03);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    padding: 20px;
                    border-radius: 12px;
                    margin-top: 25px;
                    font-size: 0.9rem;
                    color: var(--text-secondary);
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
                    <% if ("ADMIN".equals(role)) { %>
                        <li><a href="admin_dashboard.jsp" class="nav-link"><i class="ri-dashboard-line"></i>
                                Dashboard</a></li>
                        <li><a href="manage-users" class="nav-link"><i class="ri-group-line"></i> Manage Users</a></li>
                        <% } else if ("RECEPTIONIST".equals(role)) { %>
                            <li><a href="receptionist_dashboard.jsp" class="nav-link"><i
                                        class="ri-customer-service-2-line"></i> Dashboard</a></li>
                            <% } %>
                                <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i>
                                        Book New Reservation</a></li>
                                <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View
                                        Reservations</a></li>
                                <li><a href="generate-bill" class="nav-link active"><i class="ri-file-list-3-line"></i>
                                        Generate Bill</a></li>
                                <li><a href="reports.jsp" class="nav-link"><i class="ri-bar-chart-box-line"></i> View
                                        Reports</a></li>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Billing & Invoices</h1>
                        <p>Lookup a reservation to process a customer's final checkout bill.</p>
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
                    <% String error=(String) request.getAttribute("error"); if (error !=null) { %>
                        <div class="alert alert-error animate-fade-in"><i class="ri-error-warning-line"></i>
                            <%= error %>
                        </div>
                        <% } %>

                            <div class="form-card animate-fade-in">
                                <h2><i class="ri-receipt-line" style="color: #8b5cf6;"></i> Retrieve Guest Bill</h2>
                                <p style="color: var(--text-secondary); margin: 10px 0 30px 0;">Enter the unique Booking
                                    Reference Number
                                    (e.g., RES-1234ABCD) below to fetch their calculated invoice details.
                                </p>

                                <form action="generate-bill" method="post">
                                    <div class="search-group">
                                        <input type="text" name="resNo" placeholder="Enter Booking No..." required>
                                        <button type="submit" class="btn-search"><i class="ri-search-line"></i> Lookup
                                            Bill</button>
                                    </div>
                                </form>

                                <div class="instruction-box">
                                    <i class="ri-information-line" style="color: #3b82f6;"></i> Need to find a number?
                                    Check the <a href="view-reservations"
                                        style="color: #3b82f6; text-decoration: underline;">View Reservations</a>
                                    directory.
                                </div>
                            </div>

                </div>
            </main>
        </body>

        </html>