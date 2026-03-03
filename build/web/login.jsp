<%-- 
    Document   : login.jsp
    Created on : 1 Mar 2026, 18:38:19
    Author     : HP
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Login</title>
  <link rel="stylesheet" href="css/login.css">
</head>
<body>
  <div class="card">
    <h2>Login</h2>

    <% String msg = (String) request.getAttribute("msg"); %>
    <% if (msg != null) { %>
      <div class="msg"><%= msg %></div>
    <% } %>

    <form action="login" method="post">
      <label>Email</label>
      <input type="email" name="email" required>

      <label>Password</label>
      <input type="password" name="password" required>

      <button type="submit">Login</button>
    </form>

    <p class="link">
      New user? <a href="signup.jsp">Create Account</a>
    </p>
    <%
  String success = request.getParameter("success");
  if ("1".equals(success)) {
%>
  <div class="msg" style="background:#d1e7dd;border:1px solid #badbcc;">
    Signup successful. Please login.
  </div>
<%
  }
%>
  </div>
</body>
</html>