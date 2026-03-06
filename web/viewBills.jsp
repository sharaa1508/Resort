<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.oceanview.model.Bill" %>
            <%@ page import="java.text.SimpleDateFormat" %>
                <% String role=(String) session.getAttribute("role"); if (role==null) {
                    response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName");
                    String initial=name !=null && !name.isEmpty() ? String.valueOf(name.charAt(0)).toUpperCase() : "U" ;
                    @SuppressWarnings("unchecked") List<Bill> bills = (List<Bill>) request.getAttribute("bills");
                        SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, yyyy HH:mm");
                        %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <title>Billing History | Ocean View Resort</title>
                            <link rel="stylesheet" href="css/dashboard_new.css">
                            <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css"
                                rel="stylesheet">
                            <style>
                                .billing-grid {
                                    display: grid;
                                    grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
                                    gap: 25px;
                                    margin-top: 2rem;
                                }

                                .bill-card {
                                    background: rgba(30, 41, 59, 0.7);
                                    border: 1px solid rgba(255, 255, 255, 0.08);
                                    border-radius: 20px;
                                    padding: 25px;
                                    position: relative;
                                    overflow: hidden;
                                    transition: all 0.3s ease;
                                }

                                .bill-card:hover {
                                    transform: translateY(-5px);
                                    border-color: #10b981;
                                    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.4);
                                }

                                .bill-card::before {
                                    content: '';
                                    position: absolute;
                                    top: 0;
                                    right: 0;
                                    width: 100px;
                                    height: 100px;
                                    background: linear-gradient(135deg, transparent 50%, rgba(16, 185, 129, 0.1) 50%);
                                    border-radius: 0 20px 0 100%;
                                }

                                .bill-header {
                                    display: flex;
                                    justify-content: space-between;
                                    align-items: flex-start;
                                    margin-bottom: 20px;
                                }

                                .invoice-id {
                                    font-family: 'Monaco', monospace;
                                    color: #10b981;
                                    font-weight: 700;
                                    font-size: 1.1rem;
                                }

                                .bill-date {
                                    font-size: 0.8rem;
                                    color: #94a3b8;
                                }

                                .guest-info h3 {
                                    margin: 0;
                                    font-size: 1.2rem;
                                    color: #f8fafc;
                                }

                                .res-ref {
                                    font-size: 0.85rem;
                                    color: #64748b;
                                }

                                .amount-section {
                                    background: rgba(255, 255, 255, 0.03);
                                    border-radius: 12px;
                                    padding: 15px;
                                    margin: 20px 0;
                                }

                                .amount-row {
                                    display: flex;
                                    justify-content: space-between;
                                    margin-bottom: 8px;
                                    font-size: 0.9rem;
                                }

                                .grand-total-row {
                                    border-top: 1px solid rgba(255, 255, 255, 0.1);
                                    padding-top: 10px;
                                    margin-top: 10px;
                                    font-weight: 700;
                                    font-size: 1.1rem;
                                    color: #fff;
                                }

                                .payment-tag {
                                    display: inline-flex;
                                    align-items: center;
                                    gap: 6px;
                                    padding: 4px 12px;
                                    border-radius: 20px;
                                    font-size: 0.75rem;
                                    font-weight: 700;
                                    text-transform: uppercase;
                                }

                                .tag-cash {
                                    background: rgba(16, 185, 129, 0.1);
                                    color: #10b981;
                                }

                                .tag-card {
                                    background: rgba(59, 130, 246, 0.1);
                                    color: #3b82f6;
                                }

                                .tag-online {
                                    background: rgba(168, 85, 247, 0.1);
                                    color: #a855f7;
                                }

                                .empty-state {
                                    text-align: center;
                                    padding: 80px 20px;
                                    background: rgba(30, 41, 59, 0.4);
                                    border-radius: 30px;
                                    margin-top: 2rem;
                                    border: 2px dashed rgba(255, 255, 255, 0.05);
                                }

                                .empty-icon {
                                    font-size: 4rem;
                                    color: #10b981;
                                    margin-bottom: 20px;
                                    opacity: 0.5;
                                }
                            </style>
                        </head>

                        <body>
                            <aside class="sidebar">
                                <div class="brand">
                                    <div class="brand-icon"><i class="ri-hotel-fill"></i></div> Ocean View
                                </div>
                                <ul class="nav-links">
                                    <% if ("ADMIN".equals(role)) { %>
                                        <li><a href="admin_dashboard.jsp" class="nav-link"><i
                                                    class="ri-dashboard-line"></i> Dashboard</a></li>
                                        <% } else if ("RECEPTIONIST".equals(role)) { %>
                                            <li><a href="receptionist_dashboard.jsp" class="nav-link"><i
                                                        class="ri-customer-service-2-line"></i> Dashboard</a></li>
                                            <% } else { %>
                                                <li><a href="user_dashboard.jsp" class="nav-link"><i
                                                            class="ri-home-line"></i> Dashboard</a></li>
                                                <% } %>
                                                    <li><a href="view-reservations" class="nav-link"><i
                                                                class="ri-calendar-check-line"></i> Reservations</a>
                                                    </li>
                                                    <li><a href="view-bills" class="nav-link active"><i
                                                                class="ri-file-list-3-line"></i> Billing History</a>
                                                    </li>
                                </ul>
                                <a href="logout" class="logout-btn"><i class="ri-logout-circle-line"></i> Logout</a>
                            </aside>

                            <main class="main-content">
                                <header class="header">
                                    <div class="header-title">
                                        <h1>Financial Archive</h1>
                                        <p>View and track all processed guest payments.</p>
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
                                    <% if (bills !=null && !bills.isEmpty()) { %>
                                        <div class="billing-grid">
                                            <% for (Bill b : bills) { String tagCls="tag-cash" ; if
                                                ("CARD".equals(b.getPaymentMethod())) tagCls="tag-card" ; else if
                                                ("ONLINE".equals(b.getPaymentMethod())) tagCls="tag-online" ; %>
                                                <div class="bill-card">
                                                    <div class="bill-header">
                                                        <div>
                                                            <span class="invoice-id">
                                                                <%= b.getInvoiceId() !=null ? b.getInvoiceId()
                                                                    : "INV-N/A" %>
                                                            </span>
                                                            <div class="bill-date">
                                                                <%= sdf.format(b.getIssuedAt()) %>
                                                            </div>
                                                        </div>
                                                        <span class="payment-tag <%= tagCls %>">
                                                            <i class="ri-bank-card-line"></i>
                                                            <%= b.getPaymentMethod() %>
                                                        </span>
                                                    </div>

                                                    <div class="guest-info">
                                                        <h3>
                                                            <%= b.getGuestName() %>
                                                        </h3>
                                                        <span class="res-ref">Ref: <%= b.getResNo() %></span>
                                                    </div>

                                                    <div class="amount-section">
                                                        <div class="amount-row">
                                                            <span>Subtotal:</span>
                                                            <span>Rs. <%= String.format("%.2f", b.getSubtotal()) %>
                                                                    </span>
                                                        </div>
                                                        <div class="amount-row">
                                                            <span>Tax (10%):</span>
                                                            <span>Rs. <%= String.format("%.2f", b.getTax()) %></span>
                                                        </div>
                                                        <div class="grand-total-row">
                                                            <span>Total Amount:</span>
                                                            <span>Rs. <%= String.format("%.2f", b.getGrandTotal()) %>
                                                                    </span>
                                                        </div>
                                                    </div>

                                                    <div
                                                        style="font-size: 0.75rem; color: #64748b; display: flex; justify-content: space-between; align-items: center;">
                                                        <span><i class="ri-user-follow-line"></i> Issued by: <%=
                                                                b.getIssuedBy() %></span>
                                                        <a href="generate-bill?resNo=<%= b.getResNo() %>"
                                                            style="color: #10b981; text-decoration: none; font-weight: 700;">
                                                            View Detailed <i class="ri-arrow-right-up-line"></i>
                                                        </a>
                                                    </div>
                                                </div>
                                                <% } %>
                                        </div>
                                        <% } else { %>
                                            <div class="empty-state">
                                                <i class="ri-receipt-line empty-icon"></i>
                                                <h3>No Billing Records Yet</h3>
                                                <p>Processed checkout bills will appear here once they are saved to the
                                                    database.</p>
                                                <a href="generate-bill" class="btn-card"
                                                    style="display: inline-block; margin-top: 20px;">Process a
                                                    Checkout</a>
                                            </div>
                                            <% } %>
                                </div>
                            </main>
                        </body>

                        </html>