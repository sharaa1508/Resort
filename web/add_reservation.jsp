<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || (!"RECEPTIONIST".equals(role) &&
        !"ADMIN".equals(role))) { response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Add Reservation | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard.css">
            <link rel="stylesheet" href="css/forms.css">
        </head>

        <body>
            <div class="dashboard-container">
                <header class="header">
                    <div class="brand">
                        <h1>Ocean View Resort</h1>
                    </div>
                    <div class="user-info"><a href="logout" class="logout-btn">Logout</a></div>
                </header>

                <main class="grid-layout">
                    <aside class="sidebar">
                        <nav>
                            <ul>
                                <li><a href="<%= " ADMIN".equals(role) ? "admin_dashboard.jsp"
                                        : "receptionist_dashboard.jsp" %>">🏠 Dashboard</a></li>
                                <li><a href="view_reservations.jsp">📋 View Reservations</a></li>
                            </ul>
                        </nav>
                    </aside>

                    <section class="content">
                        <div class="form-card">
                            <h2>New Reservation</h2>
                            <p class="subtitle">Complete the form to book a room.</p>

                            <% String error=(String) request.getAttribute("error"); if(error !=null){ %>
                                <div class="alert error">
                                    <%= error %>
                                </div>
                                <% } %>

                                    <form action="reservation" method="post">
                                        <input type="hidden" name="action" value="add">

                                        <div class="form-group">
                                            <label>Guest Full Name</label>
                                            <input type="text" name="guestName" required placeholder="John Doe">
                                        </div>

                                        <div class="form-group">
                                            <label>Address</label>
                                            <textarea name="address" required
                                                placeholder="No 123, Galle Road, Galle"></textarea>
                                        </div>

                                        <div class="form-group">
                                            <label>Contact Number</label>
                                            <input type="tel" name="contact" required placeholder="+94 77 123 4567">
                                        </div>

                                        <div class="form-row">
                                            <div class="form-group">
                                                <label>Room Type</label>
                                                <select name="roomType" required>
                                                    <option value="SINGLE">Single Room (5000/night)</option>
                                                    <option value="DOUBLE">Double Room (8000/night)</option>
                                                    <option value="SUITE">Suite Room (15000/night)</option>
                                                </select>
                                            </div>
                                        </div>

                                        <div class="form-row">
                                            <div class="form-group">
                                                <label>Check-in Date</label>
                                                <input type="date" name="checkIn" required id="checkIn">
                                            </div>
                                            <div class="form-group">
                                                <label>Check-out Date</label>
                                                <input type="date" name="checkOut" required id="checkOut">
                                            </div>
                                        </div>

                                        <div class="actions">
                                            <button type="submit" class="btn primary">Confirm Reservation</button>
                                            <button type="reset" class="btn secondary">Clear Form</button>
                                        </div>
                                    </form>
                        </div>
                    </section>
                </main>
            </div>

            <script>
                // Basic validation: Check-out must be after Check-in
                const checkIn = document.getElementById('checkIn');
                const checkOut = document.getElementById('checkOut');

                checkIn.addEventListener('change', () => {
                    checkOut.min = checkIn.value;
                });
            </script>
        </body>

        </html>