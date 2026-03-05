<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.oceanview.model.AppUser" %>
            <% String role=(String) session.getAttribute("role"); if (role==null || !"ADMIN".equals(role)) {
                response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName");
                String initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "A" ;
                @SuppressWarnings("unchecked") List<AppUser> users = (List<AppUser>) request.getAttribute("users");
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Manage Users | Admin Dashboard</title>
                        <link rel="stylesheet" href="css/dashboard_new.css">
                        <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
                        <style>
                            .action-form {
                                display: inline-flex;
                                gap: 8px;
                                flex-wrap: wrap;
                                align-items: center;
                                background: rgba(255, 255, 255, 0.02);
                                padding: 8px 12px;
                                border-radius: 12px;
                                margin: 4px;
                            }

                            .btn-small {
                                padding: 6px 12px;
                                font-size: 0.75rem;
                                font-weight: 700;
                                border: none;
                                border-radius: 8px;
                                cursor: pointer;
                                color: #fff;
                                transition: all 0.3s ease;
                                text-transform: uppercase;
                                letter-spacing: 0.5px;
                            }

                            .btn-update {
                                background: var(--primary-color);
                            }

                            .btn-update:hover {
                                background: var(--primary-hover);
                                transform: translateY(-1px);
                            }

                            .btn-reset {
                                background: var(--warning-color);
                                color: #000;
                            }

                            .btn-reset:hover {
                                background: #d97706;
                                transform: translateY(-1px);
                            }

                            .btn-danger {
                                background: rgba(239, 68, 68, 0.15);
                                color: #fca5a5;
                                border: 1px solid rgba(239, 68, 68, 0.2);
                            }

                            .btn-danger:hover {
                                background: var(--danger-color);
                                color: #fff;
                                transform: translateY(-1px);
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
                                <li><a href="manage-users" class="nav-link active"><i class="ri-group-line"></i> Manage
                                        Users</a></li>
                                <li><a href="addReservation.jsp" class="nav-link"><i class="ri-calendar-check-line"></i>
                                        Add Reservation</a></li>
                                <li><a href="view-reservations" class="nav-link"><i class="ri-list-check"></i> View
                                        Reservations</a></li>
                                <li><a href="generate-bill" class="nav-link"><i class="ri-file-list-3-line"></i>
                                        Generate Bill</a></li>
                                <li><a href="view-reports" class="nav-link"><i class="ri-bar-chart-box-line"></i> View
                                        Reports</a></li>
                            </ul>
                            <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
                        </aside>

                        <main class="main-content">
                            <header class="header">
                                <div class="header-title">
                                    <h1>Manage System Users</h1>
                                    <p>Change roles, reset passwords, or deactivate user accounts.</p>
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
                                <% String success=request.getParameter("success"); String
                                    error=request.getParameter("error"); if (success !=null && !success.isEmpty()) { %>
                                    <div class="alert alert-success animate-fade-in"><i
                                            class="ri-checkbox-circle-line"></i>
                                        <%= success %>
                                    </div>
                                    <% } else if (error !=null && !error.isEmpty()) { %>
                                        <div class="alert alert-error animate-fade-in"><i
                                                class="ri-error-warning-line"></i>
                                            <%= error %>
                                        </div>
                                        <% } %>

                                            <div class="table-card animate-fade-in">
                                                <h2><i class="ri-group-fill"></i> User Directory</h2>
                                                <% if(users !=null && !users.isEmpty()) { %>
                                                    <table>
                                                        <thead>
                                                            <tr>
                                                                <th>#ID</th>
                                                                <th>Name</th>
                                                                <th>Email</th>
                                                                <th>Phone</th>
                                                                <th>Role</th>
                                                                <th>Actions</th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <% for(AppUser u : users) { String userRole=u.getRole()
                                                                !=null ? u.getRole() : "USER" ; String
                                                                badgeClass="bg-primary" ; if("ADMIN".equals(userRole))
                                                                badgeClass="bg-danger" ; else
                                                                if("RECEPTIONIST".equals(userRole))
                                                                badgeClass="bg-warning" ; else
                                                                if("DEACTIVATED".equals(userRole))
                                                                badgeClass="bg-secondary" ; String userSel="USER"
                                                                .equals(userRole) ? "selected" : "" ; String
                                                                recSel="RECEPTIONIST" .equals(userRole) ? "selected"
                                                                : "" ; String adminSel="ADMIN" .equals(userRole)
                                                                ? "selected" : "" ; %>
                                                                <tr>
                                                                    <td>
                                                                        <%= u.getUserId() %>
                                                                    </td>
                                                                    <td>
                                                                        <%= u.getFullName() %>
                                                                    </td>
                                                                    <td>
                                                                        <%= u.getEmail() %>
                                                                    </td>
                                                                    <td>
                                                                        <%= u.getPhone() !=null ? u.getPhone() : "N/A"
                                                                            %>
                                                                    </td>
                                                                    <td>
                                                                        <span class="badge <%= badgeClass %>">
                                                                            <%= userRole %>
                                                                        </span>
                                                                    </td>
                                                                    <td>
                                                                        <% if (!"DEACTIVATED".equals(userRole)) { %>
                                                                            <form class="action-form"
                                                                                action="manage-users" method="post">
                                                                                <input type="hidden" name="action"
                                                                                    value="updateRole">
                                                                                <input type="hidden" name="userId"
                                                                                    value="<%= u.getUserId() %>">
                                                                                <select name="newRole" required>
                                                                                    <option value="USER" <%=userSel %>
                                                                                        >User</option>
                                                                                    <option value="RECEPTIONIST"
                                                                                        <%=recSel %>>Receptionist
                                                                                    </option>
                                                                                    <option value="ADMIN" <%=adminSel %>
                                                                                        >Admin</option>
                                                                                </select>
                                                                                <button type="submit"
                                                                                    class="btn-small btn-update">Update
                                                                                    Role</button>
                                                                            </form>

                                                                            <form class="action-form"
                                                                                action="manage-users" method="post"
                                                                                onsubmit="return confirm('Change password for user?');">
                                                                                <input type="hidden" name="action"
                                                                                    value="resetPassword">
                                                                                <input type="hidden" name="userId"
                                                                                    value="<%= u.getUserId() %>">
                                                                                <input type="password"
                                                                                    name="newPassword"
                                                                                    placeholder="New Password" required
                                                                                    minlength="6">
                                                                                <button type="submit"
                                                                                    class="btn-small btn-reset">Reset
                                                                                    Pwd</button>
                                                                            </form>

                                                                            <% Integer sessionUserId=(Integer)
                                                                                session.getAttribute("userId"); boolean
                                                                                isSelf=(sessionUserId !=null &&
                                                                                sessionUserId==u.getUserId()); if
                                                                                (!isSelf) { %>
                                                                                <form class="action-form"
                                                                                    action="manage-users" method="post"
                                                                                    onsubmit="return confirm('Are you sure you want to deactivate this user?');">
                                                                                    <input type="hidden" name="action"
                                                                                        value="deactivate">
                                                                                    <input type="hidden" name="userId"
                                                                                        value="<%= u.getUserId() %>">
                                                                                    <button type="submit"
                                                                                        class="btn-small btn-danger"><i
                                                                                            class="ri-user-unfollow-line"></i>
                                                                                        Deactivate</button>
                                                                                </form>
                                                                                <% } %>
                                                                                    <% } else { %>
                                                                                        <em>Account Deactivated</em>
                                                                                        <form class="action-form"
                                                                                            action="manage-users"
                                                                                            method="post">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="updateRole">
                                                                                            <input type="hidden"
                                                                                                name="userId"
                                                                                                value="<%= u.getUserId() %>">
                                                                                            <input type="hidden"
                                                                                                name="newRole"
                                                                                                value="USER">
                                                                                            <button type="submit"
                                                                                                class="btn-small btn-update">Reactivate
                                                                                                User</button>
                                                                                        </form>
                                                                                        <% } %>
                                                                    </td>
                                                                </tr>
                                                                <% } %>
                                                        </tbody>
                                                    </table>
                                                    <% } else { %>
                                                        <p style="padding: 10px 0;">No users found in the system
                                                            database.</p>
                                                        <% } %>
                                            </div>
                            </div>
                        </main>
                    </body>

                    </html>