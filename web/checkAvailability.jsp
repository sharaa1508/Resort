<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="com.oceanview.model.Room" %>
        <%@ page import="java.util.List" %>
            <% String role=(String) session.getAttribute("role"); String name=(String) session.getAttribute("fullName");
                String initial="G" ; if (name !=null && !name.isEmpty()) {
                initial=String.valueOf(name.charAt(0)).toUpperCase(); } List<Room> availableRooms = (List<Room>)
                    request.getAttribute("availableRooms");
                    String checkIn = (String) request.getAttribute("checkIn");
                    String checkOut = (String) request.getAttribute("checkOut");
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Check Availability | Ocean View Resort</title>
                        <link rel="stylesheet" href="css/dashboard_new.css">
                        <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
                        <style>
                            .room-grid {
                                display: grid;
                                grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
                                gap: 1.5rem;
                                margin-top: 2rem;
                            }

                            .room-card {
                                background: var(--surface-color);
                                border: 1px solid var(--border-color);
                                border-radius: 15px;
                                overflow: hidden;
                                transition: 0.3s ease;
                                display: flex;
                                flex-direction: column;
                            }

                            .room-card:hover {
                                transform: translateY(-8px);
                                border-color: rgba(59, 130, 246, 0.5);
                                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
                            }

                            .room-info {
                                padding: 1.5rem;
                                flex-grow: 1;
                            }

                            .room-type {
                                color: #3b82f6;
                                font-size: 0.75rem;
                                font-weight: 800;
                                text-transform: uppercase;
                                letter-spacing: 1.5px;
                                margin-bottom: 0.5rem;
                                display: block;
                            }

                            .room-title {
                                font-size: 1.4rem;
                                color: #fff;
                                margin-bottom: 0.8rem;
                                display: flex;
                                justify-content: space-between;
                                align-items: center;
                            }

                            .room-price {
                                color: #10b981;
                                font-weight: 800;
                                font-size: 1.2rem;
                            }

                            .room-desc {
                                color: var(--text-secondary);
                                font-size: 0.9rem;
                                line-height: 1.6;
                                margin-bottom: 1.5rem;
                            }

                            .room-footer {
                                padding: 1.2rem 1.5rem;
                                background: rgba(255, 255, 255, 0.03);
                                border-top: 1px solid var(--border-color);
                                display: flex;
                                justify-content: space-between;
                                align-items: center;
                            }

                            .btn-book {
                                background: #3b82f6;
                                color: #fff;
                                padding: 0.6rem 1.2rem;
                                border-radius: 8px;
                                text-decoration: none;
                                font-weight: 600;
                                font-size: 0.85rem;
                                transition: 0.3s;
                            }

                            .btn-book:hover {
                                background: #2563eb;
                                transform: scale(1.05);
                            }

                            .search-container {
                                background: var(--surface-color);
                                padding: 2rem;
                                border-radius: 15px;
                                border: 1px solid var(--border-color);
                                margin-bottom: 2rem;
                            }

                            .search-form {
                                display: grid;
                                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                                gap: 1.5rem;
                                align-items: end;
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
                                    <% } else if ("RECEPTIONIST".equals(role)) { %>
                                        <li><a href="receptionist_dashboard.jsp" class="nav-link"><i
                                                    class="ri-dashboard-line"></i> Dashboard</a></li>
                                        <% } else if ("USER".equals(role)) { %>
                                            <li><a href="user_dashboard.jsp" class="nav-link"><i
                                                        class="ri-dashboard-line"></i> Dashboard</a></li>
                                            <% } %>
                                                <li><a href="check-availability" class="nav-link active"><i
                                                            class="ri-search-eye-line"></i> Availability</a></li>
                                                <li><a href="view-reservations" class="nav-link"><i
                                                            class="ri-calendar-check-line"></i> View Stays</a></li>
                            </ul>
                            <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
                        </aside>

                        <main class="main-content">
                            <header class="header">
                                <div class="header-title">
                                    <h1>Find Your Perfect Room</h1>
                                    <p>Check live availability and seasonal pricing for your beachfront getaway.</p>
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
                                        <span>Welcome Guest!<br><strong>
                                                <%= name !=null ? name : "Visitor" %>
                                            </strong></span>
                                        <div class="avatar">
                                            <%= initial %>
                                        </div>
                                    </div>
                                </div>
                            </header>

                            <div class="content animate-fade-in">
                                <div class="search-container">
                                    <form action="check-availability" method="get" class="search-form">
                                        <div class="form-group">
                                            <label><i class="ri-calendar-line"></i> Check-in Date</label>
                                            <input type="date" name="checkIn"
                                                value="<%= checkIn != null ? checkIn : "" %>" required>
                                        </div>
                                        <div class="form-group">
                                            <label><i class="ri-calendar-check-line"></i> Check-out Date</label>
                                            <input type="date" name="checkOut"
                                                value="<%= checkOut != null ? checkOut : "" %>" required>
                                        </div>
                                        <button type="submit" class="btn-submit"
                                            style="width: auto; padding: 0.8rem 2.5rem; margin-bottom: 2px;">Check
                                            Availability</button>
                                    </form>
                                </div>

                                <% if (availableRooms !=null && !availableRooms.isEmpty()) { %>
                                    <h2 style="color: #fff; margin-bottom: 1rem;"><i class="ri-checkbox-circle-line"
                                            style="color: #10b981;"></i>
                                        <%= availableRooms.size() %> Rooms Found Available
                                    </h2>
                                    <div class="room-grid">
                                        <% for (Room r : availableRooms) { %>
                                            <div class="room-card animate-fade-in">
                                                <div class="room-info">
                                                    <span class="room-type">
                                                        <%= r.getType() %>
                                                    </span>
                                                    <div class="room-title">
                                                        <span>Room <%= r.getRoomNumber() %></span>
                                                        <span class="room-price">Rs. <%= String.format("%.0f",
                                                                r.getPrice()) %><small
                                                                    style="font-size: 0.6em; color: var(--text-secondary);">/night</small></span>
                                                    </div>
                                                    <p class="room-desc">
                                                        <%= r.getDescription() !=null && !r.getDescription().isEmpty() ?
                                                            r.getDescription()
                                                            : "Experience luxury and comfort in our finely appointed resort accommodations."
                                                            %>
                                                    </p>
                                                </div>
                                                <div class="room-footer">
                                                    <div
                                                        style="display: flex; gap: 10px; color: var(--text-secondary); font-size: 1.1rem;">
                                                        <i class="ri-wifi-line" title="Free Wi-Fi"></i>
                                                        <i class="ri-tv-line" title="Smart TV"></i>
                                                        <i class="ri-snowflake-line" title="Air Conditioning"></i>
                                                    </div>
                                                    <a href="addReservation.jsp?roomId=<%= r.getId() %>&checkIn=<%= checkIn %>&checkOut=<%= checkOut %>"
                                                        class="btn-book">Book Now</a>
                                                </div>
                                            </div>
                                            <% } %>
                                    </div>
                                    <% } else if (checkIn !=null) { %>
                                        <div class="alert alert-error animate-fade-in">No rooms available for the
                                            selected dates. Please try different dates.</div>
                                        <% } %>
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

                            // Safety: Set minimum date for check-in to today
                            const today = new Date().toISOString().split('T')[0];
                            document.getElementsByName('checkIn')[0].setAttribute('min', today);
                            document.getElementsByName('checkOut')[0].setAttribute('min', today);
                        </script>
                    </body>

                    </html>