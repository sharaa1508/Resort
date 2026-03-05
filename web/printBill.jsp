<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ page import="com.oceanview.model.Reservation" %>
        <%@ page import="java.text.SimpleDateFormat" %>
            <% String role=(String) session.getAttribute("role"); if (role==null || "USER" .equals(role)) {
                response.sendRedirect("login.jsp"); return; } String name=(String) session.getAttribute("fullName");
                Reservation r=(Reservation) request.getAttribute("reservation"); if (r==null) {
                response.sendRedirect("generate-bill"); return; } String fmt="MMMM" + " " + "dd" + "," + " " + "yyyy" ;
                SimpleDateFormat sdf=new SimpleDateFormat(fmt); String checkIn=(r.getCheckIn() !=null) ?
                sdf.format(r.getCheckIn()) : "N/A" ; String checkOut=(r.getCheckOut() !=null) ?
                sdf.format(r.getCheckOut()) : "N/A" ; long nights=r.getNumberOfNights(); if (nights <=0) nights=1;
                double subtotal=r.getTotalBill(); double ratePerNight=subtotal / nights; double tax=subtotal * 0.10;
                double grandTotal=subtotal + tax; %>
                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <title>Print Invoice | <%= r.getResNo() %>
                    </title>
                    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
                    <style>
                        body {
                            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                            background: #f0f2f5;
                            color: #333;
                            margin: 0;
                            padding: 40px;
                        }

                        .invoice-box {
                            max-width: 800px;
                            margin: auto;
                            padding: 40px;
                            background: #fff;
                            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
                            border-top: 8px solid #3b82f6;
                            border-radius: 8px;
                        }

                        .header {
                            display: flex;
                            justify-content: space-between;
                            border-bottom: 2px solid #eee;
                            padding-bottom: 20px;
                            margin-bottom: 30px;
                        }

                        .company-details h1 {
                            color: #1e293b;
                            margin: 0 0 5px 0;
                            font-size: 24px;
                        }

                        .company-details p {
                            margin: 0;
                            color: #64748b;
                            font-size: 14px;
                        }

                        .invoice-details h2 {
                            color: #3b82f6;
                            margin: 0 0 5px 0;
                            font-weight: 800;
                        }

                        .invoice-details p {
                            margin: 2px 0;
                            font-size: 14px;
                            text-align: right;
                        }

                        .billing-info {
                            display: flex;
                            justify-content: space-between;
                            margin-bottom: 30px;
                        }

                        .billing-to h4 {
                            margin: 0 0 10px 0;
                            color: #94a3b8;
                            text-transform: uppercase;
                            font-size: 12px;
                            letter-spacing: 1px;
                        }

                        .billing-to p {
                            margin: 3px 0;
                            font-size: 15px;
                            font-weight: 500;
                        }

                        table {
                            width: 100%;
                            border-collapse: collapse;
                            margin-bottom: 30px;
                        }

                        th {
                            background: #f8fafc;
                            padding: 12px;
                            text-align: left;
                            border-bottom: 2px solid #e2e8f0;
                            color: #475569;
                            font-size: 14px;
                            font-weight: 600;
                            text-transform: uppercase;
                        }

                        td {
                            padding: 15px 12px;
                            border-bottom: 1px solid #e2e8f0;
                            font-size: 15px;
                        }

                        .text-right {
                            text-align: right;
                        }

                        .font-bold {
                            font-weight: 700;
                        }

                        .totals {
                            width: 50%;
                            margin-left: auto;
                            background: #f8fafc;
                            padding: 20px;
                            border-radius: 8px;
                        }

                        .total-row {
                            display: flex;
                            justify-content: space-between;
                            margin-bottom: 10px;
                            font-size: 15px;
                            color: #475569;
                        }

                        .grand-total {
                            display: flex;
                            justify-content: space-between;
                            margin-top: 15px;
                            padding-top: 15px;
                            border-top: 2px solid #e2e8f0;
                            font-size: 20px;
                            font-weight: 800;
                            color: #0f172a;
                        }

                        .footer {
                            text-align: center;
                            margin-top: 40px;
                            color: #94a3b8;
                            font-size: 13px;
                        }

                        .action-buttons {
                            text-align: center;
                            margin-top: 30px;
                        }

                        .btn {
                            padding: 10px 20px;
                            border: none;
                            border-radius: 6px;
                            cursor: pointer;
                            font-weight: bold;
                            font-size: 14px;
                            margin: 0 5px;
                            text-decoration: none;
                            display: inline-block;
                        }

                        .btn-print {
                            background: #3b82f6;
                            color: white;
                        }

                        .btn-print:hover {
                            background: #2563eb;
                        }

                        .btn-back {
                            background: #e2e8f0;
                            color: #475569;
                        }

                        .btn-back:hover {
                            background: #cbd5e1;
                        }

                        @media print {
                            body {
                                background: #fff;
                                padding: 0;
                            }

                            .invoice-box {
                                box-shadow: none;
                                border-top: 0;
                                padding: 0;
                                max-width: 100%;
                            }

                            .action-buttons {
                                display: none;
                            }
                        }
                    </style>
                </head>

                <body>
                    <div class="invoice-box">
                        <div class="header">
                            <div class="company-details">
                                <h1>Ocean View Resort</h1>
                                <p>123 Crystal Avenue, Beachfront</p>
                                <p>Galle, Sri Lanka 80000</p>
                                <p>Phone: +94 112 345 678</p>
                            </div>
                            <div class="invoice-details">
                                <h2>INVOICE</h2>
                                <p><strong>Invoice No:</strong>
                                    <%= r.getInvoiceId() !=null ? r.getInvoiceId() : "INV-2026-" + r.getId() %>
                                </p>
                                <p><strong>Booking Ref:</strong>
                                    <%= r.getResNo() %>
                                </p>
                                <p><strong>Date Issued:</strong>
                                    <%= sdf.format(new java.util.Date()) %>
                                </p>
                            </div>
                        </div>

                        <div class="billing-info">
                            <div class="billing-to">
                                <h4>Bill To Guest:</h4>
                                <p><strong>
                                        <%= r.getGuestName() %>
                                    </strong></p>
                                <p style="color: #64748b;">
                                    <%= r.getAddress() %>
                                </p>
                                <p style="color: #64748b;">📞 <%= r.getContact() %>
                                </p>
                            </div>
                            <div class="billing-to" style="text-align: right;">
                                <h4>Booking Duration:</h4>
                                <p><strong>Check-In:</strong>
                                    <%= checkIn %>
                                </p>
                                <p><strong>Check-Out:</strong>
                                    <%= checkOut %>
                                </p>
                            </div>
                        </div>

                        <table>
                            <thead>
                                <tr>
                                    <th>Accommodation Details</th>
                                    <th class="text-right">Room Rate</th>
                                    <th class="text-right">Nights</th>
                                    <th class="text-right">Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>
                                        <span style="font-weight: 600; color: #0f172a;">
                                            <%= r.getRoomType() %> ROOM
                                        </span><br>
                                        <span style="font-size: 13px; color: #64748b;">Private sea-view access
                                            included.</span>
                                    </td>
                                    <td class="text-right">Rs. <%= String.format("%.2f", ratePerNight) %>
                                    </td>
                                    <td class="text-right">
                                        <%= nights %>
                                    </td>
                                    <td class="text-right font-bold">Rs. <%= String.format("%.2f", subtotal) %>
                                    </td>
                                </tr>
                            </tbody>
                        </table>

                        <div class="totals">
                            <div class="total-row"><span>Subtotal:</span> <span>Rs. <%= String.format("%.2f", subtotal)
                                        %></span></div>
                            <div class="total-row"><span>Tax (10% Service Tax):</span> <span>Rs. <%=
                                        String.format("%.2f", tax) %></span></div>
                            <div class="grand-total"><span>Grand Total:</span> <span>Rs. <%= String.format("%.2f",
                                        grandTotal) %></span></div>

                            <div
                                style="margin-top: 20px; padding-top: 20px; border-top: 1px dashed #e2e8f0; font-size: 13px;">
                                <div class="total-row">
                                    <span>Payment Status:</span>
                                    <span style="color: <%= " PAID".equals(r.getStatus()) ? "#10b981" : "#f59e0b" %>;
                                        font-weight: 800;">
                                        <%= r.getStatus() !=null ? r.getStatus() : "PENDING" %>
                                    </span>
                                </div>
                                <div class="total-row">
                                    <span>Payment Method:</span>
                                    <span>
                                        <%= r.getPaymentMethod() !=null ? r.getPaymentMethod() : "CASH" %>
                                    </span>
                                </div>
                                <div class="total-row">
                                    <span>Issued By:</span>
                                    <span>
                                        <%= (r.getIssuedBy() !=null && !r.getIssuedBy().isEmpty()) ? r.getIssuedBy() :
                                            name %>
                                    </span>
                                </div>
                            </div>
                        </div>

                        <div class="footer">
                            <p><i class="ri-thumb-up-fill"></i> Thank you for choosing Ocean View Resort!</p>
                            <p>If you have any questions, please contact oceanview@support.com</p>
                        </div>

                        <div class="action-buttons">
                            <button class="btn btn-print" onclick="window.print()"><i class="ri-printer-line"></i> Print
                                Invoice</button>
                            <a href="generate-bill" class="btn btn-back"><i class="ri-arrow-left-line"></i> Back to
                                Search</a>
                            <a href="admin_dashboard.jsp" class="btn btn-back"><i class="ri-home-line"></i>
                                Dashboard</a>
                        </div>
                    </div>
                </body>

                </html>