<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Basketball Team Management - Player Registration</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', 'Segoe UI', sans-serif;
      background: #0a0e27;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
      position: relative;
      overflow: hidden;
    }

    body::before {
      content: '';
      position: absolute;
      width: 500px;
      height: 500px;
      background: radial-gradient(circle, rgba(255, 107, 53, 0.15) 0%, transparent 70%);
      border-radius: 50%;
      top: -100px;
      right: -100px;
      animation: pulse 4s ease-in-out infinite;
    }

    body::after {
      content: '';
      position: absolute;
      width: 400px;
      height: 400px;
      background: radial-gradient(circle, rgba(247, 147, 30, 0.1) 0%, transparent 70%);
      border-radius: 50%;
      bottom: -100px;
      left: -100px;
      animation: pulse 5s ease-in-out infinite;
    }

    @keyframes pulse {
      0%, 100% {
        transform: scale(1);
        opacity: 0.5;
      }
      50% {
        transform: scale(1.1);
        opacity: 0.8;
      }
    }

    .container {
      background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
      border-radius: 24px;
      box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5);
      padding: 45px;
      max-width: 520px;
      width: 100%;
      animation: slideIn 0.6s ease-out;
      position: relative;
      z-index: 1;
      border: 1px solid rgba(255, 255, 255, 0.1);
    }

    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateY(-40px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .header {
      text-align: center;
      margin-bottom: 35px;
      position: relative;
    }

    .basketball-icon {
      font-size: 56px;
      margin-bottom: 15px;
      display: inline-block;
      animation: bounce 2s ease-in-out infinite;
      filter: drop-shadow(0 0 20px rgba(255, 107, 53, 0.6));
    }

    @keyframes bounce {
      0%, 100% {
        transform: translateY(0);
      }
      50% {
        transform: translateY(-10px);
      }
    }

    .header h2 {
      color: #fff;
      font-size: 32px;
      margin-bottom: 10px;
      font-weight: 800;
      letter-spacing: 0.5px;
    }

    .header p {
      color: #8b92b8;
      font-size: 15px;
      font-weight: 500;
    }

    .form-group {
      margin-bottom: 22px;
    }

    label {
      display: block;
      color: #fff;
      font-weight: 600;
      margin-bottom: 10px;
      font-size: 14px;
      letter-spacing: 0.3px;
    }

    input[type="text"],
    input[type="password"],
    input[type="email"],
    select {
      width: 100%;
      padding: 14px 18px;
      border: 2px solid rgba(255, 255, 255, 0.1);
      border-radius: 12px;
      font-size: 15px;
      transition: all 0.3s ease;
      background: rgba(255, 255, 255, 0.05);
      color: #fff;
      font-weight: 500;
    }

    input::placeholder {
      color: #5a607f;
    }

    select {
      cursor: pointer;
      appearance: none;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23ff6b35' d='M6 9L1 4h10z'/%3E%3C/svg%3E");
      background-repeat: no-repeat;
      background-position: right 15px center;
      padding-right: 45px;
    }

    select option {
      background: #141b3d;
      color: #fff;
      padding: 10px;
    }

    input:focus,
    select:focus {
      outline: none;
      border-color: #ff6b35;
      box-shadow: 0 0 0 4px rgba(255, 107, 53, 0.15);
      background: rgba(255, 255, 255, 0.08);
    }

    .buttons {
      display: flex;
      gap: 15px;
      margin-top: 35px;
    }

    input[type="submit"],
    input[type="reset"] {
      flex: 1;
      padding: 15px 25px;
      border: none;
      border-radius: 12px;
      font-size: 16px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s ease;
      letter-spacing: 0.5px;
      text-transform: uppercase;
    }

    input[type="submit"] {
      background: linear-gradient(135deg, #ff6b35 0%, #f7931e 100%);
      color: #fff;
      box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
    }

    input[type="submit"]:hover {
      transform: translateY(-3px);
      box-shadow: 0 8px 25px rgba(255, 107, 53, 0.5);
    }

    input[type="submit"]:active {
      transform: translateY(-1px);
    }

    input[type="reset"] {
      background: rgba(255, 255, 255, 0.05);
      color: #8b92b8;
      border: 2px solid rgba(255, 255, 255, 0.1);
    }

    input[type="reset"]:hover {
      background: rgba(255, 255, 255, 0.1);
      color: #fff;
      border-color: rgba(255, 255, 255, 0.2);
    }

    .footer-links {
      text-align: center;
      margin-top: 25px;
      padding-top: 25px;
      border-top: 1px solid rgba(255, 255, 255, 0.1);
    }

    .footer-links a {
      color: #ff6b35;
      text-decoration: none;
      font-size: 15px;
      font-weight: 600;
      transition: all 0.3s ease;
      display: inline-flex;
      align-items: center;
      gap: 8px;
    }

    .footer-links a:hover {
      color: #f7931e;
      transform: translateX(5px);
    }

    .footer-links a::after {
      content: '→';
      transition: transform 0.3s ease;
    }

    .footer-links a:hover::after {
      transform: translateX(5px);
    }

    /* Responsive */
    @media (max-width: 600px) {
      .container {
        padding: 30px;
      }

      .header h2 {
        font-size: 26px;
      }

      .basketball-icon {
        font-size: 48px;
      }

      .buttons {
        flex-direction: column;
      }

      input[type="submit"],
      input[type="reset"] {
        width: 100%;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <div class="basketball-icon"></div>
      <h2>Player Registration</h2>
      <p>Join our Basketball Team Management System</p>
    </div>

    <form name="f1" method="post" action="reg.jsp">
      <div class="form-group">
        <label for="playerName">Player Name *</label>
        <input type="text" id="playerName" name="t1" placeholder="Enter your full name" required>
      </div>

      <div class="form-group">
        <label for="mobile">Mobile Number *</label>
        <input type="text" id="mobile" name="t2" placeholder="Enter 10-digit number" pattern="[0-9]{10}" required>
      </div>

      <div class="form-group">
        <label for="email">Email Address *</label>
        <input type="email" id="email" name="t5" placeholder="Enter your email" required>
      </div>

      <div class="form-group">
        <label for="position">Player Position *</label>
        <select id="position" name="t6" required>
          <option value="">Select Your Position</option>
          <option value="Point Guard">Point Guard</option>
          <option value="Shooting Guard">Shooting Guard</option>
          <option value="Small Forward">Small Forward</option>
          <option value="Power Forward">Power Forward</option>
          <option value="Center">Center</option>
        </select>
      </div>

      <div class="form-group">
        <label for="address">Address *</label>
        <input type="text" id="address" name="t3" placeholder="Enter your complete address" required>
      </div>

      <div class="form-group">
        <label for="password">Password *</label>
        <input type="password" id="password" name="t4" placeholder="Create a strong password" minlength="6" required>
      </div>

      <div class="buttons">
        <input type="submit" value="Register">
        <input type="reset" value="Clear">
      </div>
    </form>

    <div class="footer-links">
      <a href="login.jsp">Already registered?Login here</a>
    </div>
  </div>
</body>
</html>