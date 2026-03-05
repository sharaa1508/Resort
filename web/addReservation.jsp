<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null) { response.sendRedirect("login.jsp"); return;
        } String name=(String) session.getAttribute("fullName"); String initial=name !=null && !name.isEmpty() ?
        String.valueOf(name.charAt(0)).toUpperCase() : "U" ; // Handle incoming parameters from Availability Check
        String preRoomId=request.getParameter("roomId"); String preCheckIn=request.getParameter("checkIn"); String
        preCheckOut=request.getParameter("checkOut"); %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Add Reservation | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard_new.css">
            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
            <style>
                .form-grid {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
                }

                .form-group.full {
                    grid-column: span 2;
                }

                .price-panel {
                    background: rgba(16, 185, 129, 0.1);
                    border-left: 4px solid #10b981;
                    padding: 20px;
                    border-radius: 12px;
                    margin-top: 25px;
                    font-size: 0.95rem;
                    color: #fff;
                }
            </style>
            <script>
                // Simple JS to dynamically calculate estimated total bill before submitting
                const rates = {
                    "SINGLE": 5000,
                    "DOUBLE": 8800,
                    "DELUXE": 12000,
                    "SUITE": 25000
                };

                function calculateEstimate() {
                    const inDate = new Date(document.getElementById('checkIn').value);
                    const outDate = new Date(document.getElementById('checkOut').value);
                    const roomType = document.getElementById('roomType').value;
                    const output = document.getElementById('estimateOutput');

                    if (!isNaN(inDate) && !isNaN(outDate) && outDate > inDate) {
                        const diffTime = Math.abs(outDate - inDate);
                        const nights = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
                        const total = nights * rates[roomType];

                        output.innerHTML = "<strong>Estimated Cost:</strong> Rs. " + total.toLocaleString() + " for " + nights + " night(s)";
                        output.style.color = "#34d399"; // Success green (vibrant)
                    } else {
                        output.innerHTML = "Please select valid check-in and check-out dates.";
                        output.style.color = "#fca5a5"; // Error pink (vibrant)
                    }
                }
            </script>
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
                            <% } else { %>
                                <li><a href="user_dashboard.jsp" class="nav-link"><i class="ri-user-line"></i>
                                        Dashboard</a></li>
                                <% } %>
                                    <li><a href="check-availability" class="nav-link"><i class="ri-search-eye-line"></i>
                                            Availability</a></li>
                                    <li><a href="addReservation.jsp" class="nav-link active"><i
                                                class="ri-calendar-check-line"></i> Book a Room</a></li>
                                    <li><a href="myReservations.jsp" class="nav-link"><i class="ri-list-check"></i> My
                                            Bookings</a></li>
                                    <% if (!"USER".equals(role)) { %>
                                        <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i>
                                                Generate Bill</a></li>
                                        <% if ("ADMIN".equals(role)) { %>
                                            <li><a href="view-reports" class="nav-link"><i
                                                        class="ri-bar-chart-box-line"></i>
                                                    View Reports</a></li>
                                            <% } %>
                                                <% } %>
                </ul>
                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
            </aside>

            <main class="main-content">
                <header class="header">
                    <div class="header-title">
                        <h1>New Registration</h1>
                        <p>Register a new booking into the hotel system.</p>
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
                    <% String error=request.getParameter("error"); if (error !=null) { %>
                        <div class="alert alert-error animate-fade-in"><i class="ri-error-warning-line"></i>
                            <%= error %>
                        </div>
                        <% } %>

                            <div class="form-card animate-fade-in">
                                <h2><i class="ri-calendar-event-line" style="color: var(--primary-color);"></i> Guest
                                    Reservation Form</h2>
                                <p style="color: var(--text-secondary); margin: 10px 0 30px 0;">Please provide accurate
                                    details for your luxury stay.</p>

                                <form action="add-reservation" method="post">
                                    <input type="hidden" name="roomId" value="<%= preRoomId != null ? preRoomId : " 0"
                                        %>">
                                    <div class="form-grid">
                                        <div class="form-group full">
                                            <label>Guest Full Name</label>
                                            <input type="text" name="guestName" required placeholder="Ex: Praba Kumar"
                                                value="<%= " USER".equals(role) ? name : "" %>">
                                        </div>

                                        <div class="form-group full">
                                            <label>Address details</label>
                                            <input type="text" name="address" required
                                                placeholder="Ex: Jaffna, Kuppilan">
                                        </div>

                                        <div class="form-group">
                                            <label>Contact Number</label>
                                            <input type="text" name="contact" required placeholder="Ex: 0999999090">
                                        </div>

                                        <div class="form-group">
                                            <label>Room Allocation Type</label>
                                            <select name="roomType" id="roomType" required
                                                onchange="calculateEstimate()">
                                                <option value="SINGLE">Single Room (Rs. 5,000 / Night)</option>
                                                <option value="DOUBLE" selected>Double Room (Rs. 8,800 / Night)</option>
                                                <option value="DELUXE">Deluxe Room (Rs. 12,000 / Night)</option>
                                                <option value="SUITE">Ocean Suite (Rs. 25,000 / Night)</option>
                                            </select>
                                            <% if (preRoomId !=null) { %>
                                                <span
                                                    style="display: block; font-size: 0.75rem; color: #10b981; font-weight: 700; margin-top: 5px;"><i
                                                        class="ri-check-double-line"></i> Room Selected from
                                                    Discovery</span>
                                                <% } %>
                                        </div>

                                        <div class="form-group">
                                            <label>Check-in Date</label>
                                            <input type="date" name="checkIn" id="checkIn" required
                                                onchange="calculateEstimate()"
                                                value="<%= preCheckIn != null ? preCheckIn : "" %>">
                                        </div>

                                        <div class="form-group">
                                            <label>Check-out Date</label>
                                            <input type="date" name="checkOut" id="checkOut" required
                                                onchange="calculateEstimate()"
                                                value="<%= preCheckOut != null ? preCheckOut : "" %>">
                                        </div>
                                    </div>

                                    <div class="price-panel" id="estimateOutput">
                                        Enter Check-in and Check-out dates to see an estimated total bill before
                                        booking.
                                    </div>

                                    <div style="text-align: right;">
                                        <button type="submit" class="btn-submit"><i class="ri-file-edit-line"></i>
                                            Complete Booking</button>
                                    </div>
                                </form>
                            </div>

                </div>
            </main>
            <script>
                function updateClock() {
                    const now = new Date();
                    const dateOptions = { weekday: 'short', month: 'short', day: 'numeric' };
                    const timeOptions = { hour: '2-digit', minute: '2-digit', hour12: true };
                    const dateEl = document.getElementById('clock-date');
                    const timeEl = document.getElementById('clock-time');
                    if (dateEl) dateEl.innerText = now.toLocaleDateString('en-US', dateOptions);
                    if (timeEl) timeEl.innerText = now.toLocaleTimeString('en-US', timeOptions);
                }
                setInterval(updateClock, 1000);
                updateClock();

                // Run initial estimate if redirected from availability check
                window.addEventListener('load', function () {
                    if (document.getElementById('checkIn').value && document.getElementById('checkOut').value) {
                        calculateEstimate();
                    }
                });
            </script>
        </body>

        </html>