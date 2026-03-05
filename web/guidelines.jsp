<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"USER".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "U" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Help & Guidelines | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard_new.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
            <style>
                .faq-item {
                    background: var(--surface-color);
                    border-radius: 15px;
                    padding: 25px;
                    margin-bottom: 20px;
                    border: 1px solid var(--border-color);
                    transition: all 0.3s ease;
                }

                .faq-item:hover {
                    transform: translateY(-5px);
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                    border-color: rgba(255, 255, 255, 0.2);
                }

                .faq-item h3 {
                    color: #fff;
                    margin-bottom: 12px;
                    font-size: 1.2rem;
                    display: flex;
                    align-items: center;
                    gap: 12px;
                }

                .faq-item p {
                    color: var(--text-secondary);
                    line-height: 1.7;
                    margin: 0;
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
                    <li><a href="myReservations.jsp" class="nav-link"><i class="ri-calendar-todo-line"></i> My
                            Reservations</a></li>
                    <li><a href="myBills.jsp" class="nav-link"><i class="ri-bill-line"></i> My Bills</a></li>
                    <li><a href="profile.jsp" class="nav-link"><i class="ri-user-settings-line"></i> Profile
                            Settings</a></li>
                    <li><a href="guidelines.jsp" class="nav-link active"><i class="ri-question-line"></i> Help &
                            Guidelines</a></li>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Help & Guidelines</h1>
                        <p>Learn how to navigate our reservation system.</p>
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

                <div class="content animate-fade-in" style="max-width: 800px;">
                    <div class="faq-item">
                        <h3><i class="ri-calendar-check-fill" style="color: #3b82f6;"></i> How do I book a new room?
                        </h3>
                        <p>Currently, our guest portal acts as a transparent record for your data. To register a
                            physical room booking, please contact our Front Desk via phone, or visit the property
                            in-person for our receptionist to assign you a unique Reservation ID.</p>
                    </div>

                    <div class="faq-item">
                        <h3><i class="ri-receipt-fill" style="color: #10b981;"></i> Where can I find my digital invoice?
                        </h3>
                        <p>Navigate to the "My Bills" section using the sidebar menu. Once your stay concludes and a
                            receptionist formally checks you out, your finalized Itemized Bill will populate dynamically
                            for you to print for corporate or personal tracking.</p>
                    </div>

                    <div class="faq-item">
                        <h3><i class="ri-lock-password-fill" style="color: #8b5cf6;"></i> I need to change my login
                            details.</h3>
                        <p>Please navigate to the "Profile Settings" link. Inside, use the secure cryptographic form to
                            re-hash and update your system password. Make sure it is at least 6 characters long.</p>
                    </div>

                    <div style="text-align: center; margin-top: 30px;">
                        <p style="color: #6b7280; font-size: 0.95rem;">Additional inquiries? Contact Front Desk:
                            <strong>+94 11 234 5678</strong>
                        </p>
                    </div>
                </div>
            </main>
        </body>

        </html>