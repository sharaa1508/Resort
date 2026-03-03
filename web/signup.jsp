<%-- 
    Document   : sigup.jsp
    Created on : 2 Mar 2026, 17:00:57
    Author     : HP
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>User Signup</title>
  <link rel="stylesheet" href="css/signup.css">
</head>
<body>
  <div class="card">
    <h2>Create User Account</h2>

    <% String msg = (String) request.getAttribute("msg"); %>
    <% if (msg != null) { %>
      <div class="msg"><%= msg %></div>
    <% } %>

    
    <%
String role = (String) session.getAttribute("role");
if (role != null && ("ADMIN".equals(role) || "RECEPTIONIST".equals(role))) {
    response.sendRedirect("login.jsp");
    return;
}
%>
    <form action="signup" method="post">
      <label>Full Name</label>
      <input type="text" name="fullName" required>

      <label>Email</label>
      <input type="email" name="email" required>

      <label>Phone</label>
      <input type="text" name="phone" required placeholder="07XXXXXXXX">

      <label>Password</label>
      <input type="password" name="password" required minlength="6">

      <label>Confirm Password</label>
      <input type="password" name="confirmPassword" required minlength="6">

      <button type="submit">Sign Up</button>
    </form>

    <p class="link">
      Already have an account? <a href="login.jsp">Login</a>
    </p>
  </div>
</body>
</html>
