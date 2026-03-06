package com.oceanview.servlet;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.dao.ReservationDAOImpl;
import com.oceanview.model.Reservation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/confirm-payment")
public class ConfirmPaymentServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAOImpl();
    private final com.oceanview.dao.BillDAO billDAO = new com.oceanview.dao.BillDAOImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null || "USER".equals(session.getAttribute("role"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String resNo = req.getParameter("resNo");
        String paymentMethod = req.getParameter("paymentMethod");
        String issuedBy = (String) session.getAttribute("fullName");

        if (resNo == null) {
            resp.sendRedirect("generate-bill");
            return;
        }

        try {
            Reservation r = reservationDAO.getReservationByResNo(resNo);
            if (r != null) {
                // Set Billing Info for Reservation
                String invoiceId = "INV-2026-" + String.format("%04d", r.getId());
                r.setInvoiceId(invoiceId);
                r.setPaymentMethod(paymentMethod != null ? paymentMethod : "CASH");
                r.setIssuedBy(issuedBy);
                r.setStatus("PAID");

                // Update Reservation status
                boolean resSuccess = reservationDAO.confirmPayment(r);
                
                // Save record to bills table
                com.oceanview.model.Bill b = new com.oceanview.model.Bill();
                b.setResNo(r.getResNo());
                b.setGuestName(r.getGuestName());
                b.setInvoiceId(invoiceId); // Set the invoice ID
                b.setSubtotal(r.getTotalBill());
                b.setTax(r.getTotalBill() * 0.10);
                b.setGrandTotal(r.getTotalBill() * 1.10);
                b.setPaymentMethod(paymentMethod != null ? paymentMethod : "CASH");
                b.setIssuedBy(issuedBy);
                
                boolean billSuccess = billDAO.addBill(b);

                if (resSuccess && billSuccess) {
                    resp.sendRedirect("view-reservations?success=Payment+recorded+and+bill+saved+for+booking+" + resNo);
                } else {
                    resp.sendRedirect("generate-bill?error=Failed+to+save+complete+billing+details");
                }
            } else {
                resp.sendRedirect("generate-bill?error=Booking+not+found");
            }

        } catch (Exception e) {
            resp.sendRedirect("generate-bill?error=Database+Error:+" + e.getMessage());
        }
    }
}
