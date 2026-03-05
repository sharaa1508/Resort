<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"USER".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "U" ; String
        success=request.getParameter("success"); String error=request.getParameter("error"); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Profile Settings | Ocean View Resort</title>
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
                    <li><a href="user_dashboard.jsp" class="nav-link"><i class="ri-home-smile-line"></i> Dashboard</a>
                    </li>
                    <li><a href="myReservations.jsp" class="nav-link"><i class="ri-calendar-todo-line"></i> My
                            Reservations</a></li>
                    <li><a href="myBills.jsp" class="nav-link"><i class="ri-bill-line"></i> My Bills</a></li>
                    <li><a href="profile.jsp" class="nav-link active"><i class="ri-user-settings-line"></i> Profile
                            Settings</a></li>
                    <li><a href="guidelines.jsp" class="nav-link"><i class="ri-question-line"></i> Help & Guidelines</a>
                    </li>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Profile & Security</h1>
                        <p>Manage your account details and password.</p>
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

                                <div class="form-card animate-fade-in" style="max-width: 600px;">
                                    <h2><i class="ri-lock-password-fill" style="color: #8b5cf6;"></i> Change Password
                                    </h2>
                                    <p style="color: var(--text-secondary); margin-bottom: 2rem;">Secure your
                                        reservation account with a new password.</p>

                                    <form action="user-settings" method="post">
                                        <input type="hidden" name="action" value="updatePassword">
                                        <div class="form-group">
                                            <label>New Password</label>
                                            <input type="password" name="newPassword" required minlength="6"
                                                placeholder="Enter new password">
                                        </div>
                                        <div class="form-group">
                                            <label>Confirm Password</label>
                                            <input type="password" name="confirmPassword" required minlength="6"
                                                placeholder="Confirm new password">
                                        </div>
                                        <button type="submit" class="btn-submit" style="background: #8b5cf6;">Update
                                            Password</button>
                                    </form>
                                </div>
                </div>
            </main>
        </body>

        </html>