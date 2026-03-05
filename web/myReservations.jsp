<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"USER".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "U" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>My Reservations | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard_new.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
            <style>
                .table-container {
                    background: var(--surface-color);
                    border-radius: 24px;
                    padding: 2.5rem;
                    border: 1px solid rgba(255, 255, 255, 0.08);
                    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
                    margin-top: 1.5rem;
                    animation: slideUp 0.6s cubic-bezier(0.16, 1, 0.3, 1);
                }

                .table-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 2rem;
                    padding-bottom: 1.5rem;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.08);
                }

                .table-header h2 {
                    font-size: 1.6rem;
                    display: flex;
                    align-items: center;
                    gap: 15px;
                    color: #fff;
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
                    <div class="brand-icon"><i class="ri-hotel-fill"></i></div>
                    Ocean View
                </div>
                <ul class="nav-links">
                    <li><a href="user_dashboard.jsp" class="nav-link"><i class="ri-home-smile-line"></i> Dashboard</a>
                    </li>
                    <li><a href="myReservations.jsp" class="nav-link active"><i class="ri-calendar-todo-line"></i> My
                            Reservations</a></li>
                    <li><a href="myBills.jsp" class="nav-link"><i class="ri-bill-line"></i> My Bills</a></li>
                    <li><a href="profile.jsp" class="nav-link"><i class="ri-user-settings-line"></i> Profile
                            Settings</a></li>
                    <li><a href="guidelines.jsp" class="nav-link"><i class="ri-question-line"></i> Help & Guidelines</a>
                    </li>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>My Reservations</h1>
                        <p>View your upcoming and past bookings.</p>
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
                    <div class="table-container">
                        <div class="table-header">
                            <h2><i class="ri-calendar-check-fill" style="color: var(--primary-color);"></i> Booking
                                History</h2>
                            <span class="badge bg-secondary">0 History Records</span>
                        </div>

                        <div class="empty-state">
                            <i class="ri-calendar-close-line"></i>
                            <h3>No Past Stays</h3>
                            <p>You haven't stayed with Ocean View Resort before or no past bookings match your current
                                profile. Ready to visit us?</p>
                            <div class="action-btns" style="justify-content: center;">
                                <a href="addReservation.jsp" class="btn-card" style="padding: 12px 24px;">Book Your
                                    first Stay</a>
                                <a href="guidelines.jsp" class="nav-link"
                                    style="background: rgba(255,255,255,0.05); text-decoration: none; border-radius: 10px; margin-left: 10px; padding: 12px 20px;"><i
                                        class="ri-question-line"></i> Visit FAQ</a>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </body>

        </html>