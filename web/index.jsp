<%@ page contentType="text/html;charset=UTF-8" %>
  <!DOCTYPE html>
  <html lang="en">

  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ocean View Resort | Luxury Room Reservation</title>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    <style>
      :root {
        --primary: #3b82f6;
        --accent: #10b981;
        --white: #ffffff;
      }

      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Outfit', 'Inter', sans-serif;
      }

      body {
        height: 100vh;
        overflow: hidden;
        background: linear-gradient(rgba(15, 23, 42, 0.7), rgba(15, 23, 42, 0.7)),
          url('https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
        background-size: cover;
        background-position: center;
        display: flex;
        flex-direction: column;
        color: var(--white);
      }

      .navbar {
        padding: 30px 60px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        animation: fadeInDown 0.8s ease;
      }

      .logo {
        display: flex;
        align-items: center;
        gap: 12px;
        font-size: 1.5rem;
        font-weight: 800;
        letter-spacing: 1px;
      }

      .hero {
        flex: 1;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        text-align: center;
        padding: 0 20px;
      }

      .hero h1 {
        font-size: 5rem;
        font-weight: 900;
        line-height: 1.1;
        margin-bottom: 20px;
        text-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
        animation: fadeInUp 1s ease 0.2s backwards;
      }

      .hero p {
        font-size: 1.25rem;
        max-width: 700px;
        margin-bottom: 40px;
        opacity: 0.9;
        text-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
        animation: fadeInUp 1s ease 0.4s backwards;
      }

      .cta-group {
        display: flex;
        gap: 20px;
        animation: fadeInUp 1s ease 0.6s backwards;
      }

      .btn {
        padding: 16px 40px;
        border-radius: 50px;
        font-size: 1.1rem;
        font-weight: 700;
        text-decoration: none;
        transition: all 0.3s;
        display: flex;
        align-items: center;
        gap: 10px;
      }

      .btn-primary {
        background: var(--primary);
        color: white;
        box-shadow: 0 15px 30px -5px rgba(59, 130, 246, 0.4);
      }

      .btn-primary:hover {
        transform: translateY(-5px);
        background: #2563eb;
      }

      .btn-secondary {
        background: rgba(255, 255, 255, 0.1);
        color: white;
        border: 2px solid rgba(255, 255, 255, 0.3);
        backdrop-filter: blur(10px);
      }

      .btn-secondary:hover {
        background: rgba(255, 255, 255, 0.2);
        border-color: white;
      }

      @keyframes fadeInUp {
        from {
          opacity: 0;
          transform: translateY(40px);
        }

        to {
          opacity: 1;
          transform: translateY(0);
        }
      }

      @keyframes fadeInDown {
        from {
          opacity: 0;
          transform: translateY(-40px);
        }

        to {
          opacity: 1;
          transform: translateY(0);
        }
      }

      @media (max-width: 768px) {
        .hero h1 {
          font-size: 3rem;
        }

        .navbar {
          padding: 20px;
        }

        .cta-group {
          flex-direction: column;
          width: 100%;
          max-width: 300px;
        }

        .btn {
          width: 100%;
          justify-content: center;
        }
      }
    </style>
  </head>

  <body>
    <nav class="navbar">
      <div class="logo">
        <i class="ri-hotel-fill" style="color: var(--primary);"></i>
        OCEAN VIEW
      </div>
      <div>
        <a href="login.jsp" style="color: white; text-decoration: none; font-weight: 600;">Sign In</a>
      </div>
    </nav>

    <main class="hero">
      <h1>Experience Luxury <br>Above The Waves</h1>
      <p>Book your stay at the premier coastal resort destination. From private suites to panoramic views, your perfect
        escape begins with a single click.</p>

      <div class="cta-group">
        <a href="signup.jsp" class="btn btn-primary">
          Book a Suite Now <i class="ri-arrow-right-line"></i>
        </a>
        <a href="login.jsp" class="btn btn-secondary">
          Portal Login <i class="ri-shield-user-line"></i>
        </a>
      </div>
    </main>
  </body>

  </html>