<%-- Document : index.jsp Created on : 1 Mar 2026, 18:37:53 Author : HP --%>

  <%@page contentType="text/html" pageEncoding="UTF-8" %>
    <!doctype html>
    <html lang="en">

    <head>
      <meta charset="utf-8" />
      <meta name="viewport" content="width=device-width, initial-scale=1" />
      <title>Ocean View Resort | Login</title>
      <link rel="stylesheet" href="login.css" />
    </head>

    <body>
      <div class="container">
        <header class="nav">
          <div class="brand">
            <div class="logo">OV</div>
            <div>
              <div class="title">Ocean View Resort</div>
              <div class="subtitle">Room Reservation System</div>
            </div>
          </div>
          <span class="chip">Secure Login</span>
        </header>

        <main class="grid">
          <section class="card">
            <h1>Login</h1>
            <p class="muted">Admin / Receptionist / User account கொண்டு login செய்யுங்கள்.</p>

            <form method="post" action="login">
              <div class="field">
                <label for="email">Email Address</label>
                <input id="email" name="email" type="email" required placeholder="Enter your email" />
              </div>

              <div class="field">
                <label for="password">Password</label>
                <input id="password" name="password" type="password" required minlength="4"
                  placeholder="Enter password" />
              </div>

              <div class="actions">
                <button class="btn primary" type="submit">Login</button>
                <button class="btn ghost" type="reset">Clear</button>
              </div>

              <!-- server message -->
              <!-- <div class="alert err">Invalid username/password</div> -->
            </form>
          </section>

          <aside class="card info">
            <h2>Tips</h2>
            <ul>
              <li>Login success ஆனா role-based dashboard open ஆகும்</li>
              <li>Wrong details என்றா error message வரும்</li>
              <li>Password forget என்றா admin-ஐ contact பண்ணுங்க</li>
            </ul>
          </aside>
        </main>

        <footer class="footer">© Ocean View Resort — Advanced Programming</footer>
      </div>
    </body>

    </html>