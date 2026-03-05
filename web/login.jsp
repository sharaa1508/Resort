<%@ page contentType="text/html;charset=UTF-8" %>
  <!DOCTYPE html>
  <html lang="en">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee & Guest Login | Ocean View Resort</title>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    <link rel="stylesheet" href="css/auth_new.css">
  </head>

  <body>
    <div class="auth-container">
      <div class="brand">
        <div class="brand-icon">
          <i class="ri-hotel-fill"></i>
        </div>
        <h1>Ocean View Resort</h1>
        <p>Welcome back! Please login to your portal.</p>
      </div>

      <% String msg=(String) request.getAttribute("msg"); String success=request.getParameter("success"); if (msg
        !=null) { %>
        <div class="alert alert-error">
          <i class="ri-error-warning-line"></i>
          <%= msg %>
        </div>
        <% } else if ("1".equals(success)) { %>
          <div class="alert alert-success">
            <i class="ri-checkbox-circle-line"></i> Signup successful! You can now login.
          </div>
          <% } %>

            <form action="login" method="post">
              <div class="form-group">
                <label for="email">Portal Access Email</label>
                <div class="input-wrapper">
                  <i class="ri-user-6-line"></i>
                  <input type="email" id="email" name="email" required placeholder="name@oceanview.com">
                </div>
              </div>

              <div class="form-group">
                <label for="password">Authentication Password</label>
                <div class="input-wrapper">
                  <i class="ri-lock-2-line"></i>
                  <input type="password" id="password" name="password" required placeholder="••••••••••••">
                </div>
              </div>

              <button type="submit" class="btn-submit">Sign In to Dashboard</button>
            </form>

            <div class="auth-footer">
              <p>New guest in the resort? <a href="signup.jsp">Register Membership</a></p>
            </div>
    </div>
  </body>

  </html>