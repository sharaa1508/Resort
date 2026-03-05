<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"ADMIN".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "A" ; String
        success=(String) request.getAttribute("success"); String error=(String) request.getAttribute("error"); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>System Settings | Admin Dashboard</title>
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
                    <li><a href="admin_dashboard.jsp" class="nav-link"><i class="ri-dashboard-line"></i> Dashboard</a>
                    </li>
                    <li><a href="manage-users" class="nav-link"><i class="ri-group-line"></i> Manage Users</a></li>
                    <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                            Reservation</a></li>
                    <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View Reservations</a>
                    </li>
                    <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i> Generate Bill</a>
                    </li>
                    <li><a href="view-reports" class="nav-link"><i class="ri-bar-chart-box-line"></i> View Reports</a>
                    </li>
                    <li><a href="settings" class="nav-link active"><i class="ri-settings-4-line"></i> Settings</a></li>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>System Settings</h1>
                        <p>Manage administrative preferences and security credentials.</p>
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
                    <% if (success !=null) { %>
                        <div class="alert alert-success animate-fade-in"><i class="ri-checkbox-circle-line"></i>
                            <%= success %>
                        </div>
                        <% } else if (error !=null) { %>
                            <div class="alert alert-error animate-fade-in"><i class="ri-error-warning-line"></i>
                                <%= error %>
                            </div>
                            <% } %>

                                <div class="form-card animate-fade-in" style="animation-delay: 0.1s; max-width: 600px;">
                                    <h2><i class="ri-lock-password-fill" style="color: #ef4444;"></i> Change Admin
                                        Password</h2>
                                    <p style="color: var(--text-secondary); margin-bottom: 2rem;">Ensure your account
                                        uses a strong, secure password.</p>

                                    <form action="settings" method="post"
                                        onsubmit="return confirm('Update admin password? You will need to use this on next login.');">
                                        <input type="hidden" name="action" value="changePassword">
                                        <div class="form-group">
                                            <label>New Password</label>
                                            <input type="password" name="newPassword" required minlength="6"
                                                placeholder="Enter new master password">
                                        </div>
                                        <div class="form-group">
                                            <label>Confirm Password</label>
                                            <input type="password" name="confirmPassword" required minlength="6"
                                                placeholder="Re-type new password">
                                        </div>
                                        <button type="submit" class="btn-submit" style="background: #ef4444;">Update
                                            Password</button>
                                    </form>
                                </div>
                </div>
            </main>
        </body>

        </html>