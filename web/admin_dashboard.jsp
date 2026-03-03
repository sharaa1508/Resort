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
                    <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                            Reservation</a></li>
                    <li><a href="viewReservation.jsp" class="nav-link"><i class="ri-list-check"></i> View
                            Reservations</a></li>
                    <li><a href="generateBill.jsp" class="nav-link"><i class="ri-file-list-3-line"></i> Generate
                            Bill</a></li>
                    <li><a href="reports.jsp" class="nav-link"><i class="ri-bar-chart-box-line"></i> View Reports</a>
                    </li>
                </ul>

                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Admin Control Panel</h1>
                        <p>Manage reservations, staff, and analytics.</p>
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
                                        <a href="viewReservation.jsp" class="btn-card">Manage</a>
                                    </div>

                                    <div class="glass-card animate-fade-in" style="animation-delay: 0.2s;">
                                        <div class="card-icon icon-purple"><i class="ri-file-text-fill"></i></div>
                                        <h3>Billing</h3>
                                        <p>Generate final bills for guests checking out of the hotel.</p>
                                        <a href="generateBill.jsp" class="btn-card">Process</a>
                                    </div>

                                    <div class="glass-card animate-fade-in" style="animation-delay: 0.3s;">
                                        <div class="card-icon icon-green"><i class="ri-pie-chart-2-fill"></i></div>
                                        <h3>Reports</h3>
                                        <p>View occupancy, revenue, and other analytical reports.</p>
                                        <a href="reports.jsp" class="btn-card">View</a>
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