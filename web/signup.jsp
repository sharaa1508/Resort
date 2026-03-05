<%@ page contentType="text/html;charset=UTF-8" %>
  <% String role=(String) session.getAttribute("role"); if (role !=null && ("ADMIN".equals(role) || "RECEPTIONIST"
    .equals(role))) { response.sendRedirect("login.jsp"); return; } %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Guest Membership Signup | Ocean View Resort</title>
      <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
      <link rel="stylesheet" href="css/auth_new.css">
    </head>

    <body>
      <div class="auth-container">
        <div class="brand">
          <div class="brand-icon">
            <i class="ri-user-star-line"></i>
          </div>
          <h1>Guest Membership</h1>
          <p>Create your personal resort account today.</p>
        </div>

        <% String msg=(String) request.getAttribute("msg"); %>
          <% if (msg !=null) { %>
            <div class="alert alert-error">
              <i class="ri-error-warning-line"></i>
              <%= msg %>
            </div>
            <% } %>

              <form action="signup" method="post">
                <div class="form-grid">
                  <div class="form-group full">
                    <label for="fullName">Full Guest Name</label>
                    <div class="input-wrapper">
                      <i class="ri-id-card-line"></i>
                      <input type="text" id="fullName" name="fullName" required placeholder="Ex: John Doe">
                    </div>
                  </div>

                  <div class="form-group full">
                    <label for="email">Personal Email Address</label>
                    <div class="input-wrapper">
                      <i class="ri-mail-line"></i>
                      <input type="email" id="email" name="email" required placeholder="john@example.com">
                    </div>
                  </div>

                  <div class="form-group full">
                    <label for="phone">Phone Number</label>
                    <div class="input-wrapper">
                      <i class="ri-phone-line"></i>
                      <input type="text" id="phone" name="phone" required placeholder="07XXXXXXXX">
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="password">Create Password</label>
                    <div class="input-wrapper">
                      <i class="ri-lock-line"></i>
                      <input type="password" id="password" name="password" required minlength="6"
                        placeholder="••••••••">
                    </div>
                  </div>

                  <div class="form-group">
                    <label for="confirmPassword">Verify Password</label>
                    <div class="input-wrapper">
                      <i class="ri-lock-check-line"></i>
                      <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6"
                        placeholder="••••••••">
                    </div>
                  </div>
                </div>

                <button type="submit" class="btn-submit">Become a Member</button>
              </form>

              <div class="auth-footer">
                <p>Already a registered guest? <a href="login.jsp">Log in portal</a></p>
              </div>
      </div>
    </body>

    </html>