<%@ page contentType="text/html;charset=UTF-8" %>
    <% String role=(String) session.getAttribute("role"); if (role==null || !"ADMIN".equals(role)) {
        response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Manage Staff | Ocean View Resort</title>
            <link rel="stylesheet" href="css/dashboard.css">
            <link rel="stylesheet" href="css/forms.css">
        </head>

        <body>
            <div class="dashboard-container">
                <header class="header">
                    <div class="brand">
                        <h1>Ocean View Resort</h1>
                    </div>
                    <div class="user-info">Admin Panel | <a href="logout" class="logout-btn">Logout</a></div>
                </header>

                <main class="grid-layout">
                    <aside class="sidebar">
                        <nav>
                            <ul>
                                <li><a href="admin_dashboard.jsp">🏠 Dashboard</a></li>
                                <li><a href="manage_receptionists.jsp" class="active">👤 Manage Receptionists</a></li>
                            </ul>
                        </nav>
                    </aside>

                    <section class="content">
                        <div class="form-card">
                            <h2>Add New Receptionist</h2>
                            <p class="subtitle">Create a staff account with restricted access.</p>

                            <% if(request.getParameter("msg") !=null) { %>
                                <div class="alert success"
                                    style="background:#dcfce7; color:#16a34a; padding:1rem; border-radius:6px; margin-bottom:1rem;">
                                    <%= request.getParameter("msg") %>
                                </div>
                                <% } %>
                                    <% if(request.getParameter("error") !=null) { %>
                                        <div class="alert error">
                                            <%= request.getParameter("error") %>
                                        </div>
                                        <% } %>

                                            <form action="staff" method="post">
                                                <input type="hidden" name="action" value="add">
                                                <input type="hidden" name="role" value="RECEPTIONIST">

                                                <div class="form-group">
                                                    <label>Full Name</label>
                                                    <input type="text" name="fullName" required
                                                        placeholder="Receptionist Name">
                                                </div>

                                                <div class="form-group">
                                                    <label>Email Address</label>
                                                    <input type="email" name="email" required
                                                        placeholder="staff@oceanview.com">
                                                </div>

                                                <div class="form-group">
                                                    <label>Phone Number</label>
                                                    <input type="tel" name="phone" required placeholder="077XXXXXXX">
                                                </div>

                                                <div class="form-group">
                                                    <label>Default Password</label>
                                                    <input type="password" name="password" required
                                                        placeholder="Enter temporary password">
                                                </div>

                                                <div class="actions">
                                                    <button type="submit" class="btn primary">Register
                                                        Receptionist</button>
                                                    </button>
                                            </form>
                        </div>
                    </section>
                </main>
            </div>
        </body>

        </html>