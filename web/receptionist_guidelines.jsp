<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"RECEPTIONIST".equals(role)) {
        response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName"); String
        initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "R" ; %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Receptionist Guidelines | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard_new.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
            <style>
                .guideline-card {
                    background: var(--surface-color);
                    border-radius: 15px;
                    padding: 25px;
                    margin-bottom: 25px;
                    border: 1px solid var(--border-color);
                    transition: all 0.3s ease;
                }

                .guideline-card:hover {
                    transform: translateY(-5px);
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
                    border-color: rgba(255, 255, 255, 0.2);
                }

                .guideline-card h3 {
                    color: #fff;
                    margin-bottom: 15px;
                    font-size: 1.25rem;
                    display: flex;
                    align-items: center;
                    gap: 12px;
                }

                .guideline-card p {
                    color: var(--text-secondary);
                    line-height: 1.7;
                    margin-bottom: 15px;
                }

                .step-list {
                    list-style: none;
                    padding: 0;
                }

                .step-list li {
                    color: var(--text-secondary);
                    margin-bottom: 10px;
                    display: flex;
                    align-items: flex-start;
                    gap: 10px;
                }

                .step-list li i {
                    color: #3b82f6;
                    margin-top: 4px;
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
                    <li><a href="receptionist_dashboard.jsp" class="nav-link"><i class="ri-dashboard-line"></i>
                            Dashboard</a></li>
                    <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i> Add
                            Reservation</a></li>
                    <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View Reservations</a>
                    </li>
                    <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i> Generate Bill</a>
                    </li>
                    <li><a href="receptionist_guidelines.jsp" class="nav-link active"><i class="ri-book-open-line"></i>
                            Help & Guidelines</a></li>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>Receptionist Guidelines</h1>
                        <p>Operational instructions for managing resort activities.</p>
                    </div>

                    <div style="display: flex; align-items: center; gap: 1.5rem;">
                        <div class="realtime-clock animate-fade-in"
                            style="background: rgba(255, 255, 255, 0.03); padding: 0.6rem 1.2rem; border-radius: 50px; border: 1px solid rgba(255, 255, 255, 0.08); backdrop-filter: blur(10px); display: flex; align-items: center; gap: 1rem; box-shadow: 0 4px 15px rgba(0,0,0,0.1);">
                            <div
                                style="display: flex; align-items: center; gap: 0.5rem; color: var(--text-secondary); border-right: 1px solid rgba(255,255,255,0.1); padding-right: 1rem;">
                                <i class="ri-calendar-line" style="color: #3b82f6;"></i>
                                <span id="clock-date"
                                    style="font-size: 0.85rem; font-weight: 500; white-space: nowrap;"></span>
                            </div>
                            <div style="display: flex; align-items: center; gap: 0.5rem; color: #fff;">
                                <i class="ri-time-line" style="color: #10b981;"></i>
                                <span id="clock-time"
                                    style="font-size: 1.1rem; font-weight: 700; letter-spacing: 0.5px;"></span>
                            </div>
                        </div>

                        <div class="user-profile">
                            <span>Welcome, <br><strong>
                                    <%= name %>
                                </strong></span>
                            <div class="avatar">
                                <%= initial %>
                            </div>
                        </div>
                    </div>
                </header>

                <div class="content animate-fade-in">
                    <div class="guideline-card">
                        <h3><i class="ri-calendar-event-fill" style="color: #3b82f6;"></i> Managing New Reservations
                        </h3>
                        <p>When a guest arrives or calls for a booking, follow these steps:</p>
                        <ul class="step-list">
                            <li><i class="ri-arrow-right-s-line"></i> Click "Add Reservation" in the sidebar.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Fill in the Guest Name, Address, and Contact
                                details accurately.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Select the Room Type and provide the Check-in and
                                Check-out dates.</li>
                            <li><i class="ri-arrow-right-s-line"></i> The system will calculate the bill based on room
                                rates. Review it with the guest before submitting.</li>
                        </ul>
                    </div>

                    <div class="guideline-card">
                        <h3><i class="ri-file-list-3-fill" style="color: #10b981;"></i> Billing & Checkout Process</h3>
                        <p>At the end of a guest's stay, use the "Generate Bill" section:</p>
                        <ul class="step-list">
                            <li><i class="ri-arrow-right-s-line"></i> Enter the unique Booking Reference Number provided
                                to the guest.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Click "Lookup Bill" to retrieve reservation
                                details.</li>
                            <li><i class="ri-arrow-right-s-line"></i> Verify all charges (Room rate × Nights stayed).
                            </li>
                            <li><i class="ri-arrow-right-s-line"></i> Click "Print Official Invoice" to provide the
                                guest with their physical or digital receipt.</li>
                        </ul>
                    </div>

                    <div class="guideline-card">
                        <h3><i class="ri-error-warning-fill" style="color: #f59e0b;"></i> Correcting Reservation Errors
                        </h3>
                        <p>If a mistake was made during entry:</p>
                        <ul class="step-list">
                            <li><i class="ri-arrow-right-s-line"></i> Go to "View Reservations".</li>
                            <li><i class="ri-arrow-right-s-line"></i> Find the guest entry and use the "Actions" menu
                                (Update/Delete).</li>
                            <li><i class="ri-arrow-right-s-line"></i> Note: Large billing adjustments should be reported
                                to the IT Admin immediately.</li>
                        </ul>
                    </div>
                </div>
            </main>

            <script>
                function updateClock() {
                    const now = new Date();
                    const dateOptions = { weekday: 'short', month: 'short', day: 'numeric' };
                    const timeOptions = { hour: '2-digit', minute: '2-digit', hour12: true };
                    document.getElementById('clock-date').innerText = now.toLocaleDateString('en-US', dateOptions);
                    document.getElementById('clock-time').innerText = now.toLocaleTimeString('en-US', timeOptions);
                }
                setInterval(updateClock, 1000);
                updateClock();
            </script>
        </body>

        </html>