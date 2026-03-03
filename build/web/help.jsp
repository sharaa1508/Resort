<%@ page contentType="text/html;charset=UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>System Help | Ocean View Resort</title>
        <link rel="stylesheet" href="css/dashboard.css">
    </head>

    <body>
        <div class="dashboard-container">
            <header class="header">
                <div class="brand">
                    <h1>Ocean View Resort</h1>
                </div>
                <div class="user-info"><a href="javascript:history.back()" class="btn secondary">Back</a></div>
            </header>

            <main class="content">
                <div class="help-card"
                    style="background:white; padding:3rem; border-radius:12px; max-width:900px; margin: 0 auto;">
                    <h2>Staff Usage Guidelines</h2>
                    <hr style="margin: 1.5rem 0; border: 0; border-top: 1px solid #eee;">

                    <section>
                        <h3>1. Creating a Reservation</h3>
                        <p>Go to <strong>New Reservation</strong>, enter guest details exactly as on their ID. Select
                            room type and dates. The system will automatically generate a unique Reservation Number and
                            calculate the bill.</p>
                    </section>

                    <section style="margin-top:2rem;">
                        <h3>2. Calculating Bills</h3>
                        <p>Bills are calculated based on: <strong>(Base Rate × Nights) + 10% Tax</strong>. Rates are set
                            as follows:</p>
                        <ul>
                            <li>Single: 5,000 LKR</li>
                            <li>Double: 8,000 LKR</li>
                            <li>Suite: 15,000 LKR</li>
                        </ul>
                    </section>

                    <section style="margin-top:2rem;">
                        <h3>3. Role-Based Access</h3>
                        <ul>
                            <li><strong>Admins</strong> can manage staff and view high-level reports.</li>
                            <li><strong>Receptionists</strong> handle day-to-day guest bookings and billing.</li>
                            <li><strong>Users</strong> can sign up to see their personal booking history.</li>
                        </ul>
                    </section>

                    <section style="margin-top:2rem;">
                        <h3>4. Technical Support</h3>
                        <p>For database errors or login issues, contact the System Administrator at
                            <code>admin@oceanview.com</code>.</p>
                    </section>
                </div>
            </main>
        </div>
    </body>

    </html>