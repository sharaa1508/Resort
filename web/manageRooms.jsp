<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="com.oceanview.model.Room" %>
        <%@ page import="java.util.List" %>
            <% String role=(String) session.getAttribute("role"); if (role==null || !"ADMIN".equals(role)) {
                response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName");
                String initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "A" ;
                List<Room> rooms = (List<Room>) request.getAttribute("rooms");
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Manage Rooms | Ocean View Resort</title>
                        <link rel="stylesheet" href="css/dashboard_new.css">
                        <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
                        <style>
                            .room-table {
                                width: 100%;
                                border-collapse: collapse;
                                margin-top: 2rem;
                                background: var(--surface-color);
                                border-radius: 15px;
                                overflow: hidden;
                            }

                            .room-table th,
                            .room-table td {
                                padding: 1.2rem;
                                text-align: left;
                                border-bottom: 1px solid var(--border-color);
                            }

                            .room-table th {
                                background: rgba(255, 255, 255, 0.05);
                                color: #fff;
                                font-weight: 600;
                                text-transform: uppercase;
                                font-size: 0.85rem;
                                letter-spacing: 1px;
                            }

                            .room-table td {
                                color: var(--text-secondary);
                                font-size: 0.95rem;
                            }

                            .badge {
                                padding: 0.4rem 0.8rem;
                                border-radius: 50px;
                                font-size: 0.75rem;
                                font-weight: 700;
                                text-transform: uppercase;
                            }

                            .badge-available {
                                background: rgba(16, 185, 129, 0.1);
                                color: #10b981;
                            }

                            .badge-maintenance {
                                background: rgba(239, 68, 68, 0.1);
                                color: #ef4444;
                            }

                            .badge-occupied {
                                background: rgba(59, 130, 246, 0.1);
                                color: #3b82f6;
                            }

                            .btn-delete {
                                color: #ef4444;
                                background: none;
                                border: none;
                                cursor: pointer;
                                transition: 0.3s;
                            }

                            .btn-delete:hover {
                                color: #f87171;
                                transform: scale(1.1);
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
                                <li><a href="admin_dashboard.jsp" class="nav-link"><i class="ri-dashboard-line"></i>
                                        Dashboard</a></li>
                                <li><a href="manage-rooms" class="nav-link active"><i class="ri-door-open-line"></i>
                                        Manage Rooms</a></li>
                                <li><a href="manage-users" class="nav-link"><i class="ri-group-line"></i> Manage
                                        Users</a></li>
                                <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i>
                                        Add Reservation</a></li>
                                <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View
                                        Reservations</a></li>
                                <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i>
                                        Generate Bill</a></li>
                                <li><a href="view-reports" class="nav-link"><i class="ri-bar-chart-box-line"></i> View
                                        Reports</a></li>
                                <li><a href="admin_guidelines.jsp" class="nav-link"><i class="ri-book-open-line"></i>
                                        Help & Guidelines</a></li>
                            </ul>
                            <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
                        </aside>

                        <main class="main-content">
                            <header class="header">
                                <div class="header-title">
                                    <h1>Room Inventory</h1>
                                    <p>Add, edit, and manage all resort accommodations.</p>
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

                            <div class="content">
                                <div class="form-card animate-fade-in" style="margin-bottom: 2rem;">
                                    <h2><i class="ri-add-circle-line"></i> Add New Room</h2>
                                    <form action="manage-rooms" method="post"
                                        style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem;">
                                        <input type="hidden" name="action" value="add">
                                        <div class="form-group">
                                            <label>Room Number</label>
                                            <input type="text" name="roomNumber" required placeholder="e.g. 101">
                                        </div>
                                        <div class="form-group">
                                            <label>Type</label>
                                            <select name="type" required
                                                style="width: 100%; border: 1px solid var(--border-color); background: rgba(255,255,255,0.05); padding: 0.8rem; border-radius: 8px; color: #fff;">
                                                <option value="STANDARD">Standard</option>
                                                <option value="DELUXE">Deluxe</option>
                                                <option value="SUITE">Suite</option>
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label>Price per Night (Rs.)</label>
                                            <input type="number" step="0.01" name="price" required placeholder="5000">
                                        </div>
                                        <div class="form-group">
                                            <label>Initial Status</label>
                                            <select name="status" required
                                                style="width: 100%; border: 1px solid var(--border-color); background: rgba(255,255,255,0.05); padding: 0.8rem; border-radius: 8px; color: #fff;">
                                                <option value="AVAILABLE">Available</option>
                                                <option value="MAINTENANCE">Maintenance</option>
                                            </select>
                                        </div>
                                        <div class="form-group" style="grid-column: 1 / -1;">
                                            <label>Description (Optional)</label>
                                            <input type="text" name="description"
                                                placeholder="Sea view, king size bed...">
                                        </div>
                                        <button type="submit" class="btn-submit"
                                            style="grid-column: 1 / -1; width: auto; padding: 0.8rem 2rem;">Add Room to
                                            Database</button>
                                    </form>
                                </div>

                                <div class="glass-card animate-fade-in">
                                    <h2><i class="ri-list-settings-line"></i> Room List</h2>
                                    <table class="room-table">
                                        <thead>
                                            <tr>
                                                <th>Room #</th>
                                                <th>Type</th>
                                                <th>Price</th>
                                                <th>Status</th>
                                                <th>Description</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% if (rooms !=null) { for (Room r : rooms) { %>
                                                <tr>
                                                    <td class="font-bold" style="color: #fff;">
                                                        <%= r.getRoomNumber() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getType() %>
                                                    </td>
                                                    <td>Rs. <%= String.format("%.2f", r.getPrice()) %>
                                                    </td>
                                                    <td>
                                                        <span class="badge badge-<%= r.getStatus().toLowerCase() %>">
                                                            <%= r.getStatus() %>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <%= r.getDescription() %>
                                                    </td>
                                                    <td>
                                                        <form action="manage-rooms" method="post"
                                                            style="display:inline;"
                                                            onsubmit="return confirm('Remove this room from inventory?')">
                                                            <input type="hidden" name="action" value="delete">
                                                            <input type="hidden" name="id" value="<%= r.getId() %>">
                                                            <button type="submit" class="btn-delete"><i
                                                                    class="ri-delete-bin-line"></i></button>
                                                        </form>
                                                    </td>
                                                </tr>
                                                <% } } %>
                                        </tbody>
                                    </table>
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