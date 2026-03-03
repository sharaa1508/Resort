<%-- 
    Document   : dashboard
    Created on : 2 Mar 2026, 20:54:56
    Author     : HP
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%
  String role = (String) session.getAttribute("role");
  if (role == null) { response.sendRedirect("login.jsp"); return; }
  String name = (String) session.getAttribute("fullName");
%>
<% if ("RECEPTIONIST".equals(role)) { %>
    <h3>Receptionist Dashboard</h3>
    <a href="addReservation.jsp">Add Reservation</a><br>
    <a href="viewReservation.jsp">View Reservation</a><br>
    <a href="generateBill.jsp">Generate Bill</a><br>
<% } %>
<% if ("ADMIN".equals(role)) { %>
    <h3>Admin Dashboard</h3>
    <a href="addReservation.jsp">Add Reservation</a><br>
    <a href="viewReservation.jsp">View Reservation</a><br>
    <a href="generateBill.jsp">Generate Bill</a><br>
    <a href="reports.jsp">View Reports</a><br>
<% } %>

<!DOCTYPE html>
<html>
<head>
  <title>Dashboard</title>
  <style>
    body { font-family: Arial; background:#f4f6f9; padding:20px; }
    .box { background:#fff; padding:18px; border-radius:10px; width:520px; }
    a { display:block; margin:8px 0; text-decoration:none; color:#0b74de; }
  </style>
</head>
<body>
  <div class="box">
    <h2>Welcome, <%= name %></h2>
    <p>Role: <b><%= role %></b></p>

    <% if ("ADMIN".equals(role)) { %>
      <a href="#">Add Reservation</a>
      <a href="#">View Reservation</a>
      <a href="#">Generate Bill</a>
      <a href="#">View Reports</a>
      <a href="#">Manage Users</a>
    <% } else if ("RECEPTIONIST".equals(role)) { %>
      <a href="#">Add Reservation</a>
      <a href="#">View Reservation</a>
      <a href="#">Generate Bill</a>
    <% } else { %>
      <a href="#">View My Reservation</a>
      <a href="#">View/Print My Bill</a>
    <% } %>

    <a href="logout">Logout</a>
  </div>
</body>
</html>
